--bài 5--
create database orders;
use orders;
create table don_hang (
	id_don_hang INT PRIMARY KEY,
	id_khach_hang INT,
	danh_muc VARCHAR(100),
	tong_tien INT,
	ngay_dat DATE,
	trang_thai VARCHAR(50)
);
insert into don_hang (id_don_hang, id_khach_hang, danh_muc, tong_tien, ngay_dat,trang_thai ) 
values
(1, 101, 'Dien tu', 15000000, '2023-01-15', 'Hoan thanh'),
(2, 102, 'Thoi trang', 2500000, '2023-01-20', 'Hoan thanh'),
(3, 101, 'Dien tu', 8000000, '2023-02-10', 'Hoan thanh'),
(4, 103, 'Gia dung', 5000000, '2023-02-12', 'Da huy'),
(5, 102, 'Thoi trang', 3000000, '2023-03-05', 'Hoan thanh'),
(6, 101, 'Gia dung', 4500000, '2023-03-08', 'Hoan thanh'),
(7, 104, 'Dien tu', 22000000, '2023-04-18', 'Hoan thanh'),
(8, 103, 'Thoi trang', 1800000, '2023-04-22', 'Hoan thanh'),
(9, 102, 'Dien tu', 12000000, '2022-12-10', 'Hoan thanh');

select a.id_khach_hang,sum(a.tong_tien) as tong_chi_tieu
from don_hang a
group by id_khach_hang
order by tong_chi_tieu desc;

select danh_muc,count(id_don_hang) as so_luong_don
from don_hang
group by danh_muc;

select id_khach_hang
from don_hang
group by id_khach_hang
having count(id_don_hang) > 1;

select danh_muc,sum(tong_tien) as tong_doanh_thu
from don_hang
where trang_thai = 'Hoan thanh'  
group by danh_muc                   
having sum(tong_tien) > 10000000;


-- bài 6--
create table nhatkynguoidung(
id_nhat_ky INT PRIMARY KEY,
id_nguoi_dung INT,
id_bai_viet INT,
chuyen_muc VARCHAR(100),
thoi_gian_doc_giay INT,
ngay_ghi_nhat_ky DATE
);
insert into nhatkynguoidung (id_nhat_ky,id_nguoi_dung,id_bai_viet,chuyen_muc,thoi_gian_doc_giay,ngay_ghi_nhat_ky)
values(1, 1, 101, 'Lap trinh', 300, '2023-10-01'),
(2, 2, 102, 'Thiet ke', 180, '2023-10-01'),
(3, 1, 103, 'Lap trinh', 450, '2023-10-02'),
(4, 3, 104, 'Bao mat', 600, '2023-10-03'),
(5, 2, 101, 'Lap trinh', 240, '2023-10-03'),
(6, 1, 104, 'Bao mat', 500, '2023-10-04'),
(7, 4, 102, 'Thiet ke', 120, '2023-10-04'),
(8, 3, 101, 'Lap trinh', 320, '2023-10-05'),
(9, 2, 105, 'Thiet ke', 200, '2023-10-05');

select id_nguoi_dung, sum(thoi_gian_doc_giay) as tong_thoi_gian_doc
from nhatkynguoidung 
group by id_nguoi_dung
order by tong_thoi_gian_doc desc;

select chuyen_muc,
count(*)  so_luot_doc
from nhatkynguoidung
group by chuyen_muc;

select id_bai_viet
from nhatkynguoidung
group by id_bai_viet
having count(distinct id_nguoi_dung) > 1;

select id_nguoi_dung,
avg(thoi_gian_doc_giay) as thoi_gian_trug_binh
from nhatkynguoidung
group by id_nguoi_dung
having avg(thoi_gian_doc_giay) > 350;


---bài 7--
create table giao_dich(
id_giao_dich INT PRIMARY KEY,
id_khach_hang int,
id_san_pham INT,
ten_san_pham VARCHAR(255),
danh_muc VARCHAR(100),
so_luong INT,
don_gia INT,
ngay_giao_dich DATE,
khu_vuc VARCHAR(100) -- Ví dụ: 'Ha Noi', 'Da Nang', 'TP.HCM'
);

insert into giao_dich (id_giao_dich,id_khach_hang,id_san_pham,ten_san_pham,danh_muc,so_luong,don_gia,ngay_giao_dich,khu_vuc)
values(1, 101, 1, 'Laptop A', 'Dien tu', 1, 20000000, '2023-01-15', 'Ha Noi'),
(2, 102, 2, 'Dien thoai B', 'Dien tu', 2, 15000000, '2023-02-20', 'TP.HCM'),
(3, 101, 3, 'Ao so mi C', 'Thoi trang', 5, 500000, '2023-03-10', 'Ha Noi'),
(4, 103, 1, 'Laptop A', 'Dien tu', 1, 20000000, '2023-03-12', 'Da Nang'),
(5, 102, 4, 'Quan jean D', 'Thoi trang', 3, 700000, '2023-04-05', 'TP.HCM'),
(6, 101, 2, 'Dien thoai B', 'Dien tu', 1, 15000000, '2023-05-08', 'Ha Noi'),
(7, 104, 5, 'Noi com dien E', 'Gia dung', 2, 2000000, '2023-05-18', 'TP.HCM'),
(8, 103, 3, 'Ao so mi C', 'Thoi trang', 10, 500000, '2023-06-22', 'Da Nang'),
(9, 102, 1, 'Laptop A', 'Dien tu', 1, 21000000, '2023-07-10', 'TP.HCM'),
(10, 105, 6, 'May xay sinh to F', 'Gia dung', 1, 1500000, '2022-12-01', 'Ha Noi'),
(11, 101, 4, 'Quan jean D', 'Thoi trang', 2, 700000, '2023-08-15', 'Ha Noi');

select h.id_khach_hang, sum(h.so_luong*h.don_gia) as tong_chi_tieu_2023
    from giao_dich h
    where h.ngay_giao_dich like '%2023%'
    group by h.id_khach_hang
    having sum(h.so_luong*h.don_gia)> 30000000;

    select h.khu_vuc, sum(so_luong) as tong_so_luong, sum(so_luong*h.don_gia) as tong_doanh_thu
    from giao_dich h
    where h.ten_san_pham like 'Laptop A'
    group by h.khu_vuc
    having SUM(h.so_luong) >= 1;

    select h.danh_muc, avg(h.so_luong * h.don_gia) as gia_tri_trung_binh
    from giao_dich h 
    where h.khu_vuc like '%TP.HCM%'
    group by h.danh_muc
    having avg(h.so_luong * h.don_gia)>5000000;

    select h.id_khach_hang
    from giao_dich h
    where h.ngay_giao_dich like '%2023%'
    group by h.id_khach_hang
    having COUNT(DISTINCT h.danh_muc)>=2;
    
    --bài 8--
create table ghi_danh(
id_ghi_danh INT PRIMARY KEY,
id_hoc_vien INT,
id_khoa_hoc INT,
ten_khoa_hoc VARCHAR(255),
ten_giang_vien VARCHAR(255),
gia_tien INT,
ngay_ghi_danh DATE,
trang_thai_hoan_thanh VARCHAR(50) -- 'Da hoan thanh', 'Chua hoan thanh'
);
insert into ghi_danh (id_ghi_danh,id_hoc_vien,id_khoa_hoc,ten_khoa_hoc,ten_giang_vien,gia_tien,ngay_ghi_danh,trang_thai_hoan_thanh)
values(1, 101, 1, 'SQL cho nguoi moi bat dau', 'Nguyen Van A', 500000, '2023-01-20', 'Da hoan thanh'),
(2, 102, 1, 'SQL cho nguoi moi bat dau', 'Nguyen Van A', 500000, '2023-02-15', 'Chua hoan thanh'),
(3, 103, 2, 'Python co ban', 'Tran Thi B', 700000, '2023-02-25', 'Da hoan thanh'),
(4, 101, 2, 'Python co ban', 'Tran Thi B', 700000, '2023-03-05', 'Da hoan thanh'),
(5, 104, 3, 'Thiet ke Web chuyen nghiep', 'Le Van C', 1200000, '2023-03-10', 'Chua hoan thanh'),
(6, 102, 3, 'Thiet ke Web chuyen nghiep', 'Le Van C', 1200000, '2023-04-12', 'Chua hoan thanh'),
(7, 105, 1, 'SQL cho nguoi moi bat dau', 'Nguyen Van A', 600000, '2023-05-15', 'Da hoan thanh'),
(8, 103, 3, 'Thiet ke Web chuyen nghiep', 'Le Van C', 1200000, '2023-05-20', 'Da hoan thanh'),
(9, 101, 4, 'Machine Learning ung dung', 'Nguyen Van A', 1500000, '2023-06-01', 'Chua hoan thanh'),
(10, 106, 2, 'Python co ban', 'Tran Thi B', 700000, '2022-11-30', 'Da hoan thanh'),
(11, 102, 2, 'Python co ban', 'Tran Thi B', 700000, '2023-07-01', 'Chua hoan thanh');

SELECT ten_giang_vien, SUM(gia_tien) AS tong_doanh_thu_q1
FROM ghi_danh
WHERE ngay_ghi_danh BETWEEN '2023-01-01' AND '2023-03-31'
GROUP BY ten_giang_vien
HAVING SUM(gia_tien) > 1000000
ORDER BY tong_doanh_thu_q1 DESC;

SELECT ten_khoa_hoc, COUNT(*) AS so_luong_ghi_danh, (SUM(CASE WHEN trang_thai_hoan_thanh = 'Da hoan thanh' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS ty_le_hoan_thanh
FROM ghi_danh
GROUP BY ten_khoa_hoc
HAVING COUNT(*) >= 2 AND (SUM(CASE WHEN trang_thai_hoan_thanh = 'Da hoan thanh' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) < 50
ORDER BY ty_le_hoan_thanh ASC;

SELECT id_hoc_vien, COUNT(DISTINCT id_khoa_hoc) AS so_khoa_hoc_da_dang_ky, SUM(gia_tien) AS tong_chi_tieu
FROM ghi_danh
GROUP BY id_hoc_vien
HAVING COUNT(DISTINCT id_khoa_hoc) >= 2 AND SUM(gia_tien) > 1000000
ORDER BY tong_chi_tieu DESC;

SELECT EXTRACT(MONTH FROM ngay_ghi_danh) AS thang_ghi_danh,SUM(gia_tien) AS tong_doanh_thu
FROM ghi_danh
WHERE EXTRACT(YEAR FROM ngay_ghi_danh) = 2023
GROUP BY thang_ghi_danh
HAVING SUM(gia_tien) > 1000000
ORDER BY thang_ghi_danh ASC;