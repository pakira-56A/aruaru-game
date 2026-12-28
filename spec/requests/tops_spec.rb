require 'rails_helper'

RSpec.describe "Tops", type: :request do
  describe "GET / (toppage)" do
    it 'トップページを表示する' do
      get root_path
      expect(response).to be_successful
    end

    it '遊び方の画像はアプリ内のアセットを参照する（gyazoは使わない）' do
      get root_path
      %w[post play ai].each do |name|
        expect(response.body).to match(%r{src="/assets/howto/#{name}-\h+\.gif"})
      end
      expect(response.body).not_to include("gyazo")
    end

    it '今日以外の日付のcookieは削除される' do
      cookies[:cookie_count] = "2020-01-01"
      get root_path
      expect(response).to be_successful
      expect(cookies[:cookie_count]).to be_blank
    end

    it '不正な文字列のcookieも削除される' do
      cookies[:cookie_count] = "invalid-date"
      get root_path
      expect(response).to be_successful
      expect(cookies[:cookie_count]).to be_blank
    end

    it '今日の日付のcookieは保持される' do
      cookies[:cookie_count] = Time.zone.today.to_s
      get root_path
      expect(response).to be_successful
      expect(cookies[:cookie_count]).to eq(Time.zone.today.to_s)
    end
  end

  describe "GET /policy" do
    it 'プライバシーポリシーを表示する' do
      get policy_path
      expect(response).to be_successful
    end
  end

  describe "GET /term" do
    it '利用規約を表示する' do
      get term_path
      expect(response).to be_successful
    end
  end
end

RSpec.describe "ページタイトル", type: :request do
  it 'トップページは既定のタイトル' do
    get root_path
    expect(response.body).to include("<title>あるある神経衰弱：界隈探求ゲーム</title>")
  end

  it '規約ページはページ名入りのタイトル' do
    get "/term"
    expect(response.body).to include("<title>利用規約 | あるある神経衰弱</title>")
  end

  it '界隈一覧はページ名入りのタイトル' do
    get tags_path
    expect(response.body).to include("<title>タグ一覧 | あるある神経衰弱</title>")
  end

  it '2つ目の<title>（display_meta_tags由来）も同じページ名を含む' do
    # レイアウトの<title>とdisplay_meta_tagsが出す<title>、2つの<title>タグが
    # 存在する。どちらが表示されるかはブラウザの実装に依存して不安定になるため、
    # 両方が同じページ名を含むことを確認する（2026-10-08、本番環境で片方だけ
    # 表示される現象が実際に起きた）。
    get "/term"
    titles = response.body.scan(%r{<title>(.*?)</title>})
    expect(titles.size).to eq(2)
    expect(titles.flatten).to all(include("利用規約"))
  end
end
