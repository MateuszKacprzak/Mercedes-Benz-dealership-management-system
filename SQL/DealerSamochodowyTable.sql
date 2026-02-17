CREATE TABLE Typ_Klienta (
    Id_typu_klienta INT IDENTITY(1,1) PRIMARY KEY,
    Nazwa_typu NVARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Specjalizacja_Pracownika (
    Id_specjalizacji INT IDENTITY(1,1) PRIMARY KEY,
    Nazwa_specjalizacji NVARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Typ_Modelu (
    Id_typu_modelu INT IDENTITY(1,1) PRIMARY KEY,
    Nazwa_typu NVARCHAR(10) NOT NULL UNIQUE
);

CREATE TABLE Status_Samochodu (
    Id_statusu_samochodu INT IDENTITY(1,1) PRIMARY KEY,
    Nazwa_statusu NVARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Status_Jazdy_Probnej (
    Id_statusu_jazdy INT IDENTITY(1,1) PRIMARY KEY,
    Nazwa_statusu NVARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Forma_Platnosci (
    Id_formy_platnosci INT IDENTITY(1,1) PRIMARY KEY,
    Nazwa_formy NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Status_Transakcji (
    Id_statusu_transakcji INT IDENTITY(1,1) PRIMARY KEY,
    Nazwa_statusu NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Typ_Serwisu (
    Id_typu_serwisu INT IDENTITY(1,1) PRIMARY KEY,
    Nazwa_typu NVARCHAR(50) NOT NULL UNIQUE
);



CREATE TABLE Salon (
	Id_salonu INT IDENTITY(1,1) PRIMARY KEY,
	Miasto NVARCHAR(50) NOT NULL,
	Ulica NVARCHAR(50) NOT NULL,
	Nr_ulicy INT NOT NULL,
	Kraj NVARCHAR(50) NOT NULL,

	CHECK (LEN(Miasto) BETWEEN 2 AND 50 AND Miasto NOT LIKE N'%[^A-Za-z0-9¥ÆÊ£ÑÓŒ¯¹æê³ñóœŸ¿ -]%'), --w bazie danych znajduja sie tylko salony zlokalizowane w Polsce
	CHECK (LEN(Ulica) BETWEEN 2 AND 50 AND Ulica NOT LIKE N'%[^A-Za-z0-9¥ÆÊ£ÑÓŒ¯¹æê³ñóœŸ¿ -]%'),   --zatem w CHECK uwzgledniam tylko polskie znaki jednak NVARCHAR pozwala na korzystanie z roznych znakow diakrytycznych
	CHECK (LEN(Kraj) BETWEEN 2 AND 50 AND Kraj NOT LIKE N'%[^A-Za-z0-9¥ÆÊ£ÑÓŒ¯¹æê³ñóœŸ¿ -]%')
);

CREATE TABLE Sprzedawca (
	Id_sprzedawcy INT IDENTITY(1,1) PRIMARY KEY,
	Imie NVARCHAR(30) NOT NULL,
	Nazwisko NVARCHAR(30) NOT NULL,
	Lata_doswiadczenia INT NOT NULL,
	Kontakt NVARCHAR(100) NOT NULL,
	Czy_pracuje BIT NOT NULL,

	CHECK (Imie LIKE N'[A-Z¥ÆÊ£ÑÓŒ¯]%' AND Imie NOT LIKE N'%[^A-Za-z¥ÆÊ£ÑÓŒ¯¹æê³ñóœŸ¿-]%' AND LEN(Imie) BETWEEN 2 AND 30),
	CHECK (Nazwisko LIKE N'[A-Z¥ÆÊ£ÑÓŒ¯]%' AND Nazwisko NOT LIKE N'%[^A-Za-z¥ÆÊ£ÑÓŒ¯¹æê³ñóœŸ¿-]%' AND LEN(Nazwisko) BETWEEN 2 AND 30),
	CHECK (
		Kontakt LIKE N'+[0-9][0-9] [0-9][0-9][0-9] [0-9][0-9][0-9] [0-9][0-9][0-9]'
		OR
		Kontakt LIKE N'%_@__%.__%'
		),
	Id_salonu INT NOT NULL,
	CONSTRAINT FK_Sprzedawca_Salon FOREIGN KEY (Id_salonu) REFERENCES Salon(Id_salonu)
);

CREATE TABLE Klient (
	Id_klienta INT IDENTITY(1,1) PRIMARY KEY,
	Imie NVARCHAR(30) NOT NULL,
	Nazwisko NVARCHAR(30) NOT NULL,
	Id_typu_klienta INT NOT NULL,
    CONSTRAINT FK_Klient_Typ_Klienta FOREIGN KEY (Id_typu_klienta) REFERENCES Typ_Klienta(Id_typu_klienta),
	Kontakt NVARCHAR(100) NOT NULL,
	Dod_informacje NVARCHAR(500),
	Miasto NVARCHAR(50) NOT NULL,

	CHECK (Imie LIKE N'[A-Z¥ÆÊ£ÑÓŒ¯]%' AND Imie NOT LIKE N'%[^A-Za-z¥ÆÊ£ÑÓŒ¯¹æê³ñóœŸ¿-]%' AND LEN(Imie) BETWEEN 2 AND 30),
	CHECK (Nazwisko LIKE N'[A-Z¥ÆÊ£ÑÓŒ¯]%' AND Nazwisko NOT LIKE N'%[^A-Za-z¥ÆÊ£ÑÓŒ¯¹æê³ñóœŸ¿-]%' AND LEN(Nazwisko) BETWEEN 2 AND 30),
	CHECK (
		Kontakt LIKE N'+[0-9][0-9] [0-9][0-9][0-9] [0-9][0-9][0-9] [0-9][0-9][0-9]'
		OR
		Kontakt LIKE N'%_@__%.__%'
		),
	CHECK (LEN(Miasto) BETWEEN 2 AND 50 AND Miasto NOT LIKE N'%[^A-Za-z0-9¥ÆÊ£ÑÓŒ¯¹æê³ñóœŸ¿ -]%'),
	Id_sprzedawcy INT NOT NULL,
	CONSTRAINT FK_Klient_Sprzedawca FOREIGN KEY (Id_sprzedawcy) REFERENCES Sprzedawca(Id_sprzedawcy)
);

CREATE TABLE Pracownik_Serwisu (
	Id_pracownika INT IDENTITY(1,1) PRIMARY KEY,
	Nazwisko NVARCHAR(30) NOT NULL,
	Id_specjalizacji INT NOT NULL,
    CONSTRAINT FK_Pracownik_Specjalizacja FOREIGN KEY (Id_specjalizacji) REFERENCES Specjalizacja_Pracownika(Id_specjalizacji),
	Czy_pracuje BIT NOT NULL,

	CHECK (Nazwisko LIKE N'[A-Z¥ÆÊ£ÑÓŒ¯]%' AND Nazwisko NOT LIKE N'%[^A-Za-z¥ÆÊ£ÑÓŒ¯¹æê³ñóœŸ¿-]%' AND LEN(Nazwisko) BETWEEN 2 AND 30),
	Id_salonu INT NOT NULL,
	CONSTRAINT FK_Pracownik_Serwisu_Salon FOREIGN KEY (Id_salonu) REFERENCES Salon(Id_salonu)
);

CREATE TABLE Modele (
	Id_modelu INT IDENTITY(1,1) PRIMARY KEY,
	Id_typu_modelu INT NOT NULL,
    CONSTRAINT FK_Modele_Typ_Modelu FOREIGN KEY (Id_typu_modelu) REFERENCES Typ_Modelu(Id_typu_modelu),
	Nazwa NVARCHAR(20) NOT NULL,

	CHECK (LEN(Nazwa) BETWEEN 1 AND 20)
);

CREATE TABLE Konfiguracja (
	Id_konfiguracji INT IDENTITY(1,1) PRIMARY KEY,
	Silnik NVARCHAR(50) NOT NULL,
	Kola NVARCHAR(50) NOT NULL,
	Fotele NVARCHAR(50) NOT NULL,
	Cena DECIMAL(10,2) NOT NULL,
	Nazwa NVARCHAR(50) NOT NULL,

	CHECK (LEN(Silnik) BETWEEN 3 AND 50),
	CHECK (LEN(Kola) BETWEEN 3 AND 50),
	CHECK (LEN(Fotele) BETWEEN 3 AND 50),
	CHECK (Cena > 0),
	CHECK (LEN(Nazwa) BETWEEN 1 AND 50),

	Id_modelu INT NOT NULL,
    CONSTRAINT FK_Konfiguracja_Modele FOREIGN KEY (Id_modelu) REFERENCES Modele(Id_modelu)
);

CREATE TABLE Samochod (
	VIN NVARCHAR(17) PRIMARY KEY,
	Rocznik INT NOT NULL,
	Kolor NVARCHAR(30) NOT NULL,
	Id_statusu_samochodu INT NOT NULL,
    CONSTRAINT FK_Samochod_Status_Samochodu FOREIGN KEY (Id_statusu_samochodu) REFERENCES Status_Samochodu(Id_statusu_samochodu),
	Czy_uzywany BIT NOT NULL,
	Przebieg INT NOT NULL,
	Data_ostatniego_przegladu DATE NOT NULL,

	CHECK (LEN(VIN) = 17 AND VIN NOT LIKE N'%[IOQ]%'),		--VIN nie zawiera liter I O Q
	CHECK (Rocznik BETWEEN 1950 AND YEAR(GETDATE()) + 1),	--mozna planowac zakupic samochod z wyprzedzeniem
	CHECK (Przebieg BETWEEN 0 AND 1000000),

	Id_salonu INT NOT NULL,
	CONSTRAINT FK_Samochod_Salon FOREIGN KEY (Id_salonu) REFERENCES Salon(Id_salonu),

	Id_konfiguracji INT NOT NULL,
	CONSTRAINT FK_Samochod_Konfiguracja FOREIGN KEY (Id_konfiguracji) REFERENCES Konfiguracja(Id_konfiguracji)
);

CREATE TABLE Jazda_Probna (
	Id_jazdy INT IDENTITY(1,1) PRIMARY KEY,
	Czas_poczatkowy TIME NOT NULL,
	Czas_koncowy TIME NOT NULL,
	Id_statusu_jazdy INT NOT NULL,
    CONSTRAINT FK_Jazda_Status_Jazdy FOREIGN KEY (Id_statusu_jazdy) REFERENCES Status_Jazdy_Probnej(Id_statusu_jazdy),
	Data DATE NOT NULL,

	CHECK (Czas_koncowy > Czas_poczatkowy),

	Id_klienta INT NOT NULL,
	CONSTRAINT FK_Jazda_Klient FOREIGN KEY (Id_klienta) REFERENCES Klient(Id_klienta),

	Id_sprzedawcy INT NOT NULL,
	CONSTRAINT FK_Jazda_Sprzedawca FOREIGN KEY (Id_sprzedawcy) REFERENCES Sprzedawca(Id_sprzedawcy),

	VIN NVARCHAR(17) NOT NULL,
	CONSTRAINT FK_Jazda_Samochod 
		FOREIGN KEY (VIN) 
		REFERENCES Samochod(VIN)
		ON UPDATE CASCADE
		ON DELETE CASCADE
);

CREATE TABLE Serwis (
	Id_serwisu INT IDENTITY(1,1) PRIMARY KEY,
	Data_wykonania DATE NOT NULL,
	Data_planowana DATE NOT NULL,
	Id_typu_serwisu INT NOT NULL,
    CONSTRAINT FK_Serwis_Typ_Serwisu FOREIGN KEY (Id_typu_serwisu) REFERENCES Typ_Serwisu(Id_typu_serwisu),
	Koszt DECIMAL(10,2) NOT NULL,

	CHECK (Koszt > 0),

	Id_klienta INT NOT NULL,
	CONSTRAINT FK_Serwis_Klient FOREIGN KEY (Id_klienta) REFERENCES Klient(Id_klienta),

	Id_pracownika INT NOT NULL,
	CONSTRAINT FK_Serwis_Pracownik_Serwisu FOREIGN KEY (Id_pracownika) REFERENCES Pracownik_Serwisu(Id_pracownika),

	VIN NVARCHAR(17) NOT NULL,
	CONSTRAINT FK_Serwis_Samochod 
		FOREIGN KEY (VIN) 
		REFERENCES Samochod(VIN)
		ON UPDATE CASCADE
		ON DELETE CASCADE
);

CREATE TABLE Transakcja (
	Id_transakcji INT IDENTITY(1,1) PRIMARY KEY,
	Data_sprzedazy DATE NOT NULL,
	Cena_koncowa DECIMAL(10,2) NOT NULL,
	Id_formy_platnosci INT NOT NULL,
    CONSTRAINT FK_Transakcja_Forma_Platnosci FOREIGN KEY (Id_formy_platnosci) REFERENCES Forma_Platnosci(Id_formy_platnosci),
	Sposob_finansowania NVARCHAR(50) NOT NULL,
	Id_statusu_transakcji INT NOT NULL,
    CONSTRAINT FK_Transakcja_Status_Transakcji FOREIGN KEY (Id_statusu_transakcji) REFERENCES Status_Transakcji(Id_statusu_transakcji),

	CHECK (Cena_koncowa > 0),
	CHECK (LEN(Sposob_finansowania) BETWEEN 3 AND 50),

	Id_klienta INT NOT NULL,
	CONSTRAINT FK_Transakcja_Klient FOREIGN KEY (Id_klienta) REFERENCES Klient(Id_klienta),

	Id_sprzedawcy INT NOT NULL,
	CONSTRAINT FK_Transakcja_Sprzedawca FOREIGN KEY (Id_sprzedawcy) REFERENCES Sprzedawca(Id_sprzedawcy)
);

CREATE TABLE Transakcja_Samochod (		--na potrzeby projektu zakladam ze samochod moze brac udzial w wielu transakcjach, nie zostalo to jednak uwzglednione w schemacie ERD i opisie bazy danych
										--np klient A kupuje samochod a nastepnie wystawia go w tym samym salonie gdzie moze kupic go klient B
	Id_transakcji INT NOT NULL,
	VIN NVARCHAR(17) NOT NULL,

	CONSTRAINT PK_Transakcja_Samochod PRIMARY KEY (Id_transakcji, VIN),
	CONSTRAINT FK_TS_Transakcja FOREIGN KEY (Id_transakcji) REFERENCES Transakcja(Id_transakcji),
	CONSTRAINT FK_TS_Samochod 
		FOREIGN KEY (VIN) 
		REFERENCES Samochod(VIN)
		ON UPDATE CASCADE
		ON DELETE CASCADE
);