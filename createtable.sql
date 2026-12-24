USE financial_analysis;

create table anyalist5(
id int primary key,
company varchar(10),
year int,
revenue decimal(10,2),
net_profit decimal(10,2),
total_dept decimal(10,2)
);

insert into anyalist5 values
(1,'TCS',2023,1000,200,100),
(2,'TCS', 2024,1150,240,120),
(3,'TCS',2025,1300,280,110),
(4,'Infosys',2023,800,150,80),
(5,'Infosys',2024,950,180,90),
(6,'Infosys',2025,1100,150,85),
(7,'Wipro',2023,700,100,150),
(8,'Wipro',2024,750,105,170),
(9,'Wipro',2025,850,130,160),
(10,'HCL',2023,600,120,100),
(11,'HCL',2024,720,145,95),
(12,'HCL',2025,900,190,90);

select * from anyalist5 ;

SHOW TABLES;