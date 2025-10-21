create database QuanlyBanHang;
use QuanlyBanHang;

create table Customer(
cID int not null auto_increment primary key,
cName varchar(30),
cAge int
);

create table orders (
oID int not null auto_increment primary key,
cID int not null,
oDate date not null,
oTotalPrice decimal(15,2) check (oTotalPrice >= 0),
foreign key (cID) references Customer(cID)
);

create table Product(
pID int primary key,
pName varchar(50) not null,
pPrice decimal (15,2) check (pPrice >= 0)
);

create table OrderDetail(
oID int not null,
pID int not null,
odQTY int check (odQTY > 0),
primary key (oID, pID),
foreign key (oID) references orders(oID),
foreign key (pID) references Product(pID)
);














