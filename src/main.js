// main.js
let totalAmount = 0;
const MAX_AMOUNT = 9990;

// DOM要素の取得
const monitor = document.getElementById('monitor');
const productContainer = document.getElementById('product-container');
const btnRefund = document.getElementById('btn-refund');
const coinButtons = document.querySelectorAll('.btn-coin');
const resultModal = document.getElementById('result-modal');
const btnCloseModal = document.getElementById('btn-close-modal');

// 初期化（APIから商品リストを取得してボタンを生成）
async function initVendingMachine() {
    try {
        const response = await fetch('api_init.php');
        const products = await response.json();
        productContainer.innerHTML = ''; 

        products.forEach(product => {
            const btn = document.createElement('button');
            const colorClass = product.color === 0 ? 'color-blue' : 'color-red';
            btn.className = `btn-product ${colorClass}`; 
            btn.dataset.id = product.product_id;
            btn.dataset.price = product.price;
            btn.disabled = true;

            // ★変更: 買った商品の色(colorClass)も引数として渡す
            btn.addEventListener('click', () => purchaseProduct(product.product_id, product.price, colorClass));

            productContainer.appendChild(btn);
        });
    } catch (error) {
        console.error('初期データの取得に失敗しました:', error);
    }
}

// 金額の加算処理
function addMoney(amount) {
    if (totalAmount + amount <= MAX_AMOUNT) {
        totalAmount += amount;
    } else {
        totalAmount = MAX_AMOUNT; // 9990円でカンスト
    }
    updateMonitor();
    updateProductButtons();
}

// モニタの更新
function updateMonitor() {
    monitor.textContent = totalAmount;
}

// 商品ボタンの購入可否（ランプ点灯）の更新
function updateProductButtons() {
    const productButtons = document.querySelectorAll('.btn-product');
    productButtons.forEach(btn => {
        const price = parseInt(btn.dataset.price, 10);
        // 投入金額が価格以上ならボタンを有効化（クリック可能に）
        if (totalAmount >= price) {
            btn.disabled = false;
        } else {
            btn.disabled = true;
        }
    });
}

async function purchaseProduct(productId, price, colorClass) {
    try {
        const response = await fetch('api_purchase.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ product_id: productId })
        });
        const result = await response.json();

        if (result.success) {
            // 金額減算と表示更新
            totalAmount -= price;
            updateMonitor();
            updateProductButtons();

            // アニメーション用のDOM取得
            const viewport = document.getElementById('app-viewport');
            const dispenser = document.querySelector('.dispenser');
            const vendedItem = document.getElementById('vended-item');

            // 【重要】ここでDBから返ってきた確実なデータを使ってURA判定をする
            const isSecret = (result.data.is_ura == 1);

            viewport.scrollTo({ top: dispenser.offsetTop - 100, behavior: 'smooth' });

            // 【演出2】スクロールが終わる頃（800ミリ秒後）に商品を落とす
            setTimeout(() => {
                // 判定結果を使ってクラスを付与
                if (isSecret) {
                    vendedItem.className = 'vended-item item-ura drop-anim';
                } else {
                    vendedItem.className = `vended-item ${colorClass} drop-anim`;
                }

                // 【演出3】落ちてから少し間を置いて（1200ミリ秒後）、ポップアップ表示
                setTimeout(() => {
                    showModal(result.data);
                }, 1200);

            }, 800);

        } else {
            alert('エラーが発生しました: ' + result.error);
        }
    } catch (error) {
        console.error('購入処理に失敗しました:', error);
    }
}

// モーダルの表示
function showModal(characterData) {
    document.getElementById('modal-name').textContent = characterData.name;

    // 画像表示部分: img 要素があればそのまま利用し、なければ span の中に生成する
    const modalImageContainer = document.getElementById('modal-image');
    let imageElement;

    if (modalImageContainer && modalImageContainer.tagName.toLowerCase() === 'img') {
        imageElement = modalImageContainer;
    } else {
        imageElement = document.createElement('img');
        imageElement.id = 'modal-image';
        imageElement.alt = `${characterData.name} の画像`;
        if (modalImageContainer) {
            modalImageContainer.innerHTML = '';
            modalImageContainer.appendChild(imageElement);
        }
    }

    imageElement.src = characterData.image_path;
    imageElement.alt = `${characterData.name} の画像`;

    const imagePathSpan = document.getElementById('modal-image-path');
    if (imagePathSpan) {
        imagePathSpan.textContent = characterData.image_path;
    }

    document.getElementById('modal-audio').textContent = characterData.audio_path;
    document.getElementById('modal-link').href = characterData.profile_link;

    resultModal.style.display = 'block';
}

// モーダルを閉じる
btnCloseModal.addEventListener('click', () => {
    resultModal.style.display = 'none';
    
    // 取り出し口の商品を消す（初期状態に戻す）
    document.getElementById('vended-item').className = 'vended-item';
    
    // カメラを一番上の自販機全体が見える位置に戻す
    document.getElementById('app-viewport').scrollTo({
        top: 0,
        behavior: 'smooth'
    });
});

// 硬貨ボタンのイベントリスナー登録
coinButtons.forEach(btn => {
    btn.addEventListener('click', (e) => {
        const amount = parseInt(e.target.dataset.amount, 10);
        addMoney(amount);
    });
});

// 返金レバー（リセット）のイベント
btnRefund.addEventListener('click', () => {
    totalAmount = 0;
    updateMonitor();
    updateProductButtons();
});

// 画面読み込み時に実行
initVendingMachine();