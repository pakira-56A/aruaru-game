# [あるある神経衰弱：界隈探求ゲーム](https://aruaru-games.com/)
[![お耳が中毒番付](app/assets/images/OGP.png)](https://aruaru-games.com)


- 補足：このサービスを詳しく解説した Qiita記事も公開しています！
  - [【個人開発】**様々な界隈のあるあるを神経衰弱で遊び、Xで交流するサービス**を作りました！](https://qiita.com/pakira-56A/items/8fde551e0e14520d6f3c)  
    <a href="https://qiita.com/pakira-56A/items/8fde551e0e14520d6f3c"><img src="docs/readme-images/01_qiita.png" alt="Qiita記事のカバー画像" width="433"/></a>  

## 🎥当サービスの全体の操作の流れ

https://github.com/user-attachments/assets/1aa81f38-5e05-4093-9323-ae27463ee606

- 遊んでいただいた皆様の感想はこちら → [#あるある神経衰弱](https://x.com/search?q=%23あるある神経衰弱&src=recent_search_click&f=live)  

> **※ 現在、AIで界隈あるあるを生成する機能は停止しています**（OpenAIの無料利用期限が切れたため。2026年4月8日〜）。  
> 以下のAIに関する説明は、停止前の内容です。

# ■ サービス概要
- ユーザーが投稿した`界隈あるある`５つを印字したカードで、神経衰弱として遊べる
- ユーザーは、ゆかりのある界隈のあるあるを投稿・シェアできる
  - シェアし合うことで、SNS上(Xなど)のあらゆるカルチャーのユーザーとも交流ができる
- 投稿された`界隈`とゆかりがある/なしに関わらず、メジャーから超ニッチまで・あらゆるカルチャーを遊んで知れる
- 共通の趣味・話題がない間柄でも、互いを知り・深く交流できるようサポートします

『`界隈のあるある`を、神経衰弱で遊ぶ』とはどういうことか、イメージしづらいかと思います。  
以下が、『投稿された`コナンくん映画`という界隈のあるあるを、神経衰弱で遊ぶ』様子です！🃏

|<img src="docs/readme-images/03_play_conan.gif" alt="コナンくん映画のあるあるを神経衰弱で遊ぶ様子" width="333"/>|
|--|

____

# ■ このサービスへの思い・作った理由
**コミュニケーションツールとして**

- 開発者の私自身　趣味が多い方ですが、それでも趣味が共通しない方はまだまだいらっしゃいます。  
  **「○○さんと仲良くなりたいけど、話せる共通の趣味や話題がない...😖」** という時、上辺だけの会話になりがちですよね。
- 「どんなものやカルチャーが好きで」「物事をどんな捉え方をする人物なのか」「なぜそのカルチャーはそんな`あるある`が発生するのか」  
  お互いの**パーソナルな情報**・**オタクみを交換/認識**して遊べるようなゲームがあれば  
  共通の趣味や話題がなくても、コミュニケーションを取りやすいのではと考え開発しました。
- 例えば！！！
  - 新しいクラスメイト、新入社員と同僚、最近通い始めた美容師さん、気になるあの子...🤫  
   「初めまして」のコミュニケーションツールになって欲しいです！
  - もちろん、既に仲良し同士さんでも「君にそんな界隈に属す一面が！？」なんて発見になります
  - 神経衰弱が苦手なユーザーでも、ただ「めくってあるあるを知る」という奇妙な体験ができます

**開発者の個人的な願望**
- 開発者は、ラジオで不特定多数の趣味・趣向の話を聴くのが楽しくて好きです  
 まだまだ知り得ない界隈や、想像もつかない`あるある`が溢れかえってると思います  
 個人的に、その`界隈あるある`をもっと知りたいと思ったからです  
- そして、その`あるある`はどのような経緯で発生するものなのか、考察したり・お話を聞けると楽しいだろうなと思ったからです
______
# ■ ユーザーの獲得について
- Xシェア時にハッシュタグ・[#あるある神経衰弱](https://x.com/hashtag/%E3%81%82%E3%82%8B%E3%81%82%E3%82%8B%E7%A5%9E%E7%B5%8C%E8%A1%B0%E5%BC%B1?src=hashtag_click&f=live) を活用する
- プレイした界隈をハッシュタグとして活用する  
  - 例：`ONE PIECE`という界隈名で投稿・Xシェアされた場合は、Xのポストに`#ONEPIECE`を含ませる
- 動的OGPを採用（興味を持ってもらうため、神経衰弱のカードにモザイクをかけてます）  
  |<img src="docs/readme-images/04_ogp.png" alt="動的OGPの画像" width="353"/>|
  |--|

# ■ サービスの差別化ポイント
`あるある`を使ったゲームは沢山ありますが、`誰もが共感できる無難なテーマ(界隈)`が決まってるものが多いです（小学生あるある・恋愛あるあるなど）  
　
当サービスの特徴は・・・
- ユーザーが投稿するので、**メジャー/ニッチを問わず どんな界隈でも遊べる！**
- さらに、**ゆかりのない`界隈のあるある`を知れる・シェアできる！！！**（例：作品や業種の界隈など）
- コミュニケーションツールは沢山あるが、よりパーソナルな部分（特にオタクみ）に焦点を当てている
- いつでも、どこでも、すぐに遊べる（AIで生成した`界隈あるある`で遊ぶ場合は１ブラウザ１日１回）
  
# ■ サービスの推しポイント
- ユーザビリティ重視
  - 暇な時にもゴロゴロしながら遊んで欲しいので、レスポンシブはスマホ重視
- レイアウトやデザインのコンセプトは
  `シンプル` `POPに` `文字の少ない説明で明確に` `アイコンの配置で導線を明確に`
- ログイン状態によって必要なボタンを表示するなどし、**操作の導線を明確にした**
  - ログイン済みなら`投稿しよう！ボタン`を、未ログインなら`ログインして投稿しよう！ボタン`を表示して誘導  
    |<img src="docs/readme-images/05_clear.png" alt="クリア画面（未ログインとログイン済み）" width="320"/>|
    |--|

- ワクワクしてもらいたいので、リンクのホバー時の変化を大きくしました  
  |<img src="docs/readme-images/06_hover.gif" alt="リンクのホバー時の変化" width="333"/>|
  |--|

- ユーザー情報や投稿などの**詳細画面**など、煩わしい画面遷移を設けませんでした  
  |<img src="docs/readme-images/07_no_detail.gif" alt="詳細画面なしで一覧から遊ぶ様子" width="333"/>|
  |--|

- その他にも、まだまだ`楽しめる演出`や`無駄を省いたこと`や`AI🤖で界隈あるあるを生成できる機能`など  
  推しポイントはまだまだあるのですが、READMEには書ききれないので 以下のQiita記事で解説しています！
  - [【個人開発】様々な界隈のあるあるを神経衰弱で遊び、Xで交流するサービスを作りました | 推しポイント](https://qiita.com/pakira-56A/items/8fde551e0e14520d6f3c#5-2-%E6%8E%A8%E3%81%97%E3%83%9D%E3%82%A4%E3%83%B3%E3%83%88)

## 当サービスにおける神経衰弱カードの特徴  
当サービスで使うトランプカードの表面（めくった後に表示される面）には  
`ユーザーが投稿したあるある５つ` or `AIで生成したあるある5つ`の**文字列**が表示されます！

- ニッチな内容も投稿して欲しいので、`界隈名`と`あるある`はそれぞれ40文字まで
- カードがペアになると、**ペア同士で文字の色が変化します**  
  |<img src="docs/readme-images/08_pair_color.gif" alt="ペアになったカードの文字色が変わる様子" width="200"/>|
  |--|

# ■ セキュリティ面
- **Cookieを使ったセッション機能**🍪  
  AIであるあるを生成するのは、Open AIを使います。  
  ただ、回数制限を超えて使えなくなる事態を回避したいので、当サービスでは`1ユーザー1日1回`という設定を設けました。  
  - AI生成機能を使ったブラウザではCookieを取得させ、その日付で「今日はもう生成済みか」を判別させました。  
    
    <details><summary>補足：なぜCookieセッションを選んだのか</summary>

    **「今日はもう生成済みか」を判別する手段として、なぜCookieセッションを選んだのか**  
    　
    - データベースのストレージ容量が圧迫するリスクがあるので、AIで生成した投稿をデータベースに保存させない事にしました。  
    - そして、キャッシュを使って判別する方法を模索し  
      **ブラウザのタブを行き来しても、キャッシュを反映させたかった**のでCookieセッションを採用しました。  
    
      ```ruby
      # cookieに保存
      Time.zone = "Tokyo"
      cookies[:cookie取得名] = { 
          value: Time.zone.today.to_s,     # 日本時間で
          expires: Time.zone.now + 1.day,  # 1日後に期限切れ
          secure: Rails.env.production?,   # 本番環境で動いているときだけクッキーはHTTPSを使って配送され、クッキーが盗まれるリスクを減らす
          httponly: true,   # XSS対策
          same_site: :lax   # CSRF対策
          }
      ```

    - **`httponly: true`**（XSS対策）  
      **JavaScriptからそのクッキーにアクセスできなくり、XSS攻撃でクッキーが盗まれにくくなる記載。**  
      ユーザーに与えたCookieの情報は、当サービスでは`その日付か否かの判別`にしか使いません。  
      JavaScriptでCookieの情報を取得したりする機能は実装していませんし、実装予定もないので記載しました。  

 
    - **`same_site: :lax`**（CSRF対策）  
      **クロスサイトリクエストフォージェリ（CSRF）攻撃を防ぐ記載。**  
      ユーザーがリンクをクリックしたり、他サイトからのGETリクエストを通じて、意図しない操作を実行されるリスクを減らせます。  
        
        </details>

　
- **IDを含むURLのエラーハンドリング**  
  存在しないURLや、存在しないIDが含まれるURLにアクセスした際は、メッセージを表示させています  
  - **なぜメッセージなのか？**  
    404ページに遷移すると、当サービスの存在するURLにブラウザバックする手間が発生します。  
    なので、投稿一覧に遷移しメッセージで処理し、**引き続き 投稿で遊んでもらうため**です。  
    （以下は現在存在しないID:1000が含まれる`https://ドメイン/games/1000/start`というURLで検証した動画です）  
    |<img src="docs/readme-images/10_not_found.gif" alt="存在しないURLを開いたときのメッセージ" width="400"/>|
    |--|


# ■ 使用方法
### メイン機能
|`界隈あるある`を、投稿（ログイン必須） | `界隈あるある`を、AIで生成 |
|:-----------:|:------------:|
| <img src="docs/readme-images/11_post.gif" alt="界隈あるあるを投稿する様子" width="250"/> | <img src="docs/readme-images/12_ai.gif" alt="AIで界隈あるあるを生成して遊ぶ様子" width="250"/> |
|　ユーザーは好きな界隈のあるあるを投稿できます（文字数カウンター付き） | AIに界隈名を送信すると、あるあるが生成され神経衰弱で遊べます　|

| `界隈あるある`を、神経衰弱で遊ぶ | ゲームクリア後、交流や投稿を誘導 |
|:-----------:|:------------:|
| <img src="docs/readme-images/13_play.gif" alt="神経衰弱で遊ぶ様子" width="250"/> | <img src="docs/readme-images/05_clear.png" alt="クリア画面（未ログインとログイン済み）" width="480"/> |
|　ペアを作りながら`あるある`を知ることができます | Xに遷移し`感想`をポスト・閲覧できることを提示（ユーザーのログイン状態によって誘導が変化）|

|`界隈あるある`をXシェア（動的OGP） | Xで`界隈あるある`の感想を閲覧できる |
|:-----------:|:------------:|
| <img src="docs/readme-images/14_x_share.gif" alt="クリア画面からXでシェアする様子" width="250"/> | [#あるある神経衰弱 のポストをXで見る](https://x.com/hashtag/%E3%81%82%E3%82%8B%E3%81%82%E3%82%8B%E7%A5%9E%E7%B5%8C%E8%A1%B0%E5%BC%B1?src=hashtag_click&f=live) |
|　界隈名がX上でハッシュタグ化し、動的OGPが表示されます | 他ユーザーがシェアした感想をXで閲覧・交流ができる |

### サブ機能
| 投稿された`界隈`を、タグで絞り込み | 検索 |検索（ヒットしない場合）|
|:-----------:|:------------:|:------------:|
| <img src="docs/readme-images/16_tag.gif" alt="タグで絞り込む様子" width="250"/> |<img src="docs/readme-images/17_search.gif" alt="界隈名を検索する様子" width="250"/>|<img src="docs/readme-images/18_search_none.gif" alt="検索がヒットせず新規投稿へ進む様子" width="250"/>|
| 投稿されたタグから、近い界隈を検索できます | 界隈名を直接検索できます（オートコンプリート付き）|検索結果がヒットしない場合は新規投稿を促します |

| 自作したあるある一覧・設定（ログイン必須） | お気に入り機能（ログイン必須） |
|:-:|:-:|
| <img src="docs/readme-images/19_my_posts.gif" alt="自作したあるある一覧" width="250"/> | <img src="docs/readme-images/20_likes.gif" alt="お気に入りに登録する様子" width="250"/> |
| ログインしたユーザー名と、投稿した`界隈あるある`を確認し遊べます | 誰かが投稿した`界隈あるある`をお気に入り登録し、再び遊びやすくなります |

___
# ■ 機能一覧

### MVPリリースに向け機能
- Google認証ログイン・ログアウトができる
- 界隈あるあるを投稿・編集・削除できる
- 投稿された界隈あるあるを、神経衰弱で遊べる
　　
### 本リリースに向け機能
- ユーザー名を変更できる
- 界隈名を検索（オートコンプリート付き）
- 界隈をお気に入り登録・解除
- 界隈にタグをつけ・タグで絞り込み検索ができる
- Xシェア
- 動的OGP
- AIで界隈あるあるを生成し、神経衰弱で遊べる（**現在は停止中**）
  - この機能を実装する理由
    - いきなり界隈あるあるを投稿するのはハードルが高いので、一旦AIが生成した神経衰弱で遊び方を把握してもらうため
    - 「AIがどんな`あるある`を生み出すのか」と疑問を生み`あるある`というものに興味を持ってもらうため
    - どんな界隈を入力しても何かしらは返ってきますが`ないない`も混ざっているので、ユーザーに「自分の方が面白いあるあるが有る！」と思って投稿してもらうため
- セキュリティなど
  - 存在しないURLに対するエラーハンドリング(IDを含むもの・その他)
  - Cokkieを使ったセッション機能
  - CSRF対策
  - XSS対策
  - GitHub Actionsによるテスト自動化(RSpec・RuboCop)
  - スリープ対策に[Uptime Robot](https://uptimerobot.com/)を活用
  - お問い合わせフォーム（Googleフォーム）
  - 利用規約
  - プライバシーポリシー
___

## 技術スタック
![システム構成図](docs/readme-images/architecture.png)

| カテゴリ | 技術 |
| ---- | ---- |
| フロントエンド | Rails 8.1.4.1, TailwindCSS, DaisyUI, JavaScript, Stimulus |
| バックエンド | Rails 8.1.4.1 (Ruby 3.4.13 ) |
| データベース | PostgreSQL |
| インフラ | Render.com, AWS S3 |
| 認証 | [gem 'devise'](https://github.com/heartcombo/devise), [Omniauth](omniauth), Google認証 |
| 開発環境 | Docker |
| API | OpenAI |
| アナリティクス | [Google Analytics](https://developers.google.com/analytics?hl=ja) |
| スリープ対策 | [Uptime Robot](https://uptimerobot.com/)|

## [画面遷移図](https://www.figma.com/design/7i6BdzFdxvh2EU5cKqbr7q/%E3%81%82%E3%82%8B%E3%81%82%E3%82%8B%E7%A5%9E%E7%B5%8C%E8%A1%B0%E5%BC%B1%EF%BC%88%E6%9C%AC%E3%83%AA%E3%83%AA%E7%89%88%EF%BC%89?node-id=0-1&t=30LoFr3hdgxxuKdq-1)
![画面遷移図](docs/readme-images/screen_transition.png)
- [お問い合わせ](https://docs.google.com/forms/d/e/1FAIpQLSc7aPOWo9En9Ctwj0gOaXP418BtiicSvX2KXx5dLRnwWJRlIg/viewform)：Googleフォームに遷移します
- Xシェアボタン：Xに遷移し、ポストができます
- `遊んだみんなの感想をXで見る`ボタン：Xに遷移し、[#あるある神経衰弱](https://x.com/hashtag/%E3%81%82%E3%82%8B%E3%81%82%E3%82%8B%E7%A5%9E%E7%B5%8C%E8%A1%B0%E5%BC%B1?src=hashtag_click&f=live) がついたポストを見れます

## [ER図](https://dbdiagram.io/d/あるある神経衰弱-670531e2fb079c7ebdbde9aa)
```mermaid
erDiagram
    direction LR
    users ||--o{ posts : "投稿する"
    users ||--o{ likes : "お気に入りにする"
    posts ||--o{ likes : "お気に入りにされる"
    posts ||--o{ tag_maps : "タグが付く"
    tags ||--o{ tag_maps : "投稿に付く"

    users {
        bigint id PK
        string name
        string email
        string encrypted_password
        string reset_password_token
        datetime reset_password_sent_at
        datetime remember_created_at
        string provider
        string uid
        datetime created_at
        datetime updated_at
    }
    posts {
        bigint id PK
        bigint user_id FK
        string title
        string aruaru_one
        string aruaru_two
        string aruaru_three
        string aruaru_four
        string aruaru_five
        string ogp
        datetime created_at
        datetime updated_at
    }
    likes {
        bigint id PK
        bigint user_id FK
        bigint post_id FK
        datetime created_at
        datetime updated_at
    }
    tags {
        bigint id PK
        string tag_name
        datetime created_at
        datetime updated_at
    }
    tag_maps {
        bigint id PK
        bigint post_id FK
        bigint tag_id FK
        datetime created_at
        datetime updated_at
    }
```
- あくまで投稿は`○○さんが思う△△あるある`という形で扱うため、`Posts`テーブルに`aruaru_one`~`aruaru_five`までを設けています
