create database akademik;
use akademik;

create table siswa(
idsiswa int(6) primary key not null,
nama varchar(30),
alamat varchar(25),
email varchar(30)
);

insert into siswa values('123','annggi','Jakarta','anggi12@gmail.com');
insert into siswa values('211','bunga','bandung','bunga1@gmail.com');
insert into siswa values('111','andika','Malang','andika2@gmail.com');
insert into siswa values('143','randi','Jakarta','randi21@gmail.com');

TRUNCATE TABLE siswa;
drop table siswa;

alter table siswa add usia int(10);
alter table siswa change column usia umur varchar(12);

update siswa set umur = '17' where idsiswa = '111';

select * from siswa;
delete from siswa where idsiswa ='123';

update siswa set alamat = 'semarang' where idsiswa = '211';

create table matapelajaran(
idmapel int(10) primary key not null,
nm_pel varchar(30),
nm_guru varchar(30),
ulangan int(10),
UTS int(10),
UAS int(10)
);

select * from matapelajaran;

select * from siswa where alamat = 'Jakarta';

insert into matapelajaran values
('1','Inggris','Nana','100','100','100'),
('2','BasDat','Sintya','100','100','100'),
('3','PBO','Kukuh','100','100','100');


