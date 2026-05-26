<?php
class Database {
    private $host = "127.0.0.1";
    private $db_name = "banhang"; // Tên database vừa tạo trong HeidiSQL
    private $username = "root";   // Mặc định của Laragon
    private $password = "";       // Mặc định của Laragon là rỗng
    public $conn;

    public function getConnection() {
        $this->conn = null;
        try {
            // Sử dụng PDO để kết nối
            $this->conn = new PDO("mysql:host=" . $this->host . ";dbname=" . $this->db_name . ";charset=utf8", $this->username, $this->password);
            $this->conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        } catch(PDOException $exception) {
            echo "Lỗi kết nối CSDL: " . $exception->getMessage();
        }
        return $this->conn;
    }
}
?>