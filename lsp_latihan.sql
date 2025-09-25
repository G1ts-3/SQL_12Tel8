create database peminjaman_kendaraan;
use peminjaman_kendaraan;

create table admin(
id_admin int auto_increment primary key,
username varchar(50) not null unique,
password varchar(50) not null
);

create table anggota(
id_anggota int auto_increment primary key,
username varchar(50) unique not null,
password varchar(50) not null,
nama_lengkap varchar(30),
email varchar(30) not null unique,
tanggal_daftar timestamp default current_timestamp
);

create table kendaraan(
id_kendaraan int auto_increment primary key,
nama_kendaraan varchar(20) not null,
tipe_kendaraan varchar(25) not null,
status_tersedia boolean default true,
tanggal_ditambahkan timestamp default current_timestamp
);

CREATE TABLE transaksi (
id_transaksi INT AUTO_INCREMENT PRIMARY KEY,
id_anggota INT NOT NULL,
id_kendaraan INT NOT NULL,
jenis_transaksi enum('peminjaman', 'pengembalian') not null,
tanggal_transaksi timestamp default current_timestamp,
FOREIGN KEY (id_anggota) REFERENCES anggota(id_anggota) ,
FOREIGN KEY (id_kendaraan) REFERENCES kendaraan(id_kendaraan) 
);


insert into admin (username,password) values ("admin","admin123");

insert into anggota (username, password, nama_lengkap,email)
values 
('anggota1','pass123','mawar','mawar@example.com'),
('anggota2','pass456','melati','melati@example.com'),
('anggota3','pass789','anggrek','anggrek@example.com');

insert into anggota (username, password, nama_lengkap,email)
values 
('anggota4','pw123','rembo','rembo@example.com'),
('anggota5','pw456','jarjit','jarjit@example.com');

insert into kendaraan (nama_kendaraan, tipe_kendaraan, status_tersedia)
values 
('yamaha aerox','motor',true),
('lamborghini','mobil',true);

insert into transaksi (id_anggota, id_kendaraan, jenis_transaksi)
values 
(1,1,'peminjaman'),
(2,2,'peminjaman'),
(3,3,'peminjaman');

insert into transaksi (id_anggota, id_kendaraan, jenis_transaksi)
values 
(4,4,'pengembalian'),
(5,5,'pengembalian');

select a.id_anggota,b.id_transaksi,c.id_kendaraan,a.nama_lengkap,c.nama_kendaraan,c.tipe_kendaraan,
b.jenis_transaksi,b.tanggal_transaksi,c.status_tersedia,c.tanggal_ditambahkan, (select * from admin)
from anggota a
inner join transaksi b on a.id_anggota=b.id_anggota
inner join kendaraan c on b.id_kendaraan=c.id_kendaraan;

select a.*,b.*,c.*
from anggota a
inner join transaksi b on a.id_anggota=b.id_anggota
inner join kendaraan c on b.id_kendaraan=c.id_kendaraan;

#Hanya menampilkan transaksi yang memiliki data yang cocok dengan ditabel anggota dan kendaraan. 

SELECT b.id_anggota,
a.id_transaksi, b.nama_lengkap, c.nama_kendaraan,a.jenis_transaksi, a.tanggal_transaksi
from transaksi as a
inner join anggota b on a.id_anggota= b.id_anggota
inner join kendaraan c on a.id_kendaraan=c.id_kendaraan;

#Left Join

SELECT 
a.id_anggota,
a.nama_lengkap,
b.id_transaksi,
b.jenis_transaksi,
kendaraan.nama_kendaraan
from anggota a
left join transaksi b on a.id_anggota=b.id_anggota
left join kendaraan on b.id_kendaraan=kendaraan.id_kendaraan;

#Right Join

SELECT 
a.id_kendaraan,
a.nama_kendaraan,
b.id_transaksi,
c.nama_lengkap,
b.jenis_transaksi
from transaksi b
right join kendaraan a on b.id_kendaraan=a.id_kendaraan
right join anggota c on b.id_anggota=c.id_anggota;

