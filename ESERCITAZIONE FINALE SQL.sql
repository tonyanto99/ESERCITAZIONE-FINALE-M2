CREATE DATABASE EPICODE_SHOP;
USE EPICODE_SHOP;


CREATE TABLE Category (
ID_CATEGORY INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
CATEGORY_NAME VARCHAR (50) NOT NULL
);

CREATE TABLE REGION (
ID_REGION INT AUTO_INCREMENT PRIMARY KEY,
REGION_NAME VARCHAR (50) NOT NULL
);

CREATE TABLE STATE (
ID_STATE INT AUTO_INCREMENT PRIMARY KEY,
STATE_NAME VARCHAR (50) NOT NULL,
ID_REGION INT,
FOREIGN KEY (ID_REGION) REFERENCES REGION(ID_REGION)
);

 CREATE TABLE PRODUCT (
ID_PRODUCT INT AUTO_INCREMENT PRIMARY KEY,
PRODUCT_NAME VARCHAR (50) NOT NULL,
ID_CATEGORY INT,
FOREIGN KEY (ID_CATEGORY) REFERENCES CATEGORY(ID_CATEGORY)
);


CREATE TABLE SALES (
ID_SALES INT AUTO_INCREMENT PRIMARY KEY,
ID_PRODUCT INT,
ID_STATE INT,
QUANTITY INT,
UNITPRICE DECIMAL (10,2),
SALESAMOUNT DECIMAL (10,2) GENERATED ALWAYS AS (QUANTITY*UNITPRICE) STORED,
FOREIGN KEY (ID_PRODUCT) REFERENCES PRODUCT(ID_PRODUCT),
FOREIGN KEY (ID_STATE) REFERENCES STATE(ID_STATE)

);
 INSERT INTO Category (Category_Name) VALUES
('Giochi della Prima Infanzia'),
('Peluche e Bambole di Pezza'),
('Mattoncini e Costruzioni'),
('Giochi da Tavolo per Famiglie'),
('Giochi di Carte'),
('Giochi di Società per Adulti'),
('Puzzle da 500 a 1000 Pezzi'),
('Puzzle per Bambini'),
('Puzzle 3D e Rompicapo'),
('Bambole alla Moda e Accessori'),
('Case delle Bambole e Arredi'),
('Action Figure Supereroi'),
('Action Figure Anime e Manga'),
('Modellini di Auto e Moto'),
('Modellini di Treni e Ferrovie'),
('Modellini di Aerei e Navi'),
('Soldatini e miniature'),
('Giochi Radiocomandati'),
('Droni Giocattolo'),
('Piste Elettriche e Trenini'),
('Giochi Scientifici e STEM'),
('Microscopi e Telescopi per Bambini'),
('Giochi di Chimica e Cristalli');


INSERT INTO REGION (REGION_NAME) VALUES
('Europa'),
('Medio Oriente'),
('Nord America'),
('Sud America'),
('Asia');

INSERT INTO STATE (STATE_NAME, ID_REGION) VALUES
('Italia', 1),
('Francia', 1),
('Germania', 1),
('Spagna', 1),
('Regno Unito', 1),
('Portogallo', 1),
('Paesi Bassi', 1),
('Belgio', 1),
('Svizzera', 1),
('Austria', 1),
('Grecia', 1),
('Svezia', 1),
('Turchia', 2),
('Arabia Saudita', 2),
('Emirati Arabi Uniti', 2),
('Israele', 2),
('Egitto', 2),
('Marocco', 2),
('Sudafrica', 2),
('Tunisia', 2),
('Giordania', 2),
('Qatar', 2),
('Stati Uniti', 3),
('Canada', 3),
('Groenlandia', 3),
('Brasile', 4),
('Argentina', 4),
('Cile', 4),
('Colombia', 4),
('Perù', 4),
('Messico', 4), 
('Cuba', 4),
('Ecuador', 4),
('Uruguay', 4),
('Venezuela', 4),
('Giappone', 5),
('Cina', 5),
('India', 5),
('Corea del Sud', 5),
('Australia', 5),
('Nuova Zelanda', 5),
('Singapore', 5),
('Thailandia', 5),
('Vietnam', 5),
('Filippine', 5),
('Indonesia', 5),
('Malesia', 5),
('Taiwan', 5),
('Pakistan', 5),
('Islanda', 1); 

INSERT INTO PRODUCT (PRODUCT_NAME, ID_Category) VALUES
('Set Costruzioni Castello Medievale', 3),
('Bambola Fashion con Guardaroba', 10),
('Auto da Corsa Radiocomandata 4WD', 18),
('Gioco da Tavolo: L''Impero dei Quiz', 4),
('Peluche Orsetto Lavabile 30cm', 2),
('Puzzle 1000 Pezzi: Tramonto a Parigi', 7),
('Drone Quadricottero con Telecamera HD', 19),
('Kit Piccolo Chimico: Cristalli Giganti', 22),
('Robot Idraulico da Assemblare (STEM)', 23), 
('Treno in Legno con Binari Magnetici', 1),   
('Chitarra Classica Giocattolo in Legno', 2),  
('Action Figure Supereroe Alato', 12),
('Modellino in Scala Ferrari F40', 14),
('Scatola Base Carte Collezionabili', 5),
('Puzzle 3D Torre Eiffel in Metallo', 9),
('Casa delle Bambole a 3 Piani', 11),
('Action Figure Guerriero Anime X', 13),
('Set 10 Modellini Auto della Polizia', 14),
('Pista Elettrica Doppia della Polizia', 20),
('Microscopio Ottico per Bambini 1200x', 22),
('Valigetta Colori e Pastelli a Cera', 4),   
('Banco da Lavoro con Attrezzi in Plastica', 15), 
('Costume da Pirata con Accessori', 16),      
('Blaster a Dardi in Spugna con Mirino', 17), 
('Altalena Singola da Giardino', 1),         
('Monopattino a Tre Ruote Pieghevole', 3),    
('Bicicletta Senza Pedali in Magnesio', 6),   
('Auto Elettrica 12V con Telecomando', 18),   
('Secchiello e Paletta in Plastica', 2),      
('Macchina Spara Bolle di Sapone', 8),        
('Peluche Interattivo Cagnolino', 2),
('Walkie Talkie a Lungo Raggio', 13),       
('Set Scacchi e Dama in Legno', 4),           
('Manuale Base per Gioco di Ruolo', 6),       
('Set 7 Dadi Poliedrici per RPG', 5),         
('Miniatura Drago in Resina', 12),            
('Kit Paesaggistica: Erba e Alberi', 15),     
('Gioco di Carte Investigativo', 5),
('Calciobalilla da Tavolo in Legno', 4),
('Bersaglio con Freccette di Sicurezza', 4),
('Riproduzione Spada Cavaliere', 12),         
('Kit Magia con 50 Trucchi', 4),              
('Aquilone Acrobatico a Due Fili', 1),        
('Set 100 Adesivi Lucidi Dinosauri', 8),     
('Timbri in Legno Animali', 1),               
('Sabbia Cinetica Colorata 1kg', 3),          
('Puzzle 100 Pezzi Animali del Mondo', 8),
('Mazzo di Carte da Ramino', 5),
('Set di Costruzioni Spaziali 500 Pezzi', 3),
('Bambola Neonata con Suoni e Biberon', 10); 

INSERT INTO SALES (ID_PRODUCT, ID_STATE, QUANTITY, UNITPRICE) VALUES
(3, 1, 2, 49.99),   
(10, 3, 1, 24.50),  
(25, 5, 5, 12.00),  
(1, 1, 1, 89.90),
(12, 4, 3, 15.99), 
(45, 2, 10, 4.50), 
(7, 3, 1, 129.00),
(18, 5, 2, 19.99),
(2, 1, 1, 29.99),
(30, 4, 4, 8.25),
(14, 1, 1, 34.90),
(50, 3, 2, 27.00),
(22, 5, 1, 45.00),
(5, 2, 3, 18.50),
(19, 1, 1, 75.00),
(41, 4, 2, 14.99),
(8, 3, 1, 59.90),
(13, 5, 1, 120.00),
(27, 1, 2, 35.00),
(35, 2, 5, 6.50),
(4, 1, 1, 22.90),
(11, 3, 1, 19.99),
(23, 4, 3, 25.00),
(48, 5, 2, 9.99),
(9, 1, 1, 64.50),
(17, 2, 1, 18.00),
(33, 3, 4, 21.00),
(42, 5, 1, 39.90),
(15, 1, 2, 26.50),
(29, 4, 1, 14.00),
(6, 1, 1, 29.90),
(21, 3, 3, 12.50),
(38, 5, 2, 16.99),
(46, 2, 5, 11.00),
(16, 1, 1, 115.00),
(24, 4, 2, 22.50),
(31, 3, 1, 24.99),
(49, 5, 1, 49.90),
(20, 1, 2, 39.99),
(34, 2, 1, 15.00),
(3, 3, 3, 49.99),
(10, 5, 2, 24.50),
(25, 1, 10, 12.00),
(1, 4, 1, 89.90),
(12, 2, 4, 15.99),
(45, 1, 15, 4.50),
(7, 5, 1, 129.00),
(18, 3, 5, 19.99),
(2, 4, 2, 29.99),
(30, 1, 6, 8.25),
(14, 2, 1, 34.90),
(50, 5, 3, 27.00),
(22, 1, 1, 45.00),
(5, 4, 2, 18.50),
(19, 3, 1, 75.00),
(41, 5, 4, 14.99),
(8, 1, 2, 59.90),
(13, 2, 1, 120.00),
(27, 3, 1, 35.00),
(35, 5, 10, 6.50),
(4, 4, 2, 22.90),
(11, 1, 3, 19.99),
(23, 2, 1, 25.00),
(48, 3, 4, 9.99),
(9, 5, 2, 64.50),
(17, 1, 2, 18.00),
(33, 4, 1, 21.00),
(42, 2, 3, 39.90),
(15, 3, 2, 26.50),
(29, 5, 5, 14.00),
(6, 4, 2, 29.90),
(21, 1, 4, 12.50),
(38, 2, 1, 16.99),
(46, 3, 3, 11.00),
(16, 5, 1, 115.00),
(24, 1, 2, 22.50),
(31, 2, 2, 24.99),
(49, 4, 1, 49.90),
(20, 3, 1, 39.99),
(34, 5, 4, 15.00),
(36, 1, 2, 16.00),
(37, 2, 1, 15.00),
(39, 3, 3, 4.00),
(40, 4, 2, 4.00),
(43, 5, 1, 1.00),
(44, 1, 5, 8.00),
(47, 2, 2, 8.00),
(26, 3, 1, 6.00),
(28, 4, 3, 18.00),
(32, 5, 1, 13.00),
(43, 1, 4, 1.00),
(26, 2, 2, 6.00),
(12, 3, 1, 15.99),
(8, 4, 2, 59.90),
(1, 5, 1, 89.90),
(50, 1, 3, 27.00),
(19, 2, 1, 75.00),
(14, 3, 2, 34.90),
(7, 4, 1, 129.00),
(30, 5, 8, 8.25);

SELECT*FROM SALES;

#1)	Verificare che i campi definiti come PK siano univoci.
#In altre parole, scrivi una query per determinare l’univocità dei valori di ciascuna PK (una query per tabella implementata).
SELECT 
count(distinct ID_CATEGORY) as conteggio_chiave,
count(*) as conteggio_RIGHE
FROM category;

SELECT 
count(distinct ID_PRODUCT) as conteggio_chiave,
count(*) as conteggio_RIGHE
FROM product;

SELECT 
count(distinct ID_REGION) as conteggio_chiave,
count(*) as conteggio_RIGHE
FROM region;

SELECT 
count(distinct ID_REGION) as conteggio_chiave,
count(*) as conteggio_RIGHE
FROM region;


 SELECT 
count(distinct ID_SALES) as conteggio_chiave,
count(*) as conteggio_RIGHE
FROM sales;

ALTER TABLE  sales
ADD column ORDER_DATE DATE AFTER ID_STATE;
SELECT*FROM sales;

UPDATE sales 
SET ORDER_DATE = CASE ID_SALES 
    WHEN 1 THEN '2026-01-05' WHEN 2 THEN '2026-01-05' WHEN 3 THEN '2026-01-06' WHEN 4 THEN '2026-01-08' WHEN 5 THEN '2026-01-10'
    WHEN 6 THEN '2026-01-12' WHEN 7 THEN '2026-01-15' WHEN 8 THEN '2026-01-15' WHEN 9 THEN '2026-01-18' WHEN 10 THEN '2026-01-20'
    WHEN 11 THEN '2026-01-22' WHEN 12 THEN '2026-01-25' WHEN 13 THEN '2026-01-25' WHEN 14 THEN '2026-01-28' WHEN 15 THEN '2026-02-01'
    WHEN 16 THEN '2026-02-02' WHEN 17 THEN '2026-02-04' WHEN 18 THEN '2026-02-05' WHEN 19 THEN '2026-02-08' WHEN 20 THEN '2026-02-10'
    WHEN 21 THEN '2026-02-11' WHEN 22 THEN '2026-02-14' WHEN 23 THEN '2026-02-15' WHEN 24 THEN '2026-02-15' WHEN 25 THEN '2026-02-18'
    WHEN 26 THEN '2026-02-20' WHEN 27 THEN '2026-02-22' WHEN 28 THEN '2026-02-25' WHEN 29 THEN '2026-02-27' WHEN 30 THEN '2026-03-01'
    WHEN 31 THEN '2026-03-02' WHEN 32 THEN '2026-03-03' WHEN 33 THEN '2026-03-05' WHEN 34 THEN '2026-03-06' WHEN 35 THEN '2026-03-08'
    WHEN 36 THEN '2026-03-10' WHEN 37 THEN '2026-03-12' WHEN 38 THEN '2026-03-12' WHEN 39 THEN '2026-03-15' WHEN 40 THEN '2026-03-17'
    WHEN 41 THEN '2026-03-18' WHEN 42 THEN '2026-03-20' WHEN 43 THEN '2026-03-22' WHEN 44 THEN '2026-03-25' WHEN 45 THEN '2026-03-25'
    WHEN 46 THEN '2026-03-28' WHEN 47 THEN '2026-03-29' WHEN 48 THEN '2026-03-30' WHEN 49 THEN '2026-04-01' WHEN 50 THEN '2026-04-02'
    WHEN 51 THEN '2026-04-04' WHEN 52 THEN '2026-04-05' WHEN 53 THEN '2026-04-07' WHEN 54 THEN '2026-04-08' WHEN 55 THEN '2026-04-10'
    WHEN 56 THEN '2026-04-12' WHEN 57 THEN '2026-04-15' WHEN 58 THEN '2026-04-15' WHEN 59 THEN '2026-04-16' WHEN 60 THEN '2026-04-18'
    WHEN 61 THEN '2026-04-20' WHEN 62 THEN '2026-04-22' WHEN 63 THEN '2026-04-23' WHEN 64 THEN '2026-04-25' WHEN 65 THEN '2026-04-26'
    WHEN 66 THEN '2026-04-28' WHEN 67 THEN '2026-04-29' WHEN 68 THEN '2026-04-30' WHEN 69 THEN '2026-05-02' WHEN 70 THEN '2026-05-03'
    WHEN 71 THEN '2026-05-05' WHEN 72 THEN '2026-05-06' WHEN 73 THEN '2026-05-08' WHEN 74 THEN '2026-05-10' WHEN 75 THEN '2026-05-12'
    WHEN 76 THEN '2026-05-13' WHEN 77 THEN '2026-05-15' WHEN 78 THEN '2026-05-15' WHEN 79 THEN '2026-05-16' WHEN 80 THEN '2026-05-18'
    WHEN 81 THEN '2026-05-20' WHEN 82 THEN '2026-05-22' WHEN 83 THEN '2026-05-23' WHEN 84 THEN '2026-05-25' WHEN 85 THEN '2026-05-26'
    WHEN 86 THEN '2026-05-28' WHEN 87 THEN '2026-05-29' WHEN 88 THEN '2026-05-30' WHEN 89 THEN '2026-06-01' WHEN 90 THEN '2026-06-02'
    WHEN 91 THEN '2026-06-03' WHEN 92 THEN '2026-06-04' WHEN 93 THEN '2026-06-05' WHEN 94 THEN '2026-06-06' WHEN 95 THEN '2026-06-07'
    WHEN 96 THEN '2026-06-08' WHEN 97 THEN '2026-06-08' WHEN 98 THEN '2026-06-09' WHEN 99 THEN '2026-06-10' WHEN 100 THEN '2026-06-10'
    
    END
WHERE ID_SALES BETWEEN 1 AND 100;

#2)	Esporre l’elenco delle transazioni indicando nel result set il codice documento, la data, il nome del prodotto, la categoria del prodotto, il nome dello stato, 
#il nome della regione di vendita e un campo booleano valorizzato in base alla condizione che siano passati più di 180 giorni dalla data vendita o meno 
#(>180 -> True, <= 180 -> False)

SELECT
s.ID_SALES
,s.ORDER_DATE
,p.PRODUCT_NAME
,c.CATEGORY_NAME
,st.STATE_NAME
,r.REGION_NAME
,CASE WHEN datediff(CURDATE(),ORDER_DATE) >180 THEN 1 ELSE 0 END AS DATE_FLG
FROM sales s 
LEFT JOIN product p
ON s.ID_PRODUCT=p.ID_PRODUCT
LEFT JOIN category c
ON c.ID_CATEGORY=p.ID_CATEGORY
LEFT JOIN state st
ON st.ID_STATE=s.ID_STATE
LEFT JOIN region r
ON st.ID_REGION=r.ID_REGION;

#3)	Esporre l’elenco dei prodotti che hanno venduto, in totale, una quantità maggiore della media delle vendite realizzate nell’ultimo anno censito. 
#(ogni valore della condizione deve risultare da una query e non deve essere inserito a mano).
#Nel result set devono comparire solo il codice prodotto e il totale venduto.
SELECT 
ID_PRODUCT 
,AVG(QUANTITY) AS MEDIA_QUANTITY 
FROM sales 
GROUP BY ID_PRODUCT 
HAVING AVG(QUANTITY)>5;

#4)	Esporre l’elenco dei soli prodotti venduti e per ognuno di questi il fatturato totale per anno. 


SELECT 
p.ID_PRODUCT
,p.PRODUCT_NAME
,SUM(s.SALESAMOUNT) AS TOTALSALES
,YEAR(s.ORDER_DATE) AS 'YEAR'
FROM sales s
LEFT JOIN product p 
ON s.ID_PRODUCT=p.ID_PRODUCT
WHERE YEAR(s.ORDER_DATE)=2026
GROUP BY p.ID_PRODUCT, p.PRODUCT_NAME,YEAR(s.ORDER_DATE)
ORDER BY p.ID_PRODUCT ASC;

#5)	Esporre il fatturato totale per stato per anno. Ordina il risultato per data e per fatturato decrescente.

 SELECT
 YEAR(s.ORDER_DATE) as 'YEAR'
 ,st.ID_STATE
 ,st.STATE_NAME
 ,SUM(s.SALESAMOUNT) AS TOTSALES
 FROM sales s 
 LEFT JOIN state st 
 ON s.ID_STATE=st.ID_STATE
 GROUP BY ID_STATE, STATE_NAME, YEAR(s.ORDER_DATE)
 ORDER BY ID_STATE;

#6)	Rispondere alla seguente domanda: qual è la categoria di articoli maggiormente richiesta dal mercato?
SELECT  c.ID_CATEGORY  
,c.CATEGORY_NAME  
,SUM(s.QUANTITY) AS MAX_QUANTITY  
FROM category c  
LEFT JOIN product p  
ON p.ID_CATEGORY=c.ID_CATEGORY  
LEFT JOIN sales s  
ON p.ID_PRODUCT=s.ID_PRODUCT  
GROUP BY c.ID_CATEGORY, c.CATEGORY_NAME  
LIMIT 1; 


#7)	Rispondere alla seguente domanda: quali sono i prodotti invenduti? Proponi due approcci risolutivi differenti.
SELECT 
p.ID_PRODUCT
,p.PRODUCT_NAME
,s.QUANTITY
FROM product p 
LEFT JOIN sales s 
ON p.ID_PRODUCT=s.ID_PRODUCT
WHERE s.QUANTITY IS NULL; 

SELECT 
p.ID_PRODUCT
,p.PRODUCT_NAME
,SUM(s.QUANTITY)AS TOT_QUANTITY
FROM product p 
LEFT JOIN sales s 
ON p.ID_PRODUCT=s.ID_PRODUCT
GROUP BY p.ID_PRODUCT, p.PRODUCT_NAME
HAVING SUM(s.QUANTITY)= 0;

#8)	Creare una vista sui prodotti in modo tale da esporre una “versione denormalizzata” delle informazioni utili (codice prodotto, nome prodotto, nome categoria)

CREATE VIEW GENERAL_INFORMATION AS 
SELECT
p.ID_PRODUCT
,p.PRODUCT_NAME
,c.CATEGORY_NAME
FROM product p 
LEFT JOIN category c
ON p.ID_CATEGORY=c.ID_CATEGORY;

#9)	Creare una vista per le informazioni geografiche

CREATE VIEW GEOGRAPHY_DETAILS AS 
SELECT
r.ID_REGION
,st.ID_STATE
,r.REGION_NAME
,st.STATE_NAME
FROM region r
LEFT JOIN state st
ON r.ID_REGION=st.ID_REGION;

