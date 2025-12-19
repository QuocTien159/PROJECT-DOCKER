<!-- Cấu hình CSDL bằng PDO -->
<?php
// config.php
define('DB_HOST','db');      // tên service trong docker-compose
define('DB_NAME','qlsv');
define('DB_USER','root');
define('DB_PASS','root123');


try {
    // Tạo kết nối PDO tới MySQL
    $pdo = new PDO(
        "mysql:host=".DB_HOST.";dbname=".DB_NAME.";
        charset=utf8mb4",
        DB_USER,
        DB_PASS
    );

    // Bật chế độ báo lỗi bằng Exception (dễ debug)
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

} catch(PDOException $e){
    // Nếu kết nối lỗi → dừng chương trình và báo lỗi
    die("Kết nối DB lỗi: " . $e->getMessage());
}

