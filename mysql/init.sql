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
('テスト画像00', 'images/00.png', 'images/00.png', 'https://minnano.ubsecure.jp/2024csrf'),
('テスト画像01', 'images/01.png', 'sample.mp3', 'https://minnano.ubsecure.jp/http-header-injection'),
('テスト画像02', 'images/02.png', 'sample.mp3', 'https://ja.wikipedia.org/wiki/LDAP%E3%82%A4%E3%83%B3%E3%82%B8%E3%82%A7%E3%82%AF%E3%82%B7%E3%83%A7%E3%83%B3'),
('テスト画像03', 'images/03.png', 'sample.mp3', 'https://minnano.ubsecure.jp/os-command-injection'),
('テスト画像04', 'images/04.png', 'sample.mp3', 'https://minnano.ubsecure.jp/sql-injection'),
('テスト画像05', 'images/05.png', 'sample.mp3', 'https://minnano.ubsecure.jp/session_fixation'),
('テスト画像06', 'images/06.png', 'sample.mp3', 'https://minnano.ubsecure.jp/session_hijacking'),
('テスト画像07', 'images/07.png', 'sample.mp3', 'https://ja.wikipedia.org/wiki/XML%E5%A4%96%E9%83%A8%E5%AE%9F%E4%BD%93%E6%94%BB%E6%92%83'),
('テスト画像08', 'images/08.png', 'sample.mp3', 'https://minnano.ubsecure.jp/cross-site-scripting'),
('テスト画像09', 'images/09.png', 'sample.mp3', 'https://minnano.ubsecure.jp/xpath-injection'),
('テスト画像10', 'images/10.png', 'sample.mp3', 'https://www.classmethod-security.jp/post/open-redirect'),
('テスト画像11', 'images/11.png', 'sample.mp3', 'https://ja.wikipedia.org/wiki/%E3%83%87%E3%82%A3%E3%83%AC%E3%82%AF%E3%83%88%E3%83%AA%E3%83%88%E3%83%A9%E3%83%90%E3%83%BC%E3%82%B5%E3%83%AB'),
('テスト画像12', 'images/12.png', 'sample.mp3', 'https://e-words.jp/w/%E3%83%87%E3%82%B7%E3%83%AA%E3%82%A2%E3%83%A9%E3%82%A4%E3%82%BA.html'),
('sato', 'images/sato.png', 'sample.mp3', 'https://example.com/sample');

-- 2. productsテーブルへのテストデータ（charactersのid 1〜13に対応）
-- color: 0(青), 1(赤) / price: 100〜250 / is_ura: 1(URA), 0(通常)
INSERT INTO products (character_id, color, price, is_ura) VALUES
(1, 0, 120, 1),  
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
(14, 0, 500, 0); 
