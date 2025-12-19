-- bảng lớp học
CREATE TABLE IF NOT EXISTS lophoc (
  malop INT PRIMARY KEY,
  tenlop VARCHAR(100) NOT NULL
);

-- bảng sinh viên
CREATE TABLE IF NOT EXISTS sinhvien (
  masv INT PRIMARY KEY,
  tensv VARCHAR(150) NOT NULL,
  malop INT NOT NULL,
  sdt VARCHAR(15),
  FOREIGN KEY (malop) REFERENCES lophoc(malop) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- dữ liệu mẫu
INSERT INTO lophoc (malop, tenlop) VALUES
(1, 'KTPM-01'),
(2, 'CNTT-02'),
(3, 'QTKD-01');

INSERT INTO sinhvien (masv, tensv, malop, sdt) VALUES
(101, 'Nguyen Van A', 1, '0909123456'),
(102, 'Tran Thi B', 2, '0912345678'),
(103, 'Le Van C', 1, '0987654321'),
(104, 'Pham Thi D', 3, '0977111222'),
(105, 'Hoang Van E', 2, '0966332211'),
(106, 'Do Thi F', 1, '0955123456');