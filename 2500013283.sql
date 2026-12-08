USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'2500013283')
BEGIN
    ALTER DATABASE [2500013283] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE [2500013283];
END
GO

CREATE DATABASE [2500013283];
GO

USE [2500013283];
GO

CREATE TABLE TraSua (
    Id INT PRIMARY KEY IDENTITY(1,1),
    TenMon NVARCHAR(200) NOT NULL,
    Gia INT NOT NULL,
    DanhMuc NVARCHAR(100),
    MoTa NVARCHAR(MAX),
    HinhAnh NVARCHAR(500)
);
GO

CREATE TABLE TaiKhoan (
    Id INT PRIMARY KEY IDENTITY(1,1),
    TenDangNhap NVARCHAR(50) NOT NULL UNIQUE,
    MatKhau NVARCHAR(100) NOT NULL,
    HoTen NVARCHAR(100)
);
GO

INSERT INTO TaiKhoan (TenDangNhap, MatKhau, HoTen) VALUES
(N'admin', N'123456', N'Nguyễn Khánh Dương');
GO

INSERT INTO TraSua (TenMon, Gia, DanhMuc, MoTa, HinhAnh) VALUES
(N'Trà Sữa Trân Châu Đường Đen', 35000, N'Trà Sữa', N'Đậm vị trà đen hòa quyện sữa tươi thanh trùng và trân châu đường đen dẻo thơm.', 'https://images.unsplash.com/photo-1527661591475-527312dd65f5?w=500'),
(N'Trà Sữa Thái Xanh', 30000, N'Trà Thái', N'Vị thanh mát đặc trưng của trà Thái xanh kết hợp lớp sữa béo ngậy.', 'https://images.unsplash.com/photo-1541658016709-82535e94bc69?w=500'),
(N'Hồng Trà Macchiato', 40000, N'Macchiato', N'Hồng trà đậm đà phủ lớp váng sữa Macchiato sánh mịn mặn nhẹ.', 'https://images.unsplash.com/photo-1576092768241-dec231879fc3?w=500'),
(N'Trà Sữa Oolong Kem Cheese', 45000, N'Trà Sữa', N'Trà Oolong thơm nồng kết hợp lớp kem phô mai béo ngậy đậm vị.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=500'),
(N'Trà Đào Cam Sả', 38000, N'Trà Trái Cây', N'Vị chua ngọt thanh mát của đào tươi hòa quyện hương sả sảng khoái.', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=500'),
(N'Trà Sữa Matcha Đậu Đỏ', 42000, N'Matcha', N'Matcha Uji Nhật Bản chuẩn vị kèm topping đậu đỏ bùi ngọt.', 'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?w=500');
GO