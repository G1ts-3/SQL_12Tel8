create database quis;
use quis;

create table guru(
id_guru varchar(6) primary key not null,
nama_guru varchar(25) not null,
jk char not null,
no_hp int not null,
gaji int not null, 
tunjanganJabatan int not null,
idKapodi varchar(6) not null,
idProdi varchar(4) not null
);

insert into guru (id_guru, nama_guru, jk, no_hp, gaji, tunjanganJabatan, idKapodi,idProdi) 
values
('G101','Renaldi','L',0812344,1800000,300000,'K301','P001'),
('G102','Abdul','L',0812345,2000000,300000,'K302','P002'),
('G103','Viona','P',0812457,2300000,450000,'K301','P001'),
('G104','Wita','P',0890021,2000000,300000,'K302','P003'),
('G105','Atika','P',0870012,2300000,450000,'K301','P001'),
('G106','Zehan','L',0883741,2100000,0,'K302','P003'),
('G107','Sari','P',0858392,1900000,0,'K302','P002');

select  * from guru;

select id_guru, nama_guru, gaji, tunjanganJabatan,(gaji + tunjanganJabatan) AS totalGaji
from guru;

insert into guru
values
('G108','Kartika','P',0822781,1550000,300000,'K303','P002');

SELECT *
FROM guru
WHERE gaji BETWEEN 1800000 AND 2000000;

SELECT *
FROM guru
order by nama_guru desc;