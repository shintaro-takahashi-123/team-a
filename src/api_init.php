<?php
// api_init.php
require 'db.php';
header('Content-Type: application/json');

try {
    // URA枠を1件取得
    $stmtUra = $pdo->query("SELECT p.id as product_id, p.color, p.price, p.is_ura FROM products p WHERE p.is_ura = 1 LIMIT 1");
    $uraItem = $stmtUra->fetch();

    // 通常枠をランダムに7件取得
    $stmtNormal = $pdo->query("SELECT p.id as product_id, p.color, p.price, p.is_ura FROM products p WHERE p.is_ura = 0 ORDER BY RAND() LIMIT 13");
    $normalItems = $stmtNormal->fetchAll();
    // 配列をマージ
    $products = array_merge([$uraItem], $normalItems);

    // JavaScript側で配置がランダムになるようシャッフル
    shuffle($products);

    echo json_encode($products);

} catch (Exception $e) {
    echo json_encode(['error' => $e->getMessage()]);
}