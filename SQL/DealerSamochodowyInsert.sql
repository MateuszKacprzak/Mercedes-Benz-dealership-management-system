INSERT INTO Typ_Klienta (Nazwa_typu) VALUES 
('osoba fizyczna'),
('przedstawiciel firmy'),
('kot prezesa');

INSERT INTO Specjalizacja_Pracownika (Nazwa_specjalizacji) VALUES 
('wymiana opon'),
('cykliczny przeglad'),
('silnik'),
('wnetrze'),
('systemy elektroniczne'),
('uk³ad hamulcowy'),
('klimatyzacja'),
('zawieszenie'),
('lakiernik'),
('diagnosta samochodowy');

INSERT INTO Typ_Modelu (Nazwa_typu) VALUES 
('SUV'),
('Coupe'),
('sedan'),
('kombi'),
('hatchback'),
('kabriolet'),
('pickup'),
('minivan'),
('crossover'),
('sportowy');

INSERT INTO Status_Samochodu (Nazwa_statusu) VALUES 
('sprzedany'),
('zarezerwowany'),
('dostepny');

INSERT INTO Status_Jazdy_Probnej (Nazwa_statusu) VALUES 
('zaplanowana'),
('zakonczona'),
('odwolana');

INSERT INTO Forma_Platnosci (Nazwa_formy) VALUES 
('przelew'),
('gotowka'),
('karta'),
('leasing'),
('inne');

INSERT INTO Status_Transakcji (Nazwa_statusu) VALUES 
('zaplanowana'),
('zakonczona'),
('anulowana'),
('wstrzymana'),
('wykryto oszustwo finansowe');

INSERT INTO Typ_Serwisu (Nazwa_typu) VALUES
('Przegl¹d okresowy'),
('Wymiana oleju'),
('Naprawa silnika'),
('Wymiana opon'),
('Mycie i konserwacja'),
('Diagnostyka komputerowa'),
('Serwis klimatyzacji'),
('Wymiana klocków hamulcowych'),
('Regeneracja turbosprê¿arki'),
('Naprawa uk³adu wydechowego'),
('Wymiana akumulatora');


INSERT INTO Salon (Miasto, Ulica, Nr_ulicy, Kraj) VALUES
('Warszawa','Marsza³kowska',10,'Polska'),
('Kraków','Wadowicka',22,'Polska'),
('Poznañ','Garbary',5,'Polska'),
('Gdañsk','Grunwaldzka',11,'Polska'),
('Wroc³aw','Œwidnicka',8,'Polska'),
('£ódŸ','Piotrkowska',33,'Polska'),
('Szczecin','Wojska Polskiego',18,'Polska'),
('Lublin','Krakowskie Przedmieœcie',25,'Polska'),
('Rzeszów','Rejtana',12,'Polska'),
('Katowice','Chorzowska',19,'Polska');

INSERT INTO Modele (Id_typu_modelu, Nazwa) VALUES
((SELECT Id_typu_modelu FROM Typ_Modelu WHERE Nazwa_typu='SUV'),'GLA'),
((SELECT Id_typu_modelu FROM Typ_Modelu WHERE Nazwa_typu='SUV'),'GLB'),
((SELECT Id_typu_modelu FROM Typ_Modelu WHERE Nazwa_typu='SUV'),'GLC'),
((SELECT Id_typu_modelu FROM Typ_Modelu WHERE Nazwa_typu='SUV'),'GLE'),
((SELECT Id_typu_modelu FROM Typ_Modelu WHERE Nazwa_typu='SUV'),'GLS'),
((SELECT Id_typu_modelu FROM Typ_Modelu WHERE Nazwa_typu='sedan'),'Klasa C'),
((SELECT Id_typu_modelu FROM Typ_Modelu WHERE Nazwa_typu='sedan'),'Klasa E'),
((SELECT Id_typu_modelu FROM Typ_Modelu WHERE Nazwa_typu='sedan'),'Klasa S'),
((SELECT Id_typu_modelu FROM Typ_Modelu WHERE Nazwa_typu='Coupe'),'AMG GT'),
((SELECT Id_typu_modelu FROM Typ_Modelu WHERE Nazwa_typu='kabriolet'),'Klasa C Cabriolet');

INSERT INTO Konfiguracja (Silnik, Kola, Fotele, Cena, Nazwa, Id_modelu) VALUES
-- GLA
('2.0 Turbo 190KM','18 cali AMG','Skóra czarna',210000,'GLA Standard', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='GLA')),
('2.0 Turbo 224KM','19 cali AMG','Skóra br¹zowa',230000,'GLA Premium', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='GLA')),

-- GLB
('2.0 Turbo 224KM','19 cali AMG','Skóra be¿owa',235000,'GLB Premium', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='GLB')),
('2.0 Turbo 258KM','20 cali AMG','Skóra czarna',260000,'GLB Sport', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='GLB')),

-- GLC
('2.0 Turbo 258KM','19 cali AMG','Skóra czarna',265000,'GLC Sport', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='GLC')),
('3.0 Diesel 286KM','20 cali AMG','Skóra br¹zowa',290000,'GLC Luxury', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='GLC')),

-- GLE
('3.0 Diesel 286KM','20 cali AMG','Skóra br¹zowa',345000,'GLE Luxury', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='GLE')),
('4.0 V8 435KM','21 cali AMG','Skóra czarna',400000,'GLE AMG', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='GLE')),

-- GLS
('4.0 V8 489KM','21 cali AMG','Skóra czarna',580000,'GLS AMG',
    (SELECT Id_modelu FROM Modele WHERE Nazwa='GLS')),
('4.0 V8 530KM','22 cali AMG','Skóra bia³a',620000,'GLS Performance', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='GLS')),

-- Klasa C
('1.5 Turbo 170KM','17 cali','Tkanina',180000,'Klasa C Basic', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='Klasa C')),
('2.0 Turbo 204KM','18 cali','Skóra czarna',200000,'Klasa C Comfort', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='Klasa C')),
('2.0 Turbo 204KM','19 cali','Skóra czarna',220000,'Klasa C Sport', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='Klasa C')),

-- Klasa E
('2.0 Diesel 194KM','18 cali','Skóra czarna',220000,'Klasa E Comfort', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='Klasa E')),
('3.0 Diesel 258KM','19 cali','Skóra br¹zowa',260000,'Klasa E Luxury', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='Klasa E')),

-- Klasa S
('3.0 Hybrid 367KM','20 cali','Skóra bia³a',385000,'Klasa S Hybrid', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='Klasa S')),
('4.0 V8 489KM','21 cali AMG','Skóra czarna',450000,'Klasa S AMG', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='Klasa S')),

-- AMG GT
('4.0 V8 530KM','21 cali AMG','Skóra AMG',620000,'AMG GT Performance', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='AMG GT')),

-- Klasa C Cabriolet
('2.0 Turbo 204KM','19 cali','Skóra','260000','Cabrio C Elegance', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='Klasa C Cabriolet')),
('3.0 Turbo 300KM','20 cali','Skóra','300000','Cabrio C Sport', 
    (SELECT Id_modelu FROM Modele WHERE Nazwa='Klasa C Cabriolet'));

INSERT INTO Sprzedawca (Imie, Nazwisko, Lata_doswiadczenia, Kontakt, Czy_pracuje, Id_salonu) VALUES
--Warszawa
('Anna','Znoœna',5,'+48 110 421 521',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa' AND Ulica='Marsza³kowska' AND Nr_ulicy=10)),
('Pawe³','Krakowski',7,'+48 552 121 112',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa' AND Ulica='Marsza³kowska' AND Nr_ulicy=10)),
('Marta','Bu³ka',3,'marta.bulka@example.com',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa' AND Ulica='Marsza³kowska' AND Nr_ulicy=10)),

--Kraków
('Katarzyna','Koby³ka',6,'+48 222 521 111',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Kraków' AND Ulica='Wadowicka' AND Nr_ulicy=22)),
('Tomasz','Partyjny',4,'+48 222 414 112',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Kraków' AND Ulica='Wadowicka' AND Nr_ulicy=22)),
('Kamil','M¹czyñski',5,'k.pawlak@example.com',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Kraków' AND Ulica='Wadowicka' AND Nr_ulicy=22)),

--Poznañ
('Marek','Larwiñski',2,'marek.lar@example.com',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Poznañ' AND Ulica='Garbary' AND Nr_ulicy=5)),
('Ewelina','Piêtka',5,'+48 333 481 111',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Poznañ' AND Ulica='Garbary' AND Nr_ulicy=5)),
('Janusz','Zaœ',2,'+48 624 222 333',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Poznañ' AND Ulica='Garbary' AND Nr_ulicy=5)),

--Gdañsk
('Monika','Kometa',8,'monika.kom@example.com',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11)),
('Piotr','Wazon',3,'+48 441 311 111',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11)),
('Karolina','Owca',2,'+48 405 112 112',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11)),
('Ewa','Ma³opolska',9,'+48 115 111 111',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11)),
('Wojciech','Szczêsny',10,'woj.szym@example.com',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11)),
('Damian','Karaœ',4,'damian.kar@example.com',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11)),
('Teodor','Ludwik',10,'teomaster@example.com',0,(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11)),
--£ódŸ
('Jan','Sobieski',4,'jan.sob@example.com',1,(SELECT Id_salonu FROM Salon WHERE Miasto='£ódŸ' AND Ulica='Piotrkowska' AND Nr_ulicy=33)),
('Beata','Ko³owa',6,'+48 536 111 911',1,(SELECT Id_salonu FROM Salon WHERE Miasto='£ódŸ' AND Ulica='Piotrkowska' AND Nr_ulicy=33)),
('Piotr','Domañski',7,'+48 423 655 111',1,(SELECT Id_salonu FROM Salon WHERE Miasto='£ódŸ' AND Ulica='Piotrkowska' AND Nr_ulicy=33)),

--Szczecin
('Robert','Deniro',7,'rden@example.com',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Szczecin' AND Ulica='Wojska Polskiego' AND Nr_ulicy=18)),
('Adrian','Nowy',2,'+48 777 801 111',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Szczecin' AND Ulica='Wojska Polskiego' AND Nr_ulicy=18)),
('Zofia','Niez³omna',3,'+48 772 222 111',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Szczecin' AND Ulica='Wojska Polskiego' AND Nr_ulicy=18)),

--Lublin
('Magdalena','Wdziêczna',3,'magda.wdz@example.com',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Lublin' AND Ulica='Krakowskie Przedmieœcie' AND Nr_ulicy=25)),
('Sylwia','Oszczawka',2,'s.konieczna@example.com',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Lublin' AND Ulica='Krakowskie Przedmieœcie' AND Nr_ulicy=25)),

--Rzeszów
('Adam','Czartoryski',4,'+48 908 111 111',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Rzeszów' AND Ulica='Rejtana' AND Nr_ulicy=12)),
('Micha³','Wójcik',5,'m.woj@example.com',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Rzeszów' AND Ulica='Rejtana' AND Nr_ulicy=12)),

--Katowice
('Joanna','W¹¿',6,'+48 999 011 101',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19)),
('£ukasz','Ludzki',3,'luk.lud@example.com',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19)),
('Patryk','Witoj',4,'+48 999 141 112',1,(SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19)),

--Wroc³aw
('Natalia','Drobna',3,'+48 421 444 222',0,(SELECT Id_salonu FROM Salon WHERE Miasto='Wroc³aw' AND Ulica='Œwidnicka' AND Nr_ulicy=8));

INSERT INTO Klient (Imie, Nazwisko, Id_typu_klienta, Kontakt, Dod_informacje, Miasto, Id_sprzedawcy) VALUES
--Warszawa
('Jan','Nowicki',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 500 111 222',NULL,'Warszawa',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa') ORDER BY NEWID())),
('Anna','Kowalska',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='przedstawiciel firmy'),'anna.k@example.com',NULL,'Warszawa',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa') ORDER BY NEWID())),
('Natalia','Domañska',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 500 321 444',NULL,'Warszawa',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa') ORDER BY NEWID())),
('Micha³','Nowak',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 500 111 333',NULL,'Warszawa',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa') ORDER BY NEWID())),
('Karolina','Wiœniewska',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='przedstawiciel firmy'),'karolina.w@example.com',NULL,'Warszawa',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa') ORDER BY NEWID())),

--Kraków
('Pawe³','Wiœniewski',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 500 222 333',NULL,'Kraków',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Kraków') ORDER BY NEWID())),
('Katarzyna','Zieliñska',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='przedstawiciel firmy'),'k.zielinska@example.com',NULL,'Kraków',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Kraków') ORDER BY NEWID())),
('Piotr','Kowalczyk',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 500 222 444',NULL,'Kraków',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Kraków') ORDER BY NEWID())),
('Agnieszka','Zieliñska',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'agnieszka.z@example.com',NULL,'Kraków',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Kraków') ORDER BY NEWID())),
--Poznañ
('Marek','Nowak',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 500 333 444',NULL,'Poznañ',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Poznañ') ORDER BY NEWID())),
('Ewelina','Kamiñska',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'ewelina.k@example.com',NULL,'Poznañ',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Poznañ') ORDER BY NEWID())),

--Gdañsk
('Piotr','Kaczmarek',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='przedstawiciel firmy'),'piotr.k@example.com',NULL,'Gdañsk',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk') ORDER BY NEWID())),
('Monika','Baran',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 500 444 555',NULL,'Gdañsk',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk') ORDER BY NEWID())),
('Tomasz','Lewandowski',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='przedstawiciel firmy'),'tomasz.l@example.com',NULL,'Gdañsk',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk') ORDER BY NEWID())),
('Monika','Nowicka',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 500 333 555',NULL,'Gdañsk',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk') ORDER BY NEWID())),
('Adam','Mickiewicz',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='przedstawiciel firmy'),'adas.krol@tanielektury.com',NULL,'Gdañsk',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk') ORDER BY NEWID())),
('Maria','Sk³odowska',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 550 412 545',NULL,'Gdañsk',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk') ORDER BY NEWID())),

--Wroc³aw
('Ewa','Wojciechowska',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 500 555 666',NULL,'Wroc³aw',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Wroc³aw') ORDER BY NEWID())),
('Adam','Krawczyk',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 500 555 777',NULL,'Wroc³aw',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Wroc³aw') ORDER BY NEWID())),

--£ódŸ
('Jan','Mazur',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='przedstawiciel firmy'),'jan.mazur@example.com',NULL,'£ódŸ',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='£ódŸ') ORDER BY NEWID())),
('Beata','Kubiak',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 500 666 777',NULL,'£ódŸ',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='£ódŸ') ORDER BY NEWID())),
('Kamil','Sikora',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 500 444 666',NULL,'£ódŸ',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='£ódŸ') ORDER BY NEWID())),

--Szczecin
('Robert','Krawczyk',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='przedstawiciel firmy'),'rkraw@example.com',NULL,'Szczecin',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Szczecin') ORDER BY NEWID())),
('Adrian','Fr¹ckowiak',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'+48 500 777 888',NULL,'Szczecin',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Szczecin') ORDER BY NEWID())),

--Rzeszów
('Micha³','Czarnecki',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='osoba fizyczna'),'m.cz@example.com',NULL,'Rzeszów',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Rzeszów') ORDER BY NEWID())),
('Adam','Jankowski',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='przedstawiciel firmy'),'+48 500 888 999',NULL,'Rzeszów',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Rzeszów') ORDER BY NEWID())),

--Katowice
('Joanna','Borkowska',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='przedstawiciel firmy'),'+48 500 999 111',NULL,'Katowice',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Katowice') ORDER BY NEWID())),
('£ukasz','Sadowski',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='przedstawiciel firmy'),'luk.sad@example.com',NULL,'Katowice',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Katowice') ORDER BY NEWID())),
('Patryk','Zawadzki',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='przedstawiciel firmy'),'+48 500 999 222',NULL,'Katowice',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Katowice') ORDER BY NEWID())),

--Lublin
('Magdalena','Jankowska',(SELECT Id_typu_klienta FROM Typ_Klienta WHERE Nazwa_typu='przedstawiciel firmy'),'magda.j@example.com',NULL,'Lublin',
    (SELECT TOP 1 Id_sprzedawcy FROM Sprzedawca WHERE Id_salonu=(SELECT Id_salonu FROM Salon WHERE Miasto='Lublin') ORDER BY NEWID()));


INSERT INTO Pracownik_Serwisu (Nazwisko, Id_specjalizacji, Czy_pracuje, Id_salonu) VALUES
--Warszawa
('Kowalski',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wymiana opon'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa' AND Ulica='Marsza³kowska' AND Nr_ulicy=10)),
('Nowak',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa' AND Ulica='Marsza³kowska' AND Nr_ulicy=10)),

--Kraków
('Wiœniewski',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='cykliczny przeglad'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Kraków' AND Ulica='Wadowicka' AND Nr_ulicy=22)),
('Zieliñski',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wnetrze'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Kraków' AND Ulica='Wadowicka' AND Nr_ulicy=22)),

--Poznañ
('Lewandowski',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='systemy elektroniczne'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Poznañ' AND Ulica='Garbary' AND Nr_ulicy=5)),
('Kamiñska',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Poznañ' AND Ulica='Garbary' AND Nr_ulicy=5)),

--Gdañsk
('Baran',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wymiana opon'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11)),
('Koz³owski',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11)),
('Kaczmarek',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='cykliczny przeglad'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11)),

--Wroc³aw
('Mazur',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wnetrze'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Wroc³aw' AND Ulica='Œwidnicka' AND Nr_ulicy=8)),
('Kubiak',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='systemy elektroniczne'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Wroc³aw' AND Ulica='Œwidnicka' AND Nr_ulicy=8)),

--£ódŸ
('Fr¹ckowiak',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='£ódŸ' AND Ulica='Piotrkowska' AND Nr_ulicy=33)),
('G³ówka',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wymiana opon'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='£ódŸ' AND Ulica='Piotrkowska' AND Nr_ulicy=33)),

--Szczecin
('Jankowski',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='cykliczny przeglad'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Szczecin' AND Ulica='Wojska Polskiego' AND Nr_ulicy=18)),
('Czarnecki',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wnetrze'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Szczecin' AND Ulica='Wojska Polskiego' AND Nr_ulicy=18)),

--Lublin
('Borkowska',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='systemy elektroniczne'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Lublin' AND Ulica='Krakowskie Przedmieœcie' AND Nr_ulicy=25)),

--Rzeszów
('Sadowski',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Rzeszów' AND Ulica='Rejtana' AND Nr_ulicy=12)),
('Zawadzki',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wymiana opon'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Rzeszów' AND Ulica='Rejtana' AND Nr_ulicy=12)),

--Katowice
('Domañska',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='cykliczny przeglad'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19)),
('Pawlak',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wnetrze'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19)),
('Malutki',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='systemy elektroniczne'),0,(SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19)),
('Drozdowski',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik'),0,(SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19)),
('Maciejewska',(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='systemy elektroniczne'),1,(SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19));

INSERT INTO Samochod (VIN, Rocznik, Kolor, Id_statusu_samochodu, Czy_uzywany, Przebieg, Data_ostatniego_przegladu, Id_salonu, Id_konfiguracji) VALUES
(
    '1HGCM82633A004001', 2022, 'Czarny', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2025-01-01', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa' AND Ulica='Marsza³kowska' AND Nr_ulicy=10), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLA Standard')
),
(
    '1HGCM82633A004002', 2021, 'Bia³y', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 12000, '2024-12-15', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa' AND Ulica='Marsza³kowska' AND Nr_ulicy=10), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLB Premium')
),
(
    '1HGCM82633A004031', 2021, 'Czerwony', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 12000, '2024-12-12', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa' AND Ulica='Marsza³kowska' AND Nr_ulicy=10), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLS AMG')
),
(
    '1HGCM82633A004032', 2021, 'Niebieski', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 12000, '2024-11-15', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa' AND Ulica='Marsza³kowska' AND Nr_ulicy=10), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLC Sport')
),
(
    '1HGCM82633A004033', 2021, 'Czarny', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 12000, '2024-12-15', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa' AND Ulica='Marsza³kowska' AND Nr_ulicy=10), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa E Comfort')
),
(
    '1HGCM82633A004045', 2021, 'Ró¿owy', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 12000, '2024-12-15', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa' AND Ulica='Marsza³kowska' AND Nr_ulicy=10), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLS AMG')
),
(
    '1HGCM82633A004003', 2023, 'Czerwony', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='zarezerwowany'), 0, 0, '2025-02-10', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Kraków' AND Ulica='Wadowicka' AND Nr_ulicy=22), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLC Sport')
),
(
    '1HGCM82633A004004', 2020, 'Niebieski', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 1, 15000, '2024-11-20', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Kraków' AND Ulica='Wadowicka' AND Nr_ulicy=22), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLE Luxury')
),
(
    '1HGCM82633A004005', 2023, 'Szary', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2025-03-01', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Poznañ' AND Ulica='Garbary' AND Nr_ulicy=5), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLS AMG')
),
(
    '1HGCM82633A004006', 2019, 'Czarny', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 22000, '2024-10-05', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Poznañ' AND Ulica='Garbary' AND Nr_ulicy=5), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa C Basic')
),
(
    '1HGCM82633A004038', 2023, 'Szary', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 0, 0, '2025-03-01', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Poznañ' AND Ulica='Garbary' AND Nr_ulicy=5), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='AMG GT Performance')
),
(
    '1HGCM82633A004007', 2021, 'Bia³y', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='zarezerwowany'), 1, 5000, '2024-12-01', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa E Comfort')
),
(
    '1HGCM82633A004008', 2022, 'Czerwony', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2025-01-15', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa S Hybrid')
),
(
    '1HGCM82633A004039', 2022, 'Czerwony', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 0, 0, '2025-01-15', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='AMG GT Performance')
),
(
    '1HGCM82633A004040', 2022, 'Czarny', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 0, 0, '2025-01-15', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Cabrio C Elegance')
),
(
    '1HGCM82633A004009', 2023, 'Niebieski', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2025-03-05', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Wroc³aw' AND Ulica='Œwidnicka' AND Nr_ulicy=8), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='AMG GT Performance')
),
(
    '1HGCM82633A004010', 2020, 'Szary', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 18000, '2024-11-30', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Wroc³aw' AND Ulica='Œwidnicka' AND Nr_ulicy=8), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Cabrio C Elegance')
),
(
    '1HGCM82633A004011', 2021, 'Czarny', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2025-01-20', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='£ódŸ' AND Ulica='Piotrkowska' AND Nr_ulicy=33), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLA Standard')
),
(
    '1HGCM82633A004012', 2022, 'Bia³y', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='zarezerwowany'), 0, 0, '2025-02-01', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='£ódŸ' AND Ulica='Piotrkowska' AND Nr_ulicy=33), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLB Premium')
),
(
    '1HGCM82633A004013', 2020, 'Czerwony', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='zarezerwowany'), 1, 16000, '2024-10-20', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Szczecin' AND Ulica='Wojska Polskiego' AND Nr_ulicy=18), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLC Sport')
),
(
    '1HGCM82633A004014', 2019, 'Niebieski', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 1, 20000,  '2024-12-20', 
    (SELECT Id_salonu FROM Salon WHERE Miasto='Szczecin' AND Ulica='Wojska Polskiego' AND Nr_ulicy=18), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLE Luxury')
),
(
    '1HGCM82633A004015', 2023, 'Szary', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='zarezerwowany'), 0, 0, '2025-07-14',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Lublin' AND Ulica='Krakowskie Przedmieœcie' AND Nr_ulicy=25), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLS AMG')
),
(
    '1HGCM82633A004041', 2023, 'Szary', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 0, 0, '2025-07-14',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Lublin' AND Ulica='Krakowskie Przedmieœcie' AND Nr_ulicy=25), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLS AMG')
),
(
    '1HGCM82633A004016', 2022, 'Czarny', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2025-10-04',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Lublin' AND Ulica='Krakowskie Przedmieœcie' AND Nr_ulicy=25), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa C Basic')
),
(
    '1HGCM82633A004017', 2021, 'Bia³y', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 12000, '2025-06-24',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Rzeszów' AND Ulica='Rejtana' AND Nr_ulicy=12), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa E Comfort')
),
(
    '1HGCM82633A004018', 2023, 'Czerwony', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2024-10-24',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Rzeszów' AND Ulica='Rejtana' AND Nr_ulicy=12), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa S Hybrid')
),
(
    '1HGCM82633A004019', 2020, 'Niebieski', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='zarezerwowany'), 1, 8000, '2024-10-20',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='AMG GT Performance')
),
(
    '1HGCM82633A004020', 2021, 'Szary', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2025-12-19',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Cabrio C Elegance')
),
(
    '1HGCM82633A004042', 2021, 'Czarny', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 0, 0, '2025-12-19',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa E Comfort')
),
(
    '1HGCM82633A004043', 2021, 'Czerwony', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 0, 0, '2025-12-19',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLS AMG')
),
(
    '1HGCM82633A004044', 2021, 'Niebieski', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 0, 0, '2025-12-19',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa S Hybrid')
),
(
    '1HGCM82633A004021', 2022, 'Czarny', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2025-05-11',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Warszawa' AND Ulica='Marsza³kowska' AND Nr_ulicy=10), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLS AMG')
),
(
    '1HGCM82633A004022', 2020, 'Bia³y', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 21000, '2024-10-21',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Kraków' AND Ulica='Wadowicka' AND Nr_ulicy=22), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa C Basic')
),
(
    '1HGCM82633A004034', 2020, 'Niebieski', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 21000, '2024-10-21',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Kraków' AND Ulica='Wadowicka' AND Nr_ulicy=22), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLB Premium')
),
(
    '1HGCM82633A004035', 2020, '¯ó³ty', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 21000, '2024-10-21',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Kraków' AND Ulica='Wadowicka' AND Nr_ulicy=22), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa C Basic')
),
(
    '1HGCM82633A004036', 2020, 'Bia³y', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 21000, '2024-10-21',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Kraków' AND Ulica='Wadowicka' AND Nr_ulicy=22), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLC Sport')
),
(
    '1HGCM82633A004037', 2020, 'Czarny', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 21000, '2024-10-21',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Kraków' AND Ulica='Wadowicka' AND Nr_ulicy=22), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa S Hybrid')
),
(
    '1HGCM82633A004023', 2021, 'Czerwony', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2024-10-06',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Poznañ' AND Ulica='Garbary' AND Nr_ulicy=5), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLB Premium')
),
(
    '1HGCM82633A004024', 2023, 'Niebieski', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2025-02-14',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Gdañsk' AND Ulica='Grunwaldzka' AND Nr_ulicy=11), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLE Luxury')
),
(
    '1HGCM82633A004025', 2022, 'Szary', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='zarezerwowany'), 0, 0, '2024-11-12',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Wroc³aw' AND Ulica='Œwidnicka' AND Nr_ulicy=8), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLC Sport')
),
(
    '1HGCM82633A004026', 2020, 'Czarny', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='sprzedany'), 1, 25000, '2045-03-25',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='£ódŸ' AND Ulica='Piotrkowska' AND Nr_ulicy=33), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa S Hybrid')
),
(
    '1HGCM82633A004027', 2023, 'Bia³y', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2025-01-20',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Szczecin' AND Ulica='Wojska Polskiego' AND Nr_ulicy=18), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='AMG GT Performance')
),
(
    '1HGCM82633A004028', 2021, 'Czerwony', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='zarezerwowany'), 1, 10000, '2024-10-10',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Lublin' AND Ulica='Krakowskie Przedmieœcie' AND Nr_ulicy=25), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Cabrio C Elegance')
),
(
    '1HGCM82633A004029', 2022, 'Niebieski', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2024-10-22',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Rzeszów' AND Ulica='Rejtana' AND Nr_ulicy=12), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='GLS AMG')
),
(
    '1HGCM82633A004030', 2023, 'Szary', (SELECT Id_statusu_samochodu FROM Status_Samochodu WHERE Nazwa_statusu='dostepny'), 0, 0, '2025-10-20',  
    (SELECT Id_salonu FROM Salon WHERE Miasto='Katowice' AND Ulica='Chorzowska' AND Nr_ulicy=19), 
    (SELECT Id_konfiguracji FROM Konfiguracja WHERE Nazwa='Klasa S Hybrid')
);

INSERT INTO Jazda_Probna (Czas_poczatkowy, Czas_koncowy, Id_statusu_jazdy, Data, Id_klienta, Id_sprzedawcy, VIN) VALUES
(
    '09:00','09:30',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zaplanowana'),'2025-12-10',
    (SELECT Id_klienta FROM Klient WHERE Imie='Jan' AND Nazwisko='Nowicki' AND Kontakt='+48 500 111 222'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Jan' AND Nazwisko='Nowicki' AND Kontakt='+48 500 111 222'),
    '1HGCM82633A004001'
),
(
    '10:00','10:45',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zaplanowana'),'2025-12-10',
    (SELECT Id_klienta FROM Klient WHERE Imie='Anna' AND Nazwisko='Kowalska' AND Kontakt='anna.k@example.com'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Anna' AND Nazwisko='Kowalska' AND Kontakt='anna.k@example.com'),
    '1HGCM82633A004001'
),
(
    '11:00','11:30',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zakonczona'),'2025-12-11',
    (SELECT Id_klienta FROM Klient WHERE Imie='Jan' AND Nazwisko='Nowicki' AND Kontakt='+48 500 111 222'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Jan' AND Nazwisko='Nowicki' AND Kontakt='+48 500 111 222'),
    '1HGCM82633A004021'
),
(
    '12:00','12:30',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zaplanowana'),'2025-12-11',
    (SELECT Id_klienta FROM Klient WHERE Imie='Anna' AND Nazwisko='Kowalska' AND Kontakt='anna.k@example.com'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Anna' AND Nazwisko='Kowalska' AND Kontakt='anna.k@example.com'),
    '1HGCM82633A004021'
),
(
    '13:00','13:30',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zakonczona'),'2025-12-12',
    (SELECT Id_klienta FROM Klient WHERE Imie='Marek' AND Nazwisko='Nowak' AND Kontakt='+48 500 333 444'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Marek' AND Nazwisko='Nowak' AND Kontakt='+48 500 333 444'),
    '1HGCM82633A004023'
),
(
    '14:00','14:30',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zaplanowana'),'2025-12-17',
    (SELECT Id_klienta FROM Klient WHERE Imie='Jan' AND Nazwisko='Nowicki' AND Kontakt='+48 500 111 222'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Jan' AND Nazwisko='Nowicki' AND Kontakt='+48 500 111 222'),
    '1HGCM82633A004021'
),
(
    '09:30','10:00',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zakonczona'),'2025-12-13',
    (SELECT Id_klienta FROM Klient WHERE Imie='Piotr' AND Nazwisko='Kaczmarek' AND Kontakt='piotr.k@example.com'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Piotr' AND Nazwisko='Kaczmarek' AND Kontakt='piotr.k@example.com'),
    '1HGCM82633A004024'
),
(
    '10:30','11:00',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zaplanowana'),'2024-12-13',
    (SELECT Id_klienta FROM Klient WHERE Imie='Monika' AND Nazwisko='Baran' AND Kontakt='+48 500 444 555'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Monika' AND Nazwisko='Baran' AND Kontakt='+48 500 444 555'),
    '1HGCM82633A004007'
),
(
    '11:30','12:00',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zaplanowana'),'2025-12-01',
    (SELECT Id_klienta FROM Klient WHERE Imie='Ewa' AND Nazwisko='Wojciechowska' AND Kontakt='+48 500 555 666'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Ewa' AND Nazwisko='Wojciechowska' AND Kontakt='+48 500 555 666'),
    '1HGCM82633A004009'
),
(
    '12:30','13:00',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zaplanowana'),'2025-12-14',
    (SELECT Id_klienta FROM Klient WHERE Imie='Jan' AND Nazwisko='Mazur' AND Kontakt='jan.mazur@example.com'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Jan' AND Nazwisko='Mazur' AND Kontakt='jan.mazur@example.com'),
    '1HGCM82633A004011'
),
(
    '13:30','14:00',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zakonczona'),'2025-12-05',
    (SELECT Id_klienta FROM Klient WHERE Imie='Beata' AND Nazwisko='Kubiak' AND Kontakt='+48 500 666 777'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Beata' AND Nazwisko='Kubiak' AND Kontakt='+48 500 666 777'),
    '1HGCM82633A004011'
),
(
    '14:30','15:00',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zaplanowana'),'2024-12-15',
    (SELECT Id_klienta FROM Klient WHERE Imie='Robert' AND Nazwisko='Krawczyk' AND Kontakt='rkraw@example.com'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Robert' AND Nazwisko='Krawczyk' AND Kontakt='rkraw@example.com'),
    '1HGCM82633A004014'
),
(
    '15:00','15:30',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zaplanowana'),'2025-12-15',
    (SELECT Id_klienta FROM Klient WHERE Imie='Adrian' AND Nazwisko='Fr¹ckowiak' AND Kontakt='+48 500 777 888'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Adrian' AND Nazwisko='Fr¹ckowiak' AND Kontakt='+48 500 777 888'),
    '1HGCM82633A004014'
),
(
    '09:15','09:45',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zaplanowana'),'2025-12-16',
    (SELECT Id_klienta FROM Klient WHERE Imie='Kamil' AND Nazwisko='Sikora' AND Kontakt='+48 500 444 666'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Kamil' AND Nazwisko='Sikora' AND Kontakt='+48 500 444 666'),
    '1HGCM82633A004011'
),
(
    '10:15','10:45',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zakonczona'),'2025-12-06',
    (SELECT Id_klienta FROM Klient WHERE Imie='Adam' AND Nazwisko='Jankowski' AND Kontakt='+48 500 888 999'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Adam' AND Nazwisko='Jankowski' AND Kontakt='+48 500 888 999'),
    '1HGCM82633A004018'
),
(
    '11:15','11:45',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='odwolana'),'2025-12-17',
    (SELECT Id_klienta FROM Klient WHERE Imie='Micha³' AND Nazwisko='Czarnecki' AND Kontakt='m.cz@example.com'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Micha³' AND Nazwisko='Czarnecki' AND Kontakt='m.cz@example.com'),
    '1HGCM82633A004029'
),
(
    '12:15','12:45',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zakonczona'),'2025-12-17',
    (SELECT Id_klienta FROM Klient WHERE Imie='Joanna' AND Nazwisko='Borkowska' AND Kontakt='+48 500 999 111'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Joanna' AND Nazwisko='Borkowska' AND Kontakt='+48 500 999 111'),
    '1HGCM82633A004020'
),
(
    '13:15','13:45',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zaplanowana'),'2025-12-18',
    (SELECT Id_klienta FROM Klient WHERE Imie='£ukasz' AND Nazwisko='Sadowski' AND Kontakt='luk.sad@example.com'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='£ukasz' AND Nazwisko='Sadowski' AND Kontakt='luk.sad@example.com'),
    '1HGCM82633A004019'
),
(
    '14:15','14:45',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='zaplanowana'),'2025-12-18',
    (SELECT Id_klienta FROM Klient WHERE Imie='Patryk' AND Nazwisko='Zawadzki' AND Kontakt='+48 500 999 222'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Patryk' AND Nazwisko='Zawadzki' AND Kontakt='+48 500 999 222'),
    '1HGCM82633A004019'
),
(
    '14:55','15:45',(SELECT Id_statusu_jazdy FROM Status_Jazdy_Probnej WHERE Nazwa_statusu='odwolana'),'2025-12-22',
    (SELECT Id_klienta FROM Klient WHERE Imie='Patryk' AND Nazwisko='Zawadzki' AND Kontakt='+48 500 999 222'),
    (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Patryk' AND Nazwisko='Zawadzki' AND Kontakt='+48 500 999 222'),
    '1HGCM82633A004020'
);


INSERT INTO Serwis (Data_wykonania, Data_planowana, Id_typu_serwisu, Koszt, Id_klienta, Id_pracownika, VIN) VALUES
('2025-12-01','2025-11-30',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Wymiana opon'),350.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Jan' AND Nazwisko='Nowicki' AND Kontakt='+48 500 111 222'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Jan' AND Nazwisko='Nowicki' AND Kontakt='+48 500 111 222') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wymiana opon')),
 '1HGCM82633A004002'),

('2025-12-05','2025-12-04',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Naprawa silnika'),400.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Jan' AND Nazwisko='Nowicki' AND Kontakt='+48 500 111 222'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Jan' AND Nazwisko='Nowicki' AND Kontakt='+48 500 111 222') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik')),
 '1HGCM82633A004002'),

('2025-12-02','2025-12-01',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Naprawa silnika'),1200.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Anna' AND Nazwisko='Kowalska' AND Kontakt='anna.k@example.com'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Anna' AND Nazwisko='Kowalska' AND Kontakt='anna.k@example.com') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik')),
 '1HGCM82633A004031'),

('2025-12-08','2025-12-07',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Wymiana opon'),500.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Anna' AND Nazwisko='Kowalska' AND Kontakt='anna.k@example.com'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Anna' AND Nazwisko='Kowalska' AND Kontakt='anna.k@example.com') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wymiana opon')),
 '1HGCM82633A004031'),

('2025-12-03','2025-12-02',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Wymiana klocków hamulcowych'),450.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Pawe³' AND Nazwisko='Wiœniewski' AND Kontakt='+48 500 222 333'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Pawe³' AND Nazwisko='Wiœniewski' AND Kontakt='+48 500 222 333') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='cykliczny przeglad')),
 '1HGCM82633A004022'),

('2025-12-09','2025-12-08',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Serwis klimatyzacji'),300.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Pawe³' AND Nazwisko='Wiœniewski' AND Kontakt='+48 500 222 333'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Pawe³' AND Nazwisko='Wiœniewski' AND Kontakt='+48 500 222 333') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wnetrze')),
 '1HGCM82633A004022'),

('2025-12-04','2025-12-03',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Mycie i konserwacja'),300.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Katarzyna' AND Nazwisko='Zieliñska' AND Kontakt='k.zielinska@example.com'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Katarzyna' AND Nazwisko='Zieliñska' AND Kontakt='k.zielinska@example.com') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wnetrze')),
 '1HGCM82633A004034'),

('2025-12-10','2025-12-09',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Przegl¹d okresowy'),1500.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Katarzyna' AND Nazwisko='Zieliñska' AND Kontakt='k.zielinska@example.com'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Katarzyna' AND Nazwisko='Zieliñska' AND Kontakt='k.zielinska@example.com') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='cykliczny przeglad')),
 '1HGCM82633A004006'),

('2025-12-05','2025-12-04',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Diagnostyka komputerowa'),1500.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Marek' AND Nazwisko='Nowak' AND Kontakt='+48 500 333 444'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Marek' AND Nazwisko='Nowak' AND Kontakt='+48 500 333 444') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='systemy elektroniczne')),
 '1HGCM82633A004006'),

('2025-12-12','2025-12-11',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Naprawa silnika'),400.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Marek' AND Nazwisko='Nowak' AND Kontakt='+48 500 333 444'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Marek' AND Nazwisko='Nowak' AND Kontakt='+48 500 333 444') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik')),
 '1HGCM82633A004006'),

('2025-12-06','2025-12-05',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Naprawa uk³adu wydechowego'),400.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Ewelina' AND Nazwisko='Kamiñska' AND Kontakt='ewelina.k@example.com'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Ewelina' AND Nazwisko='Kamiñska' AND Kontakt='ewelina.k@example.com') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik')),
 '1HGCM82633A004038'),

('2025-12-13','2025-12-12',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Naprawa silnika'),500.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Ewelina' AND Nazwisko='Kamiñska' AND Kontakt='ewelina.k@example.com'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Ewelina' AND Nazwisko='Kamiñska' AND Kontakt='ewelina.k@example.com') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik')),
 '1HGCM82633A004038'),

('2025-12-07','2025-12-06',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Regeneracja turbosprê¿arki'),2000.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Piotr' AND Nazwisko='Kaczmarek' AND Kontakt='piotr.k@example.com'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Piotr' AND Nazwisko='Kaczmarek' AND Kontakt='piotr.k@example.com') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik')),
 '1HGCM82633A004039'),

('2025-12-14','2025-12-13',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Wymiana opon'),350.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Piotr' AND Nazwisko='Kaczmarek' AND Kontakt='piotr.k@example.com'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Piotr' AND Nazwisko='Kaczmarek' AND Kontakt='piotr.k@example.com') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wymiana opon')),
 '1HGCM82633A004039'),

('2025-12-08','2025-12-07',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Wymiana opon'),500.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Monika' AND Nazwisko='Baran' AND Kontakt='+48 500 444 555'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Monika' AND Nazwisko='Baran' AND Kontakt='+48 500 444 555') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wymiana opon')),
 '1HGCM82633A004040'),

('2025-12-15','2025-12-14',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Naprawa uk³adu wydechowego'),600.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Monika' AND Nazwisko='Baran' AND Kontakt='+48 500 444 555'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Monika' AND Nazwisko='Baran' AND Kontakt='+48 500 444 555') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik')),
 '1HGCM82633A004040'),

('2025-12-09','2025-12-08',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Mycie i konserwacja'),250.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Ewa' AND Nazwisko='Wojciechowska' AND Kontakt='+48 500 555 666'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Ewa' AND Nazwisko='Wojciechowska' AND Kontakt='+48 500 555 666') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wnetrze')),
 '1HGCM82633A004010'),

('2025-12-16','2025-12-15',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Wymiana akumulatora'),300.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Ewa' AND Nazwisko='Wojciechowska' AND Kontakt='+48 500 555 666'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Ewa' AND Nazwisko='Wojciechowska' AND Kontakt='+48 500 555 666') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='systemy elektroniczne')),
 '1HGCM82633A004010'),
 
('2025-12-10','2025-12-09',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Naprawa uk³adu wydechowego'),1800.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Jan' AND Nazwisko='Mazur' AND Kontakt='jan.mazur@example.com'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Jan' AND Nazwisko='Mazur' AND Kontakt='jan.mazur@example.com') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='silnik')),
 '1HGCM82633A004026'),

('2025-12-17','2025-12-16',(SELECT Id_typu_serwisu FROM Typ_Serwisu WHERE Nazwa_typu='Wymiana opon'),500.00,
 (SELECT Id_klienta FROM Klient WHERE Imie='Jan' AND Nazwisko='Mazur' AND Kontakt='jan.mazur@example.com'),
 (SELECT TOP 1 Id_pracownika FROM Pracownik_Serwisu WHERE Id_salonu=(SELECT Id_salonu FROM Klient WHERE Imie='Jan' AND Nazwisko='Mazur' AND Kontakt='jan.mazur@example.com') AND Id_specjalizacji=(SELECT Id_specjalizacji FROM Specjalizacja_Pracownika WHERE Nazwa_specjalizacji='wymiana opon')),
 '1HGCM82633A004026');



INSERT INTO Transakcja (Data_sprzedazy, Cena_koncowa, Id_formy_platnosci, Sposob_finansowania, Id_statusu_transakcji, Id_klienta, Id_sprzedawcy)
VALUES
-- Jan Nowicki, Warszawa.
('2025-01-12', 128900.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='przelew'), 'gotowka', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Jan' AND Nazwisko='Nowicki' AND Kontakt='+48 500 111 222'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Jan' AND Nazwisko='Nowicki' AND Kontakt='+48 500 111 222')),

-- Anna Kowalska, Warszawa.
('2025-02-03', 85900.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='przelew'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Anna' AND Nazwisko='Kowalska' AND Kontakt='anna.k@example.com'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Anna' AND Nazwisko='Kowalska' AND Kontakt='anna.k@example.com')),

-- Pawe³ Wiœniewski, Kraków.
('2025-03-05', 105000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='gotowka'), 'gotowka', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Pawe³' AND Nazwisko='Wiœniewski' AND Kontakt='+48 500 222 333'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Pawe³' AND Nazwisko='Wiœniewski' AND Kontakt='+48 500 222 333')),

-- Katarzyna Zieliñska, Kraków.
('2025-04-01', 139000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='karta'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Katarzyna' AND Nazwisko='Zieliñska' AND Kontakt='k.zielinska@example.com'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Katarzyna' AND Nazwisko='Zieliñska' AND Kontakt='k.zielinska@example.com')),

-- Marek Nowak, Poznañ.
('2025-05-10', 92000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='przelew'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Marek' AND Nazwisko='Nowak' AND Kontakt='+48 500 333 444'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Marek' AND Nazwisko='Nowak' AND Kontakt='+48 500 333 444')),

-- Ewelina Kamiñska, Poznañ.
('2025-06-15', 97000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='przelew'), 'gotowka', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Ewelina' AND Nazwisko='Kamiñska' AND Kontakt='ewelina.k@example.com'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Ewelina' AND Nazwisko='Kamiñska' AND Kontakt='ewelina.k@example.com')),

-- Piotr Kaczmarek, Gdañsk.
('2025-07-20', 112000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='leasing'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Piotr' AND Nazwisko='Kaczmarek' AND Kontakt='piotr.k@example.com'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Piotr' AND Nazwisko='Kaczmarek' AND Kontakt='piotr.k@example.com')),

-- Monika Baran, Gdañsk.
('2025-08-05', 89000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='leasing'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Monika' AND Nazwisko='Baran' AND Kontakt='+48 500 444 555'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Monika' AND Nazwisko='Baran' AND Kontakt='+48 500 444 555')),

-- Ewa Wojciechowska, Wroc³aw.
('2025-09-10', 95000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='karta'), 'gotowka', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Ewa' AND Nazwisko='Wojciechowska' AND Kontakt='+48 500 555 666'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Ewa' AND Nazwisko='Wojciechowska' AND Kontakt='+48 500 555 666')),

-- Jan Mazur, £ódŸ.
('2025-10-01', 125000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='leasing'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Jan' AND Nazwisko='Mazur' AND Kontakt='jan.mazur@example.com'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Jan' AND Nazwisko='Mazur' AND Kontakt='jan.mazur@example.com')),

-- Natalia Domañska, Warszawa.
('2025-12-20', 135000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='leasing'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Natalia' AND Nazwisko='Domañska' AND Kontakt='+48 500 321 444'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Natalia' AND Nazwisko='Domañska' AND Kontakt='+48 500 321 444')),

-- Micha³ Nowak, Warszawa.
('2025-12-22', 95000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='karta'), 'gotowka', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Micha³' AND Nazwisko='Nowak' AND Kontakt='+48 500 111 333'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Micha³' AND Nazwisko='Nowak' AND Kontakt='+48 500 111 333')),

--Karolina Wiœniewska, Warszawa.
('2025-12-23', 210000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='inne'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Karolina' AND Nazwisko='Wiœniewska' AND Kontakt='karolina.w@example.com'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Karolina' AND Nazwisko='Wiœniewska' AND Kontakt='karolina.w@example.com')),

--Piotr Kowalczyk, Kraków.
('2025-12-24', 120000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='przelew'), 'gotowka', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Piotr' AND Nazwisko='Kowalczyk' AND Kontakt='+48 500 222 444'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Piotr' AND Nazwisko='Kowalczyk' AND Kontakt='+48 500 222 444')),

--Agnieszka Zieliñska, Kraków.
('2025-12-25', 245000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='leasing'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Agnieszka' AND Nazwisko='Zieliñska' AND Kontakt='agnieszka.z@example.com'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Agnieszka' AND Nazwisko='Zieliñska' AND Kontakt='agnieszka.z@example.com')),

--Adam Jankowski, Rzeszów.
('2025-12-26', 140000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='karta'), 'gotowka', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Adam' AND Nazwisko='Jankowski' AND Kontakt='+48 500 888 999'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Adam' AND Nazwisko='Jankowski' AND Kontakt='+48 500 888 999')),

--Joanna Borkowska, Katowice.
('2025-12-27', 132000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='inne'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Joanna' AND Nazwisko='Borkowska' AND Kontakt='+48 500 999 111'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Joanna' AND Nazwisko='Borkowska' AND Kontakt='+48 500 999 111')),

--£ukasz Sadowski, Katowice.
('2025-12-28', 250000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='przelew'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zaplanowana'),
 (SELECT Id_klienta FROM Klient WHERE Imie='£ukasz' AND Nazwisko='Sadowski' AND Kontakt='luk.sad@example.com'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='£ukasz' AND Nazwisko='Sadowski' AND Kontakt='luk.sad@example.com')),

--Patryk Zawadzki, Katowice.
('2025-12-29', 155000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='przelew'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zaplanowana'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Patryk' AND Nazwisko='Zawadzki' AND Kontakt='+48 500 999 222'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Patryk' AND Nazwisko='Zawadzki' AND Kontakt='+48 500 999 222')),

--Magdalena Jankowska, Lublin.
('2025-12-30', 310000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='przelew'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='anulowana'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Magdalena' AND Nazwisko='Jankowska' AND Kontakt='magda.j@example.com'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Magdalena' AND Nazwisko='Jankowska' AND Kontakt='magda.j@example.com')),

--Magdalena Jankowska, Lublin.
('2025-12-31', 310000.00, (SELECT Id_formy_platnosci FROM Forma_Platnosci WHERE Nazwa_formy='leasing'), 'leasing', (SELECT Id_statusu_transakcji FROM Status_Transakcji WHERE Nazwa_statusu='zakonczona'),
 (SELECT Id_klienta FROM Klient WHERE Imie='Magdalena' AND Nazwisko='Jankowska' AND Kontakt='magda.j@example.com'),
 (SELECT Id_sprzedawcy FROM Klient WHERE Imie='Magdalena' AND Nazwisko='Jankowska' AND Kontakt='magda.j@example.com'));



INSERT INTO Transakcja_Samochod (Id_transakcji, VIN)
VALUES
-- Jan Nowicki, Warszawa.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-01-12' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Jan' AND Nazwisko='Nowicki' AND Kontakt='+48 500 111 222')),
    '1HGCM82633A004002'
),

-- Anna Kowalska, Warszawa.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-02-03' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Anna' AND Nazwisko='Kowalska' AND Kontakt='anna.k@example.com')),
    '1HGCM82633A004031'
),

-- Pawe³ Wiœniewski, Kraków.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-03-05' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Pawe³' AND Nazwisko='Wiœniewski' AND Kontakt='+48 500 222 333')),
    '1HGCM82633A004022'
),

-- Katarzyna Zieliñska, Kraków.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-04-01' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Katarzyna' AND Nazwisko='Zieliñska' AND Kontakt='k.zielinska@example.com')),
    '1HGCM82633A004034'
),

-- Marek Nowak, Poznañ.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-05-10' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Marek' AND Nazwisko='Nowak' AND Kontakt='+48 500 333 444')),
    '1HGCM82633A004006'
),

-- Ewelina Kamiñska, Poznañ.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-06-15' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Ewelina' AND Nazwisko='Kamiñska' AND Kontakt='ewelina.k@example.com')),
    '1HGCM82633A004038'
),

-- Piotr Kaczmarek, Gdañsk.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-07-20' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Piotr' AND Nazwisko='Kaczmarek' AND Kontakt='piotr.k@example.com')),
    '1HGCM82633A004039'
),

-- Monika Baran, Gdañsk.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-08-05' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Monika' AND Nazwisko='Baran' AND Kontakt='+48 500 444 555')),
    '1HGCM82633A004040'
),

-- Ewa Wojciechowska, Wroc³aw.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-09-10' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Ewa' AND Nazwisko='Wojciechowska' AND Kontakt='+48 500 555 666')),
    '1HGCM82633A004010'
),

-- Jan Mazur, £ódŸ.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-10-01' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Jan' AND Nazwisko='Mazur' AND Kontakt='jan.mazur@example.com')),
    '1HGCM82633A004026'
),
-- Natalia Domañska, Warszawa.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-12-20' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Natalia' AND Nazwisko='Domañska' AND Kontakt='+48 500 321 444')),
    '1HGCM82633A004045'
),
    --Micha³ Nowak, Warszawa.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-12-22' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Micha³' AND Nazwisko='Nowak' AND Kontakt='+48 500 111 333')),
    '1HGCM82633A004032'
),
    --Karolina Wiœniewska, Warszawa.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-12-23' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Karolina' AND Nazwisko='Wiœniewska' AND Kontakt='karolina.w@example.com')),
    '1HGCM82633A004033'
),
    --Piotr Kowalczyk, Kraków.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-12-24' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Piotr' AND Nazwisko='Kowalczyk' AND Kontakt='+48 500 222 444')),
    '1HGCM82633A004035'
),
    --Agnieszka Zieliñska, Kraków.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-12-25' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Agnieszka' AND Nazwisko='Zieliñska' AND Kontakt='agnieszka.z@example.com')),
    '1HGCM82633A004036'
),
    --Agnieszka Zieliñska, Kraków.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-12-25' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Agnieszka' AND Nazwisko='Zieliñska' AND Kontakt='agnieszka.z@example.com')),
    '1HGCM82633A004037'
),
    --Adam Jankowski, Rzeszów
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-12-26' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Adam' AND Nazwisko='Jankowski' AND Kontakt='+48 500 888 999')),
    '1HGCM82633A004017'
),
    --Joanna Borkowska, Katowice.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-12-27' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Joanna' AND Nazwisko='Borkowska' AND Kontakt='+48 500 999 111')),
    '1HGCM82633A004042'
),
    --£ukasz Sadowski, Katowice.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-12-28' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='£ukasz' AND Nazwisko='Sadowski' AND Kontakt='luk.sad@example.com')),
    '1HGCM82633A004043'
),
    --Patryk Zawadzki, Katowice.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-12-29' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Patryk' AND Nazwisko='Zawadzki' AND Kontakt='+48 500 999 222')),
    '1HGCM82633A004044'
),
    --Magdalena Jankowska, Lublin.
(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-12-30' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Magdalena' AND Nazwisko='Jankowska' AND Kontakt='magda.j@example.com')),
    '1HGCM82633A004041'
),

(
    (SELECT Id_transakcji 
     FROM Transakcja 
     WHERE Data_sprzedazy = '2025-12-31' 
       AND Id_klienta = (SELECT Id_klienta FROM Klient WHERE Imie='Magdalena' AND Nazwisko='Jankowska' AND Kontakt='magda.j@example.com')),
    '1HGCM82633A004041'
);