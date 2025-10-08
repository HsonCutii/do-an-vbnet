create database QuanLySach;
go
use QuanLySach;



-- Bảng Sách
CREATE TABLE Sach (
    MaSach INT PRIMARY KEY,
    TenTacGia NVARCHAR(100),
    TenSach NVARCHAR(200),
    TheLoai NVARCHAR(100),
    SoLuong INT,
    NamXuatBan INT
);

-- Bảng Độc Giả
CREATE TABLE DocGia (
    MaDocGia INT PRIMARY KEY,
    TenDocGia NVARCHAR(100),
    DiaChi NVARCHAR(200),
    SoDienThoai NVARCHAR(20)
);

-- Bảng Nhân Viên
CREATE TABLE NhanVien (
    MaNhanVien INT PRIMARY KEY,
    TenNhanVien NVARCHAR(100),
    ChucVu NVARCHAR(50),
    DiaChi NVARCHAR(200),
    SoDienThoai NVARCHAR(20)
);

-- Bảng Phiếu Mượn (liên kết với Độc Giả và Nhân Viên)
CREATE TABLE PhieuMuon (
    MaPhieuMuon INT PRIMARY KEY,
    MaDocGia INT,
    MaNhanVien INT,
    NgayMuon DATE,
    NgayTra DATE,
    FOREIGN KEY (MaDocGia) REFERENCES DocGia(MaDocGia),
    FOREIGN KEY (MaNhanVien) REFERENCES NhanVien(MaNhanVien)
);

-- Bảng Chi Tiết Phiếu Mượn (liên kết với Phiếu Mượn, Sách, Nhân Viên)
CREATE TABLE ChiTietPhieuMuon (
    MaPhieuMuon INT,
    MaSach INT,
    MaNhanVien INT,
    SoLuongMuon INT,
    PRIMARY KEY (MaPhieuMuon, MaSach, MaNhanVien),
    FOREIGN KEY (MaPhieuMuon) REFERENCES PhieuMuon(MaPhieuMuon),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach),
    FOREIGN KEY (MaNhanVien) REFERENCES NhanVien(MaNhanVien)
);

-- DỮ LIỆU MẪU

-- Sách
INSERT INTO Sach VALUES (1, N'Nguyễn Nhật Ánh', N'Mắt Biếc', N'Tiểu thuyết', 10, 2010);
INSERT INTO Sach VALUES (2, N'J.K. Rowling', N'Harry Potter và Hòn Đá Phù Thủy', N'Fantasy', 15, 2000);
INSERT INTO Sach VALUES (3, N'Harper Lee', N'Giết Con Chim Nhại', N'Văn học', 8, 1960);
INSERT INTO Sach VALUES (4, N'George Orwell', N'1984', N'Chính trị', 12, 1949);
INSERT INTO Sach VALUES (5, N'Paulo Coelho', N'Nhà Giả Kim', N'Tiểu thuyết', 9, 1988);
INSERT INTO Sach VALUES (6, N'Nguyễn Minh Châu', N'Bến Quê', N'Văn học', 7, 1985);
INSERT INTO Sach VALUES (7, N'Erich Fromm', N'Nghệ Thuật Yêu', N'Tâm lý', 6, 1956);
INSERT INTO Sach VALUES (8, N'Nguyễn Huy Thiệp', N'Tướng Về Hưu', N'Văn học', 5, 1987);

-- Độc Giả
INSERT INTO DocGia VALUES (1, N'Nguyễn Văn A', N'Hà Nội', '0912345678');
INSERT INTO DocGia VALUES (2, N'Trần Thị B', N'Hải Phòng', '0987654321');
INSERT INTO DocGia VALUES (3, N'Lê Văn C', N'Đà Nẵng', '0909123456');
INSERT INTO DocGia VALUES (4, N'Phạm Thị D', N'Hồ Chí Minh', '0932123456');
INSERT INTO DocGia VALUES (5, N'Hoàng Văn E', N'Cần Thơ', '0943123456');
INSERT INTO DocGia VALUES (6, N'Vũ Thị F', N'Quảng Ninh', '0954123456');
INSERT INTO DocGia VALUES (7, N'Đỗ Văn G', N'Bắc Ninh', '0965123456');
INSERT INTO DocGia VALUES (8, N'Ngô Thị H', N'Hà Tĩnh', '0976123456');

-- Nhân Viên
INSERT INTO NhanVien VALUES (1, N'Nguyễn Văn K', N'Thủ thư', N'Hà Nội', '0911000001');
INSERT INTO NhanVien VALUES (2, N'Trần Thị L', N'Quản lý', N'Hải Phòng', '0911000002');
INSERT INTO NhanVien VALUES (3, N'Lê Văn M', N'Bảo vệ', N'Đà Nẵng', '0911000003');
INSERT INTO NhanVien VALUES (4, N'Phạm Thị N', N'Thủ thư', N'Hồ Chí Minh', '0911000004');
INSERT INTO NhanVien VALUES (5, N'Hoàng Văn O', N'Kế toán', N'Cần Thơ', '0911000005');
INSERT INTO NhanVien VALUES (6, N'Vũ Thị P', N'Thủ thư', N'Quảng Ninh', '0911000006');
INSERT INTO NhanVien VALUES (7, N'Đỗ Văn Q', N'Bảo vệ', N'Bắc Ninh', '0911000007');
INSERT INTO NhanVien VALUES (8, N'Ngô Thị R', N'Quản lý', N'Hà Tĩnh', '0911000008');

-- Phiếu Mượn (gán MaNhanVien lần lượt từ 1 đến 8)
INSERT INTO PhieuMuon VALUES (1, 1, 1, '2024-05-01', '2024-05-10');
INSERT INTO PhieuMuon VALUES (2, 2, 2, '2024-05-02', '2024-05-12');
INSERT INTO PhieuMuon VALUES (3, 3, 3, '2024-05-03', '2024-05-13');
INSERT INTO PhieuMuon VALUES (4, 4, 4, '2024-05-04', '2024-05-14');
INSERT INTO PhieuMuon VALUES (5, 5, 5, '2024-05-05', '2024-05-15');
INSERT INTO PhieuMuon VALUES (6, 6, 6, '2024-05-06', '2024-05-16');
INSERT INTO PhieuMuon VALUES (7, 7, 7, '2024-05-07', '2024-05-17');
INSERT INTO PhieuMuon VALUES (8, 8, 8, '2024-05-08', '2024-05-18');

-- Chi Tiết Phiếu Mượn (MaNhanVien trùng với MaNhanVien của Phiếu Mượn)
INSERT INTO ChiTietPhieuMuon VALUES (1, 1, 1, 1);
INSERT INTO ChiTietPhieuMuon VALUES (1, 2, 1, 2);
INSERT INTO ChiTietPhieuMuon VALUES (2, 3, 2, 1);
INSERT INTO ChiTietPhieuMuon VALUES (2, 4, 2, 1);
INSERT INTO ChiTietPhieuMuon VALUES (3, 5, 3, 1);
INSERT INTO ChiTietPhieuMuon VALUES (4, 6, 4, 2);
INSERT INTO ChiTietPhieuMuon VALUES (5, 7, 5, 1);
INSERT INTO ChiTietPhieuMuon VALUES (6, 8, 6, 1);