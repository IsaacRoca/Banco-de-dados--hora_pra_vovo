create database horta_vovo_isaac;
use horta_vovo_isaac;

create table if not exists Plantas ( 
id_plantas bigint primary key not null unique,
nome varchar(99) not null,
tipo_da_planta varchar (299) not null  
); 

insert into Plantas values 
(01, 'pariporoba','Piper umbellatum'),
(02, 'orquídea','Phalaenopsis'),
(03, 'samambaia','Cyatheales'),
(04, 'tomate','Better Boy'),
(05, 'brócolis','Brassica oleracea'),
(06, 'cebola','Allium cepa'),
(07, 'alho','Alium sativum'),
(08, 'cenoura','Daucus carota L'),
(09, 'beterraba','Beta vulgaris'),
(10, 'pimentao','Capsicum annuum L.');

create table if not exists Plantas_colhidas ( 
id bigint primary key not null unique,
nome_planta_colhida varchar(99) not null,
data_planta_colhida date not null,
quantidade_plantas_colhidas int not null,
id_plantas bigint not null,
foreign key (id_plantas) references Plantas (id_plantas)
);

insert into Plantas_colhidas values 
(01, 'cenoura','2025-02-18', 03, 08),
(02, 'tomate','2025-01-28', 05, 04),
(03, 'cebola','2025-05-12', 02, 06),
(04,'pimentao','2025-04-29', 16, 10),
(05,'beterraba','2025-08-22', 11, 09); 

SELECT
  P.nome,
  P.tipo_da_planta,
  PC.data_planta_colhida,
  PC.quantidade_plantas_colhidas
FROM Plantas_colhidas AS PC
INNER JOIN Plantas AS P
ON PC.id_plantas = P.id_plantas;





