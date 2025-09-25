create database pethouse;
use pethouse;

create table event(
nama varchar(20) not null,
tanggal date not null,
jenis varchar(15) not null,
keterangan varchar(100) not null
);
ALTER TABLE event ADD COLUMN id INT PRIMARY KEY NOT NULL FIRST;

ALTER TABLE event
MODIFY COLUMN id VARCHAR(15);

desc event;

INSERT INTO event (id,nama, tanggal, jenis,keterangan)
VALUES 
    (1, 'candy', '1998-07-01','beranak','3 bayi kucing, 2L, 1P'),
    (2, 'rilley', '1999-04-02','beranak','5 bayi kucing, 2L, 3P'),
    (3, 'milky', '1998-12-07','berobat','gangguan pencernaan'),
    (4, 'tedy', '1997-05-01','berobat','sayap patah');
    
select *  from event;