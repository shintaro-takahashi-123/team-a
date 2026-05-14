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

-- 1. charactersテーブルへのテストデータ（10件）
INSERT INTO characters (name, image_path, audio_path, profile_link) VALUES
('シークレット人物 (URA)', 'images/ura.png', 'audio/ura.mp3', 'https://example.com/ura'),
('高橋 伸太郎', 'images/suzuki.png', 'audio/suzuki.mp3',  'https://example.com/suzuki'),
('FFFF', 'images/sato.png', 'audio/sato.mp3', 'https://example.com/sato'),
('田中 太郎', 'images/tanaka.png', 'audio/tanaka.mp3', 'https://example.com/tanaka'),
('伊藤 美咲', 'images/ito.png', 'audio/ito.mp3', 'https://example.com/ito'),
('渡辺 健太', 'images/watanabe.png', 'audio/watanabe.mp3', 'https://example.com/watanabe'),
('山本 さくら', 'images/yamamoto.png', 'audio/yamamoto.mp3', 'https://example.com/yamamoto'),
('中村 翔', 'images/nakamura.png', 'audio/nakamura.mp3', 'https://example.com/nakamura'),
('小林 結衣', 'images/kobayashi.png', 'audio/kobayashi.mp3', 'https://example.com/kobayashi'),
('加藤 蓮', 'images/kato.png', 'audio/kato.mp3', 'https://example.com/kato');

-- 2. productsテーブルへのテストデータ（charactersのid 1〜10に対応）
-- color: 0(青), 1(赤) / price: 100〜250 / is_ura: 1(URA), 0(通常)
INSERT INTO products (character_id, color, price, is_ura) VALUES
(1, 0, 120, 1),  -- ID 1: URA確定枠（青・120円）
(2, 1, 130, 0),  -- ID 2: 通常枠（赤・130円）
(3, 0, 150, 0),  -- ID 3: 通常枠（青・150円）
(4, 1, 100, 0),  -- ID 4: 通常枠（赤・100円）
(5, 0, 250, 0),  -- ID 5: 通常枠（青・250円）
(6, 1, 200, 0),  -- ID 6: 通常枠（赤・200円）
(7, 0, 180, 0),  -- ID 7: 通常枠（青・180円）
(8, 1, 110, 0),  -- ID 8: 通常枠（赤・110円）
(9, 0, 140, 0),  -- ID 9: 通常枠（青・140円）
(10, 1, 220, 0); -- ID 10: 通常枠（赤・220円）