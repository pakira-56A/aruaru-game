# 開発環境・コマンド

## 前提
- Rails 8.1.4.1 / Ruby 3.4.13 / PostgreSQL。**Docker Compose で動作**。
- アプリは常時起動しているコンテナ内で動く。
  - web コンテナ名: `aruaru-game-web-1`（作業ディレクトリ `/myapp`）
  - `config/database.yml` の DB ホストは `db`。これはコンテナ内から見た名前。
- **コンテナ内で実行するのが基本**。以下のコマンド例もその前提で書いている。

### ホストから直接実行することもできる
以前ここには「ホストには gem や `curl` が入っていない」「ホスト直では DB に
つながらない」と書いてあったが、**2026-08-31 の実測ではどちらも当てはまらなかった**。

- `bundle` / `ruby` は rbenv 配下に入っている。`curl` もある
  - **ホストの Ruby は `.ruby-version`（3.4.13）と同じ版が要る**。`rbenv versions` に無ければ
    `bin/test-host` と `bin/dev-host` は動かない（2026-12-28 の実測では 3.4.12 までしか無かった）。
    その場合は `rbenv install 3.4.13` を入れるか、コンテナ内で実行する
- `compose.yml` が **5433 → 5432** を公開しているので、`DATABASE_URL` で上書きすれば
  ホストから DB に届く

テストだけ流したいときは、**web コンテナを起動せずに済むぶんこちらが速い**
（web の起動は `bundle install` と `yarn` が走る）。

```bash
docker compose up -d db      # db だけで足りる
export DATABASE_URL="postgres://postgres:password@localhost:5433/myapp_test"
export RAILS_ENV=test
bundle exec rails db:prepare
bin/test
```

ホスト側の Ruby やバージョン管理の状態に依存するので、**動かなければコンテナ内で実行する**。

上の手順を毎回手打ちすると、`DATABASE_URL` の上書きを忘れて `config/database.yml` の
デフォルト host（`db`、コンテナ内専用）のまま接続を試み、DNS 解決が外部 IP に飛んで
タイムアウトするまで気づけない事故が起きる（2026-09-16 に実際発生）。
**`bin/test-host` はこの手順をまとめたラッパー**なので、通常はこちらを使う。

```bash
bin/test-host                # 全部流す
bin/test-host spec/models    # 一部だけ（引数はそのまま bin/test に渡る）
```

開発サーバーをホストで立ち上げるときは **`bin/dev-host`**（`bin/test-host` のサーバー版）を使う。

```bash
bin/dev-host                 # 3000番で起動（PORT=3001 bin/dev-host で別ポート）
```

- `DATABASE_URL` を開発用 DB（db コンテナ、`myapp_development`）に向けて起動する
- 古い `public/assets`（git 管理外）があると、新しい JS より優先して配られ、モーダルが開かないなど
  コードのバグに見える。**あれば起動を止めて対処（`rm -rf public/assets`）を表示する**
- 3000番を別のプロセス（web コンテナなど）が使っていれば、使用中の内容を出して止める
- JS・CSS は自動ではビルドされない。直したら `yarn build` / `yarn build:css` を別途実行する

## よく使うコマンド
```bash
docker exec aruaru-game-web-1 bin/test                     # テスト（推奨。出力を最小化）
docker exec aruaru-game-web-1 bundle exec rspec            # テスト（全文が出る）
docker exec aruaru-game-web-1 bundle exec rubocop          # Lint
docker exec aruaru-game-web-1 bundle exec rails <cmd>      # Rails
docker exec aruaru-game-web-1 sh -c 'cd /myapp && yarn <cmd>'   # フロントビルド等
```
- スモークテストは `wget`（`curl` は無い）でコンテナ内から `http://localhost:3000` を叩く。
- `bundle exec bundler-audit check --update` で gem 脆弱性監査。

## テスト方針（RSpec）
- モデル spec と request spec を使う（現状 system/Capybara spec は無し）。
- request spec の認証は `Devise::Test::IntegrationHelpers`（`sign_in`）。`spec/rails_helper.rb` で設定済み。
- factory:
  - `user`（name/uid は sequence。特別ユーザー用に `:open_ai_answer` trait）
  - `post` / `tag` / `like`
- **外部依存は必ずスタブする**:
  - OpenAI（`OpenaiService` / `Post.find_or_create_from_openai`）… 機能停止中だがテストは用意しスタブ。
  - OGP 生成（`OgpCreator`）… MiniMagick/ImageMagick は実行環境依存で不安定。
    request spec（特に `images_spec`）では **必ずスタブ**（実生成に頼ると CI で落ちる）。
- push 前にローカル（コンテナ）で **rspec 全緑 + rubocop no offenses** を必ず確認する。

### `bin/test`（出力を最小化するラッパー）
`bundle exec rspec` をそのまま包んだもの。**成功時は結果を 1 行だけ返し、失敗時は
これまでどおり失敗した example の詳細と再現コマンドを出す**（実測 169 行 → 1 行）。

出力は成否にかかわらず毎回 `tmp/test-logs/`（`.gitignore` 対象）に全文が残るので、
画面から消えるだけで失われない。パスは実行のたびに最後の行に出る。

```bash
bin/test                    # 全部
bin/test spec/models        # 一部だけ
bin/test --seed 1234        # rspec の引数はそのまま渡せる
VERBOSE=1 bin/test          # 成功時も全文（デバッガを仕掛けたときはこちら）
```

- 狙いは **AI コーディングエージェントのコンテキスト（トークン）の節約**。
  エージェントが打ったコマンドの出力は全文が会話履歴に入るため、
  読む値打ちの無い成功時ログが本数に比例して積み上がる。
- `binding.pry` / `debugger` を仕掛けたまま流すと入力待ちがログ側に隠れて
  画面が固まったように見える。そのときは `VERBOSE=1` を使う。
- CI は従来どおり `bundle exec rspec` を直接呼ぶ（ワークフローは変更していない）。

## CI（GitHub Actions）
- push で `rspec` と `rubocop` の 2 ジョブが走る（`.github/workflows/main.yml`）。`rubocop` ジョブの中で `bundler-audit check --update`（gem の既知の脆弱性チェック）も走る。
- 追加テストは `bundle exec rspec` で自動的に拾われるのでワークフロー変更は基本不要。
- ImageMagick は ubuntu-latest に標準搭載だが、OGP はスタブ前提なので依存しない。
