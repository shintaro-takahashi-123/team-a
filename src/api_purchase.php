<?php
// api_purchase.php
require 'db.php';
header('Content-Type: application/json; charset=utf-8');

// POSTデータを受け取る
$input = json_decode(file_get_contents('php://input'), true);
$productId = $input['product_id'] ?? null;

if (!$productId) {
    echo json_encode(['error' => 'Product ID is missing']);
    exit;
}

try {
// 変更箇所： SELECT句に p.is_ura, を追加しました
    $sql = "
        SELECT p.price, p.is_ura, c.name, c.image_path, c.audio_path, c.profile_link 
        FROM products p 
        JOIN characters c ON p.character_id = c.id 
        WHERE p.id = :id
    ";
    $stmt = $pdo->prepare($sql);
    $stmt->execute(['id' => $productId]);
    $character = $stmt->fetch();

    if ($character) {
        // 画像パスを絶対パスに調整（ブラウザからのアクセス用）
        $character['image_path'] = '/images/' . basename($character['image_path']);
        echo json_encode(['success' => true, 'data' => $character]);
    } else {
        echo json_encode(['success' => false, 'error' => 'Character not found']);
    }

} catch (Exception $e) {
    echo json_encode(['success' => false, 'error' => $e->getMessage()]);
}