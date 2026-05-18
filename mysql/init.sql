SET NAMES utf8mb4;
ALTER DATABASE vending_machine_db CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;


-- 1. キャラクター情報を管理するテーブル
CREATE TABLE characters (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL COMMENT '名前',
    image_path VARCHAR(255) NOT NULL COMMENT '対象人物の画像格納パス',
    audio_path VARCHAR(255) NOT NULL COMMENT '対象人物の音声格納パス',
    profile_link VARCHAR(255) NOT NULL COMMENT '自己紹介別サイトのリンク',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- 2. 自販機の商品（ボタン）設定を管理するテーブル
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    character_id INT NOT NULL COMMENT 'charactersテーブルのidと紐付け',
    color TINYINT NOT NULL COMMENT '0: 青(つめたい), 1: 赤(あたたかい)',
    price INT NOT NULL COMMENT '100〜250の10円単位',
    is_ura TINYINT(1) DEFAULT 0 COMMENT '1: URA確定枠, 0: 通常枠',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (character_id) REFERENCES characters(id) ON DELETE CASCADE
);



-- --------------------------------------------------------
-- テストデータの投入（INSERT）
-- --------------------------------------------------------

-- 1. charactersテーブルへのテストデータ（13件）
INSERT INTO characters (name, image_path, audio_path, profile_link) VALUES
('クロスサイトリクエストフォージェリ', 'images/00.png',
 'どこからともなく風に乗って現れてサーファーの板をのっとり、狙った場所でサーフ板の持ち主になりすましていたずらをする。
成りすましたユーザの登録情報を変更したり、ユーザの権限で物品購入や送金など不正な操作をしたりする。
クロスサイトスクリプティングと名前が似ているが全くの別種である。',
 'https://minnano.ubsecure.jp/2024csrf'),

('HTTPヘッダインジェクション', 'images/01.png',
'嚙まれたら最後、牙から改行コードを注入し、HTTPヘッダを改ざん。
アカウントの乗っ取りやユーザなりすまし、コンテンツ改ざん、意図しないリダイレクトなどの被害を与える。', 
'https://minnano.ubsecure.jp/http-header-injection'),

('LDAPインジェクション', 'images/02.png', 
'針のような鋭い舌で突き刺して情報を捕食する。
希少な生き物のため現代ではめったにお目にかかれない。', 
'https://ja.wikipedia.org/wiki/LDAP%E3%82%A4%E3%83%B3%E3%82%B8%E3%82%A7%E3%82%AF%E3%82%B7%E3%83%A7%E3%83%B3'),

('OSコマンドインジェクション', 'images/03.png', 
'大好物の貝に麻痺させる毒を注入し、動きをにぶらせ捕食する。
からだが変色しているのは自分の毒にあてられているせいらしい。', 
'https://minnano.ubsecure.jp/os-command-injection'),

('セッションフィクセーション', 'images/04.png', 
'お手製のCookieをみんなに配る心優しいゼイジャッキー。
しかし、それは作られた仮面に過ぎなかった……。
受け取ったCookieをずっと持ったままログインすると、ゼイジャッキーがユーザになりすまして権限を悪用してしまう。
なりすまされたユーザは登録情報を変更されてしまったり、ユーザの権限で不正に操作されてしまったりという被害を受ける。', 
'https://minnano.ubsecure.jp/session_fixation'),

('セッションハイジャック', 'images/05.png', 
'海賊風の眼帯はオシャレで着用。ユーザのセッションIDを強奪し、そのユーザになりすまして権限を悪用する。', 
'https://minnano.ubsecure.jp/session_hijacking'),

('SQLインジェクション', 'images/06.png', 
'嚙まれたら最後、牙から改行コードを注入し、HTTPヘッダを改ざん。
アカウントの乗っ取りやユーザなりすまし、コンテンツ改ざん、意図しないリダイレクトなどの被害を与える。', 
'https://minnano.ubsecure.jp/sql-injection'),

('XML外部実体参照', 'images/07.png', 
'迷惑な文書を大量に送り付け嫌がらせをしたり、重要なデータをこっそり持ち帰ったりする。
とある悪の組織の末端構成員たちで顔のマークは手書きらしい。', 
'https://ja.wikipedia.org/wiki/XML%E5%A4%96%E9%83%A8%E5%AE%9F%E4%BD%93%E6%94%BB%E6%92%83'),

('XPathインジェクション', 'images/08.png', 
'XMLの海に潜むアカエイのような姿をしたゼイジャッキー。
不用意に釣り上げると、しっぽに潜ませた注射器で毒を注入してくる。険しいXMLの海で揉まれた傷がからだ中にある。', 
'https://minnano.ubsecure.jp/xpath-injection'),

('クロスサイトスクリプティング', 'images/09.png', 
'カニのような姿をしたゼイジャッキー。
WEBサイトの脆弱性の代表ともいえる、クロスサイトスクリプティング脆弱性を生み出す。
正規のサイトの改ざんにより情報を騙しとったり、他のユーザになりすますために罠を仕掛けたりする。', 
'https://minnano.ubsecure.jp/cross-site-scripting'),

('オープンリダイレクト', 'images/10.png', 
'とある悪の組織によって開発されたウバザメ型ロボットゼイジャッキー。
吸い込まれたものは異空間に転送されるぞ！！', 
'https://www.classmethod-security.jp/post/open-redirect'),

('ディレクトリトラバーサル', 'images/11.png', 
'数々のファイルシステムを攻略してきたトレジャーハンター。
闇市場に流すため、隠された伝説のお宝を持ちカエル。', 
'https://ja.wikipedia.org/wiki/%E3%83%87%E3%82%A3%E3%83%AC%E3%82%AF%E3%83%88%E3%83%AA%E3%83%88%E3%83%A9%E3%83%90%E3%83%BC%E3%82%B5%E3%83%AB'),

('安全でないデシリアライゼーション', 'images/12.png', 
'とある悪の組織によって開発されたムカデ型ロボットゼイジャッキー。
からだを分割することができ、それぞれ別の攻撃方法を持っている。', 
'https://e-words.jp/w/%E3%83%87%E3%82%B7%E3%83%AA%E3%82%A2%E3%83%A9%E3%82%A4%E3%82%BA.html'),

('URAさん', 'images/sato.png', 
'趣味は麻雀らしいです！すごく強いらしいです...！！！', 
'https://ja.wikipedia.org/wiki/%E6%A1%9C%E4%BA%95%E7%AB%A0%E4%B8%80');

-- 2. productsテーブルへのテストデータ（charactersのid 1〜13に対応）
-- color: 0(青), 1(赤) / price: 100〜250 / is_ura: 1(URA), 0(通常)
INSERT INTO products (character_id, color, price, is_ura) VALUES
(1, 0, 120, 0),  
(2, 1, 130, 0),  
(3, 0, 150, 0),  
(4, 1, 100, 0),  
(5, 0, 250, 0),  
(6, 1, 200, 0),  
(7, 0, 180, 0),  
(8, 1, 110, 0),  
(9, 0, 140, 0),  
(10, 1, 220, 0), 
(11, 0, 130, 0), 
(12, 1, 140, 0), 
(13, 0, 150, 0),
(14, 0, 500, 1); 
