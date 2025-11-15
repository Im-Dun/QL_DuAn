/*
Nhóm: 2 thành viên
 - Đào Tiến Dũng (ddung2281@gmail.com)
 - Đồng Đức Hoàng
*/
CREATE DATABASE QL_DuAn;
GO

USE QL_DuAn;
GO

CREATE TABLE PHONGBAN (
    MaPB INT PRIMARY KEY,
    TenPB NVARCHAR(100)
);

CREATE TABLE NHANVIEN (
    MaNV INT PRIMARY KEY,
    HoTen NVARCHAR(100),
    NgaySinh DATE,
    GioiTinh NVARCHAR(10),
    DiaChi NVARCHAR(200),
    MaPB INT NULL,
    FOREIGN KEY (MaPB) REFERENCES PHONGBAN(MaPB)
);

CREATE TABLE QUANLY (
    MaNV INT PRIMARY KEY,
    MaPB INT,
    FOREIGN KEY (MaNV) REFERENCES NHANVIEN(MaNV),
    FOREIGN KEY (MaPB) REFERENCES PHONGBAN(MaPB)
);

CREATE TABLE DUAN (
    MaDA INT PRIMARY KEY,
    TenDA NVARCHAR(100),
    NgayBD DATE,
    NgayKT DATE
);

CREATE TABLE THAMGIA (
    MaNV INT,
    MaDA INT,
    PRIMARY KEY (MaNV, MaDA),
    FOREIGN KEY (MaNV) REFERENCES NHANVIEN(MaNV),
    FOREIGN KEY (MaDA) REFERENCES DUAN(MaDA)
);

CREATE TABLE HOATDONG (
    MaHD INT PRIMARY KEY,
    TenHD NVARCHAR(100)
);

CREATE TABLE PHANCONG (
    MaPB INT,
    MaHD INT,
    ThoiGian DATE,
    PRIMARY KEY (MaPB, MaHD, ThoiGian),
    FOREIGN KEY (MaPB) REFERENCES PHONGBAN(MaPB),
    FOREIGN KEY (MaHD) REFERENCES HOATDONG(MaHD)
);
ALTER TABLE NHANVIEN
ADD Luong DECIMAL(18,2) DEFAULT 0;
GO
UPDATE NHANVIEN
SET Luong = 8000000 + (MaNV * 100000); -- ví dụ tăng dần theo mã nhân viên
GO
ALTER TABLE NHANVIEN
ADD Email NVARCHAR(150);
GO
UPDATE NHANVIEN
SET Email = LOWER(
    LEFT(PARSENAME(REPLACE(HoTen, ' ', '.'), 1), 10)
    + '.' + CAST(MaNV AS NVARCHAR(10)) + '@duan.vn'
);
GO

-- Bảng CotMoc: Quản lý các cột mốc của dự án
CREATE TABLE CotMoc (
    MaCotMoc INT IDENTITY(1,1) PRIMARY KEY,
    MaDuAn INT NOT NULL,
    TenCotMoc NVARCHAR(200) NOT NULL,
    NgayMucTieu DATE NOT NULL,
    NgayDatDuoc DATE NULL,
    GhiChu NVARCHAR(500) NULL,
    FOREIGN KEY (MaDuAn) REFERENCES DUAN(MaDA)
);
GO

--Insert dữ liệu
INSERT INTO CotMoc (MaDuAn, TenCotMoc, NgayMucTieu, NgayDatDuoc, GhiChu) VALUES
(201, N'Khởi tạo dự án', '2024-01-15', '2024-01-15', N'Bắt đầu dự án chính'),
(201, N'Hoàn thành tài liệu yêu cầu', '2024-02-10', '2024-02-12', N'Giai đoạn thu thập yêu cầu'),
(201, N'Thiết kế sơ bộ', '2024-03-01', '2024-03-05', N'Giai đoạn thiết kế'),
(202, N'Thiết kế chi tiết', '2024-04-10', '2024-04-09', N'Thiết kế hệ thống backend'),
(202, N'Lập trình module 1', '2024-05-01', NULL, N'Đang tiến hành'),
(202, N'Lập trình module 2', '2024-05-20', NULL, N'Chưa bắt đầu'),
(203, N'Kiểm thử nội bộ', '2024-06-15', NULL, N'Đang chuẩn bị test'),
(203, N'Chạy thử nghiệm', '2024-07-10', NULL, N'Đợi dữ liệu mẫu'),
(204, N'Triển khai bản beta', '2024-08-01', NULL, N'Đã gửi khách hàng'),
(204, N'Sửa lỗi sau kiểm thử', '2024-08-20', NULL, N'Đang sửa lỗi'),
(205, N'Đánh giá kết quả', '2024-09-01', NULL, N'Chuẩn bị báo cáo'),
(205, N'Nghiệm thu nội bộ', '2024-09-15', NULL, N'Đang chờ duyệt'),
(206, N'Bàn giao bản chính thức', '2024-10-05', NULL, N'Sắp hoàn thành'),
(206, N'Đào tạo người dùng', '2024-10-10', NULL, N'Đang lên kế hoạch'),
(207, N'Kết thúc dự án', '2024-10-20', NULL, N'Chờ xác nhận hoàn tất');
GO

INSERT INTO PHONGBAN VALUES
(1, N'Phòng CNTT'), (2, N'Phòng Nhân sự'), (3, N'Phòng Kế toán'),
(4, N'Phòng Marketing'), (5, N'Phòng Kỹ thuật'), (6, N'Phòng Thiết kế'),
(7, N'Phòng Bán hàng'), (8, N'Phòng QA'), (9, N'Phòng Nghiên cứu'),
(10, N'Phòng Pháp lý'), (11, N'Phòng Sản xuất'), (12, N'Phòng Hành chính'),
(13, N'Phòng Logistics'), (14, N'Phòng Đối ngoại'), (15, N'Phòng Dự án'),
(16, N'Phòng Chăm sóc KH'), (17, N'Phòng Kiểm thử'), (18, N'Phòng Mạng'),
(19, N'Phòng An ninh mạng'), (20, N'Phòng Đào tạo');

INSERT INTO NHANVIEN VALUES
(101, N'Nguyễn Văn A', '1990-01-01', N'Nam', N'Hà Nội', 1),
(102, N'Trần Thị B', '1992-03-15', N'Nữ', N'Hải Phòng', 2),
(103, N'Lê Văn C', '1988-05-20', N'Nam', N'TP.HCM', 1),
(104, N'Phạm Thị D', '1995-08-12', N'Nữ', N'Cần Thơ', NULL),
(105, N'Hoàng Văn E', '1991-06-22', N'Nam', N'Đà Nẵng', 3),
(106, N'Ngô Thị F', '1993-02-10', N'Nữ', N'Nghệ An', 4),
(107, N'Bùi Văn G', '1990-09-18', N'Nam', N'Thanh Hóa', 5),
(108, N'Đỗ Thị H', '1994-12-01', N'Nữ', N'Hà Nội', 6),
(109, N'Phan Văn I', '1996-07-30', N'Nam', N'HCM', 7),
(110, N'Nguyễn Thị J', '1991-11-25', N'Nữ', N'Bình Dương', 8),
(111, N'Trần Văn K', '1989-10-14', N'Nam', N'TP.HCM', 9),
(112, N'Lê Thị L', '1995-03-09', N'Nữ', N'Cần Thơ', 10),
(113, N'Phạm Văn M', '1987-08-05', N'Nam', N'Hà Nội', 11),
(114, N'Nguyễn Thị N', '1992-04-28', N'Nữ', N'Huế', 12),
(115, N'Hồ Văn O', '1985-05-17', N'Nam', N'Nghệ An', 13),
(116, N'Cao Thị P', '1993-10-30', N'Nữ', N'Bắc Ninh', 14),
(117, N'Mai Văn Q', '1990-07-08', N'Nam', N'TP.HCM', 15),
(118, N'Tạ Thị R', '1994-11-02', N'Nữ', N'Bình Định', 16),
(119, N'Võ Văn S', '1988-01-27', N'Nam', N'Tây Ninh', 17),
(120, N'Đinh Thị T', '1996-06-18', N'Nữ', N'Lào Cai', 18);

INSERT INTO QUANLY VALUES
(101, 1), (102, 2), (105, 3), (106, 4), (107, 5),
(108, 6), (109, 7), (110, 8), (111, 9), (112, 10),
(113, 11), (114, 12), (115, 13), (116, 14), (117, 15),
(118, 16), (119, 17), (120, 18), (103, 19), (104, 20);

INSERT INTO DUAN VALUES
(201, N'Dự án A', '2024-01-01', '2024-06-30'),
(202, N'Dự án B', '2024-07-01', '2024-12-31'),
(203, N'Dự án C', '2025-01-01', '2025-06-30'),
(204, N'Dự án D', '2023-05-01', '2023-11-30'),
(205, N'Dự án E', '2022-03-15', '2022-09-15'),
(206, N'Dự án F', '2024-02-10', '2024-08-10'),
(207, N'Dự án G', '2024-09-01', '2025-03-01'),
(208, N'Dự án H', '2023-01-01', '2023-06-01'),
(209, N'Dự án I', '2025-04-01', '2025-10-01'),
(210, N'Dự án J', '2023-07-01', '2024-01-01'),
(211, N'Dự án K', '2024-03-01', '2024-07-01'),
(212, N'Dự án L', '2023-09-01', '2024-02-01'),
(213, N'Dự án M', '2022-11-01', '2023-04-01'),
(214, N'Dự án N', '2024-05-01', '2024-11-01'),
(215, N'Dự án O', '2023-08-01', '2024-02-01'),
(216, N'Dự án P', '2024-06-15', '2025-01-15'),
(217, N'Dự án Q', '2025-01-01', '2025-06-01'),
(218, N'Dự án R', '2023-10-01', '2024-03-01'),
(219, N'Dự án S', '2023-12-01', '2024-06-01'),
(220, N'Dự án T', '2024-09-15', '2025-04-15'),
(222, N'Dự án trống', '2025-06-23', '2025-06-24'); 

INSERT INTO THAMGIA VALUES
(101, 201), (101, 202), (102, 201), (103, 202),
(104, 203), (105, 204), (106, 205), (107, 206), (108, 207), (109, 208),
(110, 209), (111, 210), (112, 211), (113, 212), (114, 213),
(115, 214), (116, 215), (117, 216), (118, 217), (119, 218),
(120, 219), (101, 220), (102, 203), (103, 204), (104, 205),
(105, 206), (106, 207), (107, 208), (108, 209), (109, 210);

INSERT INTO HOATDONG VALUES
(301, N'Triển khai phần mềm'), (302, N'Bảo trì hệ thống'),
(303, N'Phân tích yêu cầu'), (304, N'Thiết kế UI/UX'),
(305, N'Kiểm thử chức năng'), (306, N'Triển khai DevOps'),
(307, N'Quản lý máy chủ'), (308, N'Nâng cấp hệ thống'),
(309, N'Đào tạo người dùng'), (310, N'Tư vấn giải pháp'),
(311, N'Phát triển Backend'), (312, N'Phát triển Frontend'),
(313, N'Tối ưu hiệu suất'), (314, N'Triển khai AI'),
(315, N'Ứng cứu sự cố'), (316, N'Backup dữ liệu'),
(317, N'Giám sát hệ thống'), (318, N'Thiết lập mạng nội bộ'),
(319, N'Bảo mật dữ liệu'), (320, N'Tổ chức hội thảo'),
(322, N'Hoạt động chưa phân công');	

INSERT INTO PHANCONG VALUES
(1, 301, '2024-04-01'), (2, 302, '2024-05-10'),
(3, 303, '2024-03-05'), (4, 304, '2024-06-01'),
(5, 305, '2024-07-15'),(6, 306, '2024-08-01'),
(7, 307, '2024-09-12'), (8, 308, '2024-10-22'),
(9, 309, '2024-11-01'), (10, 310, '2024-12-05'),
(11, 311, '2024-06-18'), (12, 312, '2024-07-25'),
(13, 313, '2024-08-20'), (14, 314, '2024-09-30'),
(15, 315, '2024-10-15'), (16, 316, '2024-11-21'),
(17, 317, '2024-12-30'), (18, 318, '2025-01-10'),
(19, 319, '2025-02-01'), (20, 320, '2025-03-05'),
(1, 305, '2024-04-05'), (1, 306, '2024-04-10'),
(2, 307, '2024-05-12'), (3, 308, '2024-06-06'),
(4, 309, '2024-06-20');

UPDATE NHANVIEN
SET Email = LOWER(
    LEFT(PARSENAME(REPLACE(HoTen, ' ', '.'), 1), 10)
    + '.' + CAST(MaNV AS NVARCHAR(10)) + '@duan.vn'
);
GO

    
/*
--Truy vấn cơ bản
-- 1. Thêm nhân viên mới
INSERT INTO NHANVIEN VALUES (121, N'Ngô Thị U', '1997-01-01', N'Nữ', N'Hải Dương', 1);

-- 2. Thêm phòng ban mới
INSERT INTO PHONGBAN VALUES (21, N'Phòng Khách hàng');

-- 3. Thêm dự án mới
INSERT INTO DUAN VALUES (221, N'Dự án U', '2025-01-01', '2025-12-31');

-- 4. Thêm hoạt động mới
INSERT INTO HOATDONG VALUES (321, N'Đánh giá hiệu quả');

-- 5. Thêm phân công mới
INSERT INTO PHANCONG VALUES (21, 321, '2025-02-01');

-- 6. Thêm quan hệ quản lý mới
INSERT INTO QUANLY VALUES (121, 21);

-- 7. Nhân viên mới không thuộc phòng ban
INSERT INTO NHANVIEN VALUES (122, N'Phan Văn V', '1990-09-09', N'Nam', N'Thanh Hóa', NULL);

-- 8. Thêm nhân viên và gán vào dự án
INSERT INTO NHANVIEN VALUES (123, N'Trần Thị W', '1998-02-28', N'Nữ', N'Nha Trang', 2);
INSERT INTO THAMGIA VALUES (123, 221);

-- 9. Nhân viên tham gia 2 dự án
INSERT INTO THAMGIA VALUES (121, 201), (121, 202);

-- 10. Thêm hoạt động khác cho phòng ban 1
INSERT INTO PHANCONG VALUES (1, 302, '2025-01-01');

-- 11. Cập nhật địa chỉ nhân viên 105
UPDATE NHANVIEN SET DiaChi = N'Bắc Giang' WHERE MaNV = 105;

-- 12. Chuyển nhân viên 106 sang phòng ban 1
UPDATE NHANVIEN SET MaPB = 1 WHERE MaNV = 106;

-- 13. Đổi tên dự án 201
UPDATE DUAN SET TenDA = N'Dự án Alpha' WHERE MaDA = 201;

-- 14. Đổi giới tính nhân viên 122 thành 'Nữ'
UPDATE NHANVIEN SET GioiTinh = N'Nữ' WHERE MaNV = 122;

-- 15. Cập nhật thời gian phân công của phòng 1 và hoạt động 301
UPDATE PHANCONG SET ThoiGian = '2024-04-05' WHERE MaPB = 1 AND MaHD = 301;

-- 16. Xóa tất cả các phân công liên quan trước khi xóa hoạt động
DELETE FROM PHANCONG WHERE MaHD = 321;
DELETE FROM HOATDONG WHERE MaHD = 321;

-- 17. Xóa nhân viên không thuộc phòng ban nào và không có tham gia, quản lý, phân công
DELETE FROM THAMGIA WHERE MaNV IN (
    SELECT MaNV FROM NHANVIEN WHERE MaPB IS NULL
);
DELETE FROM QUANLY WHERE MaNV IN (
    SELECT MaNV FROM NHANVIEN WHERE MaPB IS NULL
);
DELETE FROM NHANVIEN WHERE MaPB IS NULL;

-- 18. Xóa phân công của phòng 2 với hoạt động 302
DELETE FROM PHANCONG WHERE MaPB = 2 AND MaHD = 302;

-- 19. Xóa tất cả tham gia của nhân viên 121
DELETE FROM THAMGIA WHERE MaNV = 121;

-- 20. Xóa dự án có mã 220
DELETE FROM THAMGIA WHERE MaDA = 220;
DELETE FROM DUAN WHERE MaDA = 220;

-- 21. Xem danh sách tất cả phòng ban
SELECT * FROM PHONGBAN;

-- 22. Xem thông tin tất cả nhân viên
SELECT MaNV, HoTen, DiaChi FROM NHANVIEN;

-- 23. Liệt kê nhân viên làm ở Hà Nội
SELECT * FROM NHANVIEN WHERE DiaChi = N'Hà Nội';

-- 24. Liệt kê dự án bắt đầu trong năm 2024
SELECT * FROM DUAN WHERE YEAR(NgayBD) = 2024;

-- 25. Liệt kê các hoạt động được phân công cho phòng ban 1
SELECT * FROM PHANCONG WHERE MaPB = 1;

-- 26. Lấy tên và mã nhân viên thuộc phòng ban 2
SELECT MaNV, HoTen FROM NHANVIEN WHERE MaPB = 2;

-- 27. Lấy danh sách nhân viên sinh sau năm 1990
SELECT * FROM NHANVIEN WHERE YEAR(NgaySinh) > 1990;

-- 28. Liệt kê các mã hoạt động chưa có phân công
SELECT MaHD FROM HOATDONG WHERE MaHD NOT IN (SELECT DISTINCT MaHD FROM PHANCONG);

-- 29. Lấy tên nhân viên và tên phòng ban
SELECT NV.HoTen, PB.TenPB
FROM NHANVIEN NV JOIN PHONGBAN PB ON NV.MaPB = PB.MaPB;

-- 30. Lấy các nhân viên có họ bắt đầu bằng 'Nguyễn'
SELECT * FROM NHANVIEN WHERE HoTen LIKE N'Nguyễn%';
--Truy vấn nâng cao
-- 31. Đếm số nhân viên ở mỗi phòng ban
SELECT MaPB, COUNT(*) AS SoNhanVien
FROM NHANVIEN
GROUP BY MaPB;

-- 32. Tìm phòng ban có nhiều hơn 2 nhân viên
SELECT MaPB
FROM NHANVIEN
GROUP BY MaPB
HAVING COUNT(*) > 2;

-- 33. Tính số dự án mỗi nhân viên đã tham gia
SELECT MaNV, COUNT(MaDA) AS SoDuAn
FROM THAMGIA
GROUP BY MaNV;

-- 34. Tìm nhân viên tham gia nhiều hơn 1 dự án
SELECT MaNV
FROM THAMGIA
GROUP BY MaNV
HAVING COUNT(MaDA) > 1;

-- 35. Tìm nhân viên chưa tham gia bất kỳ dự án nào
SELECT * FROM NHANVIEN
WHERE MaNV NOT IN (SELECT MaNV FROM THAMGIA);

-- 36. Dự án chưa có ai tham gia
SELECT * FROM DUAN
WHERE MaDA NOT IN (SELECT MaDA FROM THAMGIA);

-- 37. Tính tuổi của mỗi nhân viên
SELECT MaNV, HoTen, YEAR(GETDATE()) - YEAR(NgaySinh) AS Tuoi
FROM NHANVIEN;

-- 38. Tìm phòng ban có phân công hoạt động sau 01/05/2024
SELECT DISTINCT MaPB
FROM PHANCONG
WHERE ThoiGian > '2024-05-01';

-- 39. Tìm nhân viên làm ở Hà Nội và thuộc phòng CNTT
SELECT NV.HoTen
FROM NHANVIEN NV JOIN PHONGBAN PB ON NV.MaPB = PB.MaPB
WHERE NV.DiaChi = N'Hà Nội' AND PB.TenPB = N'Phòng CNTT';

-- 40. Liệt kê tên nhân viên và số hoạt động của phòng ban họ thuộc
SELECT NV.HoTen, COUNT(PC.MaHD) AS SoHoatDong
FROM NHANVIEN NV
JOIN PHANCONG PC ON NV.MaPB = PC.MaPB
GROUP BY NV.HoTen;

SELECT PC.MaHD, COUNT(DISTINCT NV.MaNV) AS SoNhanVien
FROM PHANCONG PC
JOIN NHANVIEN NV ON NV.MaPB = PC.MaPB
GROUP BY PC.MaHD;

SELECT COUNT(DISTINCT NV.MaNV) AS SoNhanVienThamGia
FROM PHANCONG PC
JOIN NHANVIEN NV ON NV.MaPB = PC.MaPB
WHERE PC.MaHD = 305;
*/

--1) Views & Indexes (5 VIEW + 5 INDEX = 10 câu lệnh)

-- Tạo view: Danh sách nhân viên kèm phòng ban và số dự án tham gia
IF OBJECT_ID('vw_NhanVien_ThongTin', 'V') IS NOT NULL DROP VIEW vw_NhanVien_ThongTin;
GO
CREATE VIEW vw_NhanVien_ThongTin AS
SELECT nv.MaNV, nv.HoTen, nv.DiaChi, pb.TenPB, COUNT(tg.MaDA) AS SoDuAnThamGia
FROM NHANVIEN nv
LEFT JOIN PHONGBAN pb ON nv.MaPB = pb.MaPB
LEFT JOIN THAMGIA tg ON nv.MaNV = tg.MaNV
GROUP BY nv.MaNV, nv.HoTen, nv.DiaChi, pb.TenPB;
GO
SELECT * FROM vw_NhanVien_ThongTin;
GO

-- View: Danh sách phân công (Phòng ban - Hoạt động - Thời gian)
IF OBJECT_ID('vw_PhanCong_ChiTiet','V') IS NOT NULL DROP VIEW vw_PhanCong_ChiTiet;
GO
CREATE VIEW vw_PhanCong_ChiTiet AS
SELECT pc.MaPB, pb.TenPB, pc.MaHD, hd.TenHD, pc.ThoiGian
FROM PHANCONG pc
JOIN PHONGBAN pb ON pc.MaPB = pb.MaPB
JOIN HOATDONG hd ON pc.MaHD = hd.MaHD;
GO
SELECT * FROM vw_PhanCong_ChiTiet;
GO

-- View: Danh sách dự án và số nhân viên tham gia
IF OBJECT_ID('vw_DuAn_ThongKe','V') IS NOT NULL DROP VIEW vw_DuAn_ThongKe;
GO
CREATE VIEW vw_DuAn_ThongKe AS
SELECT d.MaDA, d.TenDA, COUNT(tg.MaNV) AS SoNguoiThamGia
FROM DUAN d
LEFT JOIN THAMGIA tg ON d.MaDA = tg.MaDA
GROUP BY d.MaDA, d.TenDA;
GO
SELECT * FROM vw_DuAn_ThongKe;
GO

-- View: Danh sách quản lý (MaNV - MaPB - TenNV)
IF OBJECT_ID('vw_QuanLy','V') IS NOT NULL DROP VIEW vw_QuanLy;
GO
CREATE VIEW vw_QuanLy AS
SELECT q.MaNV, nv.HoTen, q.MaPB, pb.TenPB
FROM QUANLY q
JOIN NHANVIEN nv ON q.MaNV = nv.MaNV
JOIN PHONGBAN pb ON q.MaPB = pb.MaPB;
GO
SELECT * FROM vw_QuanLy;
GO

-- View: Hoạt động chưa phân công (chưa có trong PHANCONG)
IF OBJECT_ID('vw_HoatDong_ChuaPhanCong','V') IS NOT NULL DROP VIEW vw_HoatDong_ChuaPhanCong;
GO
CREATE VIEW vw_HoatDong_ChuaPhanCong AS
SELECT hd.MaHD, hd.TenHD FROM HOATDONG hd
WHERE hd.MaHD NOT IN (SELECT DISTINCT MaHD FROM PHANCONG);
GO
SELECT * FROM vw_HoatDong_ChuaPhanCong;
GO

-- Indexes: tối ưu truy vấn
CREATE INDEX IX_THAMGIA_MaDA ON THAMGIA(MaDA);
CREATE INDEX IX_PHANCONG_MaPB ON PHANCONG(MaPB);
CREATE INDEX IX_NHANVIEN_MaPB ON NHANVIEN(MaPB);
CREATE INDEX IX_DUAN_NgayBD ON DUAN(NgayBD);
CREATE INDEX IX_PHONGBAN_TenPB ON PHONGBAN(TenPB);
GO
SELECT name, object_name(object_id) AS TableName
FROM sys.indexes
WHERE name LIKE 'IX_%';


--2) Stored Procedures & Cursor (10 procedures / cursors)
-- PROC 1: Lấy thông tin Nhân viên theo MaNV
IF OBJECT_ID('sp_LayNhanVienTheoMaNV','P') IS NOT NULL DROP PROCEDURE sp_LayNhanVienTheoMaNV;
GO
CREATE PROCEDURE sp_LayNhanVienTheoMaNV @MaNV INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM NHANVIEN WHERE MaNV = @MaNV;
END
GO
EXEC sp_LayNhanVienTheoMaNV @MaNV = 101;
GO

-- PROC 2: Thêm nhân viên mới (và trả về MaNV)
IF OBJECT_ID('sp_ThemNhanVien','P') IS NOT NULL DROP PROCEDURE sp_ThemNhanVien;
GO
CREATE PROCEDURE sp_ThemNhanVien
    @MaNV INT,
    @HoTen NVARCHAR(100),
    @NgaySinh DATE,
    @GioiTinh NVARCHAR(10),
    @DiaChi NVARCHAR(200),
    @MaPB INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO NHANVIEN (MaNV, HoTen, NgaySinh, GioiTinh, DiaChi, MaPB)
    VALUES (@MaNV, @HoTen, @NgaySinh, @GioiTinh, @DiaChi, @MaPB);
    SELECT @MaNV AS NewMaNV;
END
GO
DELETE FROM THAMGIA WHERE MaNV = 501;
DELETE FROM QUANLY WHERE MaNV = 501;
DELETE FROM NHANVIEN WHERE MaNV = 501;
EXEC sp_ThemNhanVien 
    @MaNV = 501, 
    @HoTen = N'Trần Văn Test',
    @NgaySinh = '2000-01-01',
    @GioiTinh = N'Nam',
    @DiaChi = N'Hà Nội',
    @MaPB = 1;
SELECT * FROM NHANVIEN WHERE MaNV = 501;
GO

-- PROC 3: Thêm tham gia (nhân viên tham gia dự án)
IF OBJECT_ID('sp_ThemThamGia','P') IS NOT NULL DROP PROCEDURE sp_ThemThamGia;
GO
CREATE PROCEDURE sp_ThemThamGia
    @MaNV INT, @MaDA INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM THAMGIA WHERE MaNV = @MaNV AND MaDA = @MaDA)
    BEGIN
        INSERT INTO THAMGIA (MaNV, MaDA) VALUES (@MaNV, @MaDA);
        SELECT 'Inserted' AS Result;
    END
    ELSE
        SELECT 'Exist' AS Result;
END
GO
EXEC sp_ThemThamGia @MaNV = 501, @MaDA = 201;
GO

-- PROC 4: Lấy dự án chưa có ai tham gia
IF OBJECT_ID('sp_DuAnChuaCoNguoi','P') IS NOT NULL DROP PROCEDURE sp_DuAnChuaCoNguoi;
GO
CREATE PROCEDURE sp_DuAnChuaCoNguoi
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM DUAN WHERE MaDA NOT IN (SELECT DISTINCT MaDA FROM THAMGIA);
END
GO
EXEC sp_DuAnChuaCoNguoi;
GO

-- PROC 5: Danh sách nhân viên theo phòng ban
IF OBJECT_ID('sp_NhanVienTheoPhong','P') IS NOT NULL DROP PROCEDURE sp_NhanVienTheoPhong;
GO
CREATE PROCEDURE sp_NhanVienTheoPhong @MaPB INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT MaNV, HoTen, NgaySinh, GioiTinh, DiaChi FROM NHANVIEN WHERE MaPB = @MaPB;
END
GO
EXEC sp_NhanVienTheoPhong @MaPB = 1;
GO

-- CURSOR 1: Liệt kê tất cả Quản lý và in ra (ví dụ dùng cursor)
IF OBJECT_ID('sp_LietKeQuanLy_Cursor','P') IS NOT NULL DROP PROCEDURE sp_LietKeQuanLy_Cursor;
GO
CREATE PROCEDURE sp_LietKeQuanLy_Cursor
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @m NVARCHAR(100);
    DECLARE cur CURSOR FOR SELECT CONCAT(q.MaNV, N' - ', nv.HoTen, N' - ', pb.TenPB) FROM QUANLY q JOIN NHANVIEN nv ON q.MaNV = nv.MaNV JOIN PHONGBAN pb ON q.MaPB = pb.MaPB;
    OPEN cur;
    FETCH NEXT FROM cur INTO @m;
    WHILE @@FETCH_STATUS = 0
    BEGIN
        PRINT @m;
        FETCH NEXT FROM cur INTO @m;
    END
    CLOSE cur;
    DEALLOCATE cur;
END
GO
EXEC sp_LietKeQuanLy_Cursor;
GO

-- CURSOR 2: Tăng lương cho phòng ban bằng cursor
IF OBJECT_ID('sp_TangLuong_Phong_Cursor','P') IS NOT NULL DROP PROCEDURE sp_TangLuong_Phong_Cursor;
GO
CREATE PROCEDURE sp_TangLuong_Phong_Cursor @MaPB INT, @PhanTram DECIMAL(5,2)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @id INT;
    DECLARE cur CURSOR FOR SELECT MaNV FROM NHANVIEN WHERE MaPB = @MaPB;
    OPEN cur;
    FETCH NEXT FROM cur INTO @id;
    WHILE @@FETCH_STATUS = 0
    BEGIN
        UPDATE NHANVIEN SET Luong = ISNULL(Luong,0) * (1 + @PhanTram/100) WHERE MaNV = @id;
        FETCH NEXT FROM cur INTO @id;
    END
    CLOSE cur;
    DEALLOCATE cur;
END
GO
EXEC sp_TangLuong_Phong_Cursor @MaPB = 1, @PhanTram = 10;
SELECT MaNV, HoTen, Luong FROM NHANVIEN WHERE MaPB = 1;
GO

-- PROC 6: Xóa phân công (phòng ban - hoạt động - thời gian)
IF OBJECT_ID('sp_XoaPhanCong','P') IS NOT NULL DROP PROCEDURE sp_XoaPhanCong;
GO
CREATE PROCEDURE sp_XoaPhanCong @MaPB INT, @MaHD INT, @ThoiGian DATE
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM PHANCONG WHERE MaPB = @MaPB AND MaHD = @MaHD AND ThoiGian = @ThoiGian;
    SELECT @@ROWCOUNT AS SoDongBiXoa;
END
GO
INSERT INTO PHANCONG (MaPB, MaHD, ThoiGian)
VALUES (2, 302, '2024-05-10');
EXEC sp_XoaPhanCong @MaPB = 2, @MaHD = 302, @ThoiGian = '2024-05-10';
GO

-- PROC 7: Cập nhật địa chỉ nhân viên
IF OBJECT_ID('sp_CapNhatDiaChi','P') IS NOT NULL DROP PROCEDURE sp_CapNhatDiaChi;
GO
CREATE PROCEDURE sp_CapNhatDiaChi @MaNV INT, @DiaChi NVARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE NHANVIEN SET DiaChi = @DiaChi WHERE MaNV = @MaNV;
    SELECT @@ROWCOUNT AS SoDongBiCapNhat;
END
GO
EXEC sp_CapNhatDiaChi @MaNV = 501, @DiaChi = N'Hải Phòng';
SELECT MaNV, HoTen, DiaChi FROM NHANVIEN WHERE MaNV = 501;
GO

-- PROC 8: Danh sách hoạt động theo phòng ban
IF OBJECT_ID('sp_HoatDongTheoPB','P') IS NOT NULL DROP PROCEDURE sp_HoatDongTheoPB;
GO
CREATE PROCEDURE sp_HoatDongTheoPB @MaPB INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT pc.MaHD, hd.TenHD, pc.ThoiGian FROM PHANCONG pc JOIN HOATDONG hd ON pc.MaHD = hd.MaHD WHERE pc.MaPB = @MaPB;
END
GO
EXEC sp_HoatDongTheoPB @MaPB = 1;
GO

-- PROC 9: Tính số dự án mỗi nhân viên tham gia (report)
IF OBJECT_ID('sp_BaoCao_SoDuAnNhanVien','P') IS NOT NULL DROP PROCEDURE sp_BaoCao_SoDuAnNhanVien;
GO
CREATE PROCEDURE sp_BaoCao_SoDuAnNhanVien
AS
BEGIN
    SET NOCOUNT ON;
    SELECT nv.MaNV, nv.HoTen, COUNT(tg.MaDA) AS SoDuAn FROM NHANVIEN nv LEFT JOIN THAMGIA tg ON nv.MaNV = tg.MaNV GROUP BY nv.MaNV, nv.HoTen;
END
GO
EXEC sp_BaoCao_SoDuAnNhanVien;
GO

-- PROC 10: Kiểm tra nhân viên chưa tham gia dự án (vì báo cáo)
IF OBJECT_ID('sp_NhanVienChuaThamGia','P') IS NOT NULL DROP PROCEDURE sp_NhanVienChuaThamGia;
GO
CREATE PROCEDURE sp_NhanVienChuaThamGia
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM NHANVIEN WHERE MaNV NOT IN (SELECT DISTINCT MaNV FROM THAMGIA);
END
GO
INSERT INTO NHANVIEN (MaNV, HoTen, NgaySinh, GioiTinh, DiaChi, MaPB, Luong)
VALUES
(901, N'Nguyễn Văn A', '1995-01-01', N'Nam', N'Hà Nội', 1, 9000000),
(902, N'Lê Thị B', '1998-03-10', N'Nữ', N'Hải Dương', 2, 8500000),
(903, N'Phạm Văn C', '1990-05-20', N'Nam', N'Hải Phòng', 1, 9200000),
(904, N'Trần Thị D', '1999-08-08', N'Nữ', N'Nam Định', 3, 8800000),
(905, N'Vũ Văn E', '1996-09-15', N'Nam', N'Bắc Giang', 2, 8700000);
INSERT INTO DUAN (MaDA, TenDA, NgayBD, NgayKT)
VALUES
(302, N'Dự án B', '2024-03-01', '2024-09-30'),
(301, N'Dự án A', '2024-01-01', '2024-12-31');
INSERT INTO THAMGIA (MaNV, MaDA)
VALUES
(901, 301),
(902, 301),
(903, 302);
EXEC sp_NhanVienChuaThamGia;
GO

--3) Triggers (10 trigger)

-- Tạo bảng AuditLog nếu chưa có
IF OBJECT_ID('dbo.AuditLog','U') IS NULL
CREATE TABLE AuditLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    EventTime DATETIME DEFAULT GETDATE(),
    EventType NVARCHAR(100),
    Details NVARCHAR(MAX)
);
GO


-- Trigger 1: Sau khi insert NHANVIEN -> ghi Audit
IF OBJECT_ID('trg_AfterInsert_NhanVien','TR') IS NOT NULL DROP TRIGGER trg_AfterInsert_NhanVien;
GO
CREATE TRIGGER trg_AfterInsert_NhanVien ON NHANVIEN
AFTER INSERT
AS
BEGIN
    INSERT INTO AuditLog(EventType, Details)
    SELECT N'Insert_NHANVIEN', CONCAT(N'MaNV=', i.MaNV, N'; HoTen=', i.HoTen) FROM inserted i;
END
GO
SELECT TOP 5 * FROM AuditLog ORDER BY LogID DESC;
GO

-- Trigger 2: Sau khi update NHANVIEN -> ghi Audit thay doi DiaChi
IF OBJECT_ID('trg_AfterUpdate_DiaChi','TR') IS NOT NULL DROP TRIGGER trg_AfterUpdate_DiaChi;
GO
CREATE TRIGGER trg_AfterUpdate_DiaChi ON NHANVIEN
AFTER UPDATE
AS
BEGIN
    IF UPDATE(DiaChi)
    BEGIN
        INSERT INTO AuditLog(EventType, Details)
        SELECT N'Update_DiaChi', CONCAT(N'MaNV=', i.MaNV, N'; NewDiaChi=', i.DiaChi) FROM inserted i;
    END
END
GO
UPDATE NHANVIEN SET DiaChi = N'Hải Dương' WHERE MaNV = 501;
SELECT TOP 5 * FROM AuditLog ORDER BY LogID DESC;
GO

-- Trigger 3: Sau khi delete NHANVIEN -> clean THAMGIA & QUANLY & PHANCONG refs and log
IF OBJECT_ID('trg_AfterDelete_NhanVien_Cascade','TR') IS NOT NULL DROP TRIGGER trg_AfterDelete_NhanVien_Cascade;
GO
CREATE TRIGGER trg_AfterDelete_NhanVien_Cascade ON NHANVIEN
AFTER DELETE
AS
BEGIN
    -- Xóa tham gia liên quan
    DELETE FROM THAMGIA WHERE MaNV IN (SELECT MaNV FROM deleted);
    -- Xóa quản lý liên quan
    DELETE FROM QUANLY WHERE MaNV IN (SELECT MaNV FROM deleted);
    -- Ghi log
    INSERT INTO AuditLog(EventType, Details)
    SELECT N'Delete_NHANVIEN', CONCAT(N'MaNV=', d.MaNV, N'; HoTen=', d.HoTen) FROM deleted d;
END
GO
DELETE FROM NHANVIEN WHERE MaNV = 905;
SELECT TOP 5 * FROM AuditLog ORDER BY LogID DESC;
GO

-- Trigger 4: Trước khi insert CotMoc -> kiểm tra ngày (nếu CotMoc.NgayMucTieu < DuAn.NgayBD => rollback)
IF OBJECT_ID('trg_Validate_CotMoc_Date','TR') IS NOT NULL DROP TRIGGER trg_Validate_CotMoc_Date;
GO
CREATE TRIGGER trg_Validate_CotMoc_Date ON CotMoc
INSTEAD OF INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM inserted i JOIN DUAN d ON i.MaDuAn = d.MaDA WHERE i.NgayMucTieu < d.NgayBD
    )
    BEGIN
        RAISERROR(N'NgayMucTieu khong duoc truoc NgayBD cua DuAn',16,1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
    INSERT INTO CotMoc(MaDuAn, TenCotMoc, NgayMucTieu, NgayDatDuoc, GhiChu)
    SELECT MaDuAn, TenCotMoc, NgayMucTieu, NgayDatDuoc, GhiChu FROM inserted;
END
GO
INSERT INTO CotMoc VALUES (201, N'Cột mốc lỗi', '2020-01-01', NULL, N'Test');
GO

-- Trigger 5: Sau khi insert PHANCONG -> ghi log
IF OBJECT_ID('trg_AfterInsert_PhanCong','TR') IS NOT NULL DROP TRIGGER trg_AfterInsert_PhanCong;
GO
CREATE TRIGGER trg_AfterInsert_PhanCong ON PHANCONG
AFTER INSERT
AS
BEGIN
    INSERT INTO AuditLog(EventType, Details)
    SELECT N'Insert_PHANCONG', CONCAT(N'MaPB=', i.MaPB, N'; MaHD=', i.MaHD, N'; ThoiGian=', CONVERT(NVARCHAR(20), i.ThoiGian, 23)) FROM inserted i;
END
GO
INSERT INTO PHANCONG VALUES (1, 301, '2025-05-05');
SELECT TOP 5 * FROM AuditLog ORDER BY LogID DESC;
GO

-- Trigger 6: Trước khi insert PHANCONG -> kiểm tra nếu MaPB không tồn tại -> rollback
IF OBJECT_ID('trg_Validate_PhanCong_PB','TR') IS NOT NULL DROP TRIGGER trg_Validate_PhanCong_PB;
GO
CREATE TRIGGER trg_Validate_PhanCong_PB ON PHANCONG
INSTEAD OF INSERT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted i WHERE NOT EXISTS (SELECT 1 FROM PHONGBAN pb WHERE pb.MaPB = i.MaPB))
    BEGIN
        RAISERROR(N'MaPB phan cong khong ton tai',16,1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
    INSERT INTO PHANCONG(MaPB, MaHD, ThoiGian) SELECT MaPB, MaHD, ThoiGian FROM inserted;
END
GO
INSERT INTO PHANCONG VALUES (9999, 301, '2025-01-01');
GO

-- Trigger 7: Sau khi update DUAN (TenDA) -> ghi log
IF OBJECT_ID('trg_AfterUpdate_DuAn','TR') IS NOT NULL DROP TRIGGER trg_AfterUpdate_DuAn;
GO
CREATE TRIGGER trg_AfterUpdate_DuAn ON DUAN
AFTER UPDATE
AS
BEGIN
    IF UPDATE(TenDA)
    BEGIN
        INSERT INTO AuditLog(EventType, Details)
        SELECT N'Update_DUAN', CONCAT(N'MaDA=', i.MaDA, N'; TenDA=', i.TenDA) FROM inserted i;
    END
END
GO
UPDATE DUAN SET TenDA = N'Dự án Trigger Test' WHERE MaDA = 201;
SELECT TOP 5 * FROM AuditLog ORDER BY LogID DESC;
GO

-- Trigger 8: Sau khi delete DUAN -> xóa THAMGIA liên quan và log
IF OBJECT_ID('trg_AfterDelete_DuAn','TR') IS NOT NULL DROP TRIGGER trg_AfterDelete_DuAn;
GO
CREATE TRIGGER trg_AfterDelete_DuAn ON DUAN
AFTER DELETE
AS
BEGIN
    DELETE FROM THAMGIA WHERE MaDA IN (SELECT MaDA FROM deleted);
    INSERT INTO AuditLog(EventType, Details)
    SELECT N'Delete_DUAN', CONCAT(N'MaDA=', d.MaDA, N'; TenDA=', d.TenDA) FROM deleted d;
END
GO
INSERT INTO THAMGIA VALUES ('903','201');
DELETE FROM DUAN WHERE MaDA = 201;
SELECT TOP 5 * FROM AuditLog ORDER BY LogID DESC;
GO

-- Trigger 9: Trước khi insert NHANVIEN -> nếu MaPB không tồn tại -> set MaPB=NULL (thay vì error)
IF OBJECT_ID('trg_BeforeInsert_NhanVien_SetPB','TR') IS NOT NULL DROP TRIGGER trg_BeforeInsert_NhanVien_SetPB;
GO
CREATE TRIGGER trg_BeforeInsert_NhanVien_SetPB ON NHANVIEN
INSTEAD OF INSERT
AS
BEGIN
    INSERT INTO NHANVIEN(MaNV, HoTen, NgaySinh, GioiTinh, DiaChi, MaPB)
    SELECT MaNV, HoTen, NgaySinh, GioiTinh, DiaChi,
           CASE WHEN EXISTS (SELECT 1 FROM PHONGBAN pb WHERE pb.MaPB = i.MaPB) THEN i.MaPB ELSE NULL END
    FROM inserted i;
END
GO
INSERT INTO NHANVIEN (MaNV, HoTen, NgaySinh, GioiTinh, DiaChi, MaPB, Luong, Email, EmailEncrypted)
VALUES 
(700, N'Sai PB', '2000-01-01', N'Nữ', N'HCM','' , 8000000, NULL, NULL);
SELECT MaNV, HoTen, MaPB FROM NHANVIEN WHERE MaNV = 700;
GO

-- Trigger 10: Sau khi update PHANCONG -> nếu ThoiGian thay đổi -> ghi log
IF OBJECT_ID('trg_AfterUpdate_PhanCong','TR') IS NOT NULL DROP TRIGGER trg_AfterUpdate_PhanCong;
GO
CREATE TRIGGER trg_AfterUpdate_PhanCong ON PHANCONG
AFTER UPDATE
AS
BEGIN
    IF UPDATE(ThoiGian)
    BEGIN
        INSERT INTO AuditLog(EventType, Details)
        SELECT N'Update_PHANCONG', CONCAT(N'MaPB=', i.MaPB, N'; MaHD=', i.MaHD, N'; NewTime=', CONVERT(NVARCHAR(20), i.ThoiGian, 23)) FROM inserted i;
    END
END
GO
UPDATE PHANCONG SET ThoiGian = '2025-01-03' WHERE MaPB = 2 AND MaHD = 307;
SELECT TOP 5 * FROM AuditLog ORDER BY LogID DESC;
GO

--4) Phân quyền & Mã hóa cột (mẫu Symmetric Key) 
-- Mã hóa Email của NHANVIEN vào cột EmailEncrypted

-- Tạo Master Key nếu cần
BEGIN TRY
    CREATE MASTER KEY ENCRYPTION BY PASSWORD = 'StrongMasterKey!2025';
END TRY
BEGIN CATCH
    PRINT 'Master key co the da ton tai; bo qua.';
END CATCH
GO

-- Tạo Certificate & Symmetric Key nếu chưa có
IF NOT EXISTS (SELECT 1 FROM sys.certificates WHERE name = 'Cert_BTL')
BEGIN
    CREATE CERTIFICATE Cert_BTL WITH SUBJECT = 'Certificate cho ma hoa Email NHANVIEN';
END
GO
IF NOT EXISTS (SELECT 1 FROM sys.symmetric_keys WHERE name = 'Key_BTL')
BEGIN
    CREATE SYMMETRIC KEY Key_BTL WITH ALGORITHM = AES_256 ENCRYPTION BY CERTIFICATE Cert_BTL;
END
GO

-- Thêm cột EmailEncrypted nếu chưa có
IF COL_LENGTH('NHANVIEN','EmailEncrypted') IS NULL
BEGIN
    ALTER TABLE NHANVIEN ADD EmailEncrypted VARBINARY(MAX) NULL;
END
GO

-- Mã hóa Email hiện có (nếu Email không null)
OPEN SYMMETRIC KEY Key_BTL DECRYPTION BY CERTIFICATE Cert_BTL;
UPDATE NHANVIEN SET EmailEncrypted = ENCRYPTBYKEY(KEY_GUID('Key_BTL'), CONVERT(NVARCHAR(4000), Email)) WHERE Email IS NOT NULL;
CLOSE SYMMETRIC KEY Key_BTL;
GO

-- Ví dụ giải mã (chạy khi cần, phải mở key)
OPEN SYMMETRIC KEY Key_BTL DECRYPTION BY CERTIFICATE Cert_BTL;
SELECT MaNV, CONVERT(NVARCHAR(4000), DECRYPTBYKEY(EmailEncrypted)) AS EmailDecrypted FROM NHANVIEN WHERE EmailEncrypted IS NOT NULL;
CLOSE SYMMETRIC KEY Key_BTL;
GO

--5) Backup & Restore (lệnh mẫu) + SQL Agent Job

-- Backup Full (chỉnh đường dẫn theo môi trường)
BACKUP DATABASE QL_DuAn TO DISK = N'C:\SQLBackups\QL_DuAn_FULL.bak' WITH FORMAT, INIT, NAME = 'Full Backup QL_DuAn';
GO
-- Backup Differential
BACKUP DATABASE QL_DuAn TO DISK = 'C:\SQLBackups\QL_DuAn_Diff.bak' WITH DIFFERENTIAL;
GO
-- Backup Log
BACKUP LOG QL_DuAn TO DISK = 'C:\SQLBackups\QL_DuAn_Log.trn';
--Restore Full
RESTORE DATABASE QL_DuAn FROM DISK = 'C:\SQLBackups\QL_DuAn_FULL.bak' WITH REPLACE;
-- Restore Full + Differitial
RESTORE DATABASE QL_DuAn FROM DISK = 'C:\SQLBackups\QL_DuAn_FULL.bak' WITH NORECOVERY;
RESTORE DATABASE QL_DuAn FROM DISK = 'C:\SQLBackups\QL_DuAn_Diff.bak' WITH RECOVERY;
-- Restore theo thời điểm
RESTORE DATABASE QL_DuAn FROM DISK = 'C:\SQLBackups\QL_DuAn_FULL.bak' WITH NORECOVERY;
RESTORE LOG QL_DuAn FROM DISK = 'C:\SQLBackups\QL_DuAn_Log.trn' WITH STOPAT = '2025-11-15T10:15:00', RECOVERY;

-- Tạo job backup hàng ngày lúc 02:00 AM (SQL Agent phải bật)
USE msdb;
GO
IF EXISTS (SELECT 1 FROM msdb.dbo.sysjobs WHERE name = N'Job_Backup_QL_DuAn') 
    EXEC msdb.dbo.sp_delete_job @job_name = N'Job_Backup_QL_DuAn';
GO

EXEC msdb.dbo.sp_add_job
    @job_name = N'Job_Backup_QL_DuAn',
    @enabled = 1,
    @description = N'Backup daily full at 02:00 AM for QL_DuAn';
GO

EXEC msdb.dbo.sp_add_jobstep
    @job_name = N'Job_Backup_QL_DuAn',
    @step_name = N'BackupStep',
    @subsystem = N'TSQL',
    @command = N'BACKUP DATABASE QL_DuAn TO DISK = N''C:\SQLBackups\QL_DuAn_FULL.bak'' WITH INIT, NAME = ''Daily Full Backup QL_DuAn'';',
    @on_success_action = 1;
GO

EXEC msdb.dbo.sp_add_schedule
    @schedule_name = N'Schedule_Daily_2AM_QL_DuAn',
    @freq_type = 4, --daily
    @freq_interval = 1, --mỗi ngày
    @active_start_time = 020000;
GO

EXEC msdb.dbo.sp_attach_schedule
    @job_name = N'Job_Backup_QL_DuAn',
    @schedule_name = N'Schedule_Daily_2AM_QL_DuAn';
GO

EXEC msdb.dbo.sp_add_jobserver @job_name = N'Job_Backup_QL_DuAn';
GO

--Tạo user
USE master;
CREATE LOGIN userTest WITH PASSWORD = '123';
GO
USE QL_DuAn;
CREATE USER userTest FOR LOGIN userTest;
GO
--Gán quyền cho user
GRANT SELECT, UPDATE ON dbo.NHANVIEN TO userTest;
DENY DELETE ON dbo.NHANVIEN TO userTest;

GRANT SELECT ON dbo.PHONGBAN TO userTest;
GO
--Test quyền
INSERT INTO NHANVIEN (MaNV, HoTen, NgaySinh, GioiTinh, DiaChi, MaPB, Luong)
VALUES (999, N'Nhân viên test quyền', '1999-09-09', N'Nam', N'Hà Nội', 1, 9000000);--được phép
SELECT TOP 5 * FROM NHANVIEN;         --được phép
UPDATE NHANVIEN SET Luong = Luong + 100000 WHERE MaNV = 999;  --được phép
DELETE FROM NHANVIEN WHERE MaNV = 999; --bị cấm

EXEC sp_helprotect @username = 'userTest';