--Stra¿nik Spójnoœci

--1. Pewien bogaty klient pyta sie pracownika serwisu ile kosztuje zaplanowana wymiana ³ancucha rozrz¹du w jego Mercedes AMG-C63s 2022 z silnikiem W206 (klient zna swoj id klienta).
--"Wyœwietl koszt Serwisu przypisanego do Klienta o ID 700012, typu "Wymiana ³ancucha rozrz¹du" dla Samochodu rocznika 2022  o Konfiguracji z silnikiem W206 o modelu AMG-C63s"

--Pytanie dostosowane do mojej bazy: "Wyswietl koszt serwisu typu "Naprawa silnika" dla klientki o danych kontaktowych "ewelina.k@example.com" 
--dla modelu samochodu "AMG GT" z rrocznika 2023 w konfiguracji z silnikiem "4.0 V8 530KM" oraz kolami "21 cali AMG"."
CREATE VIEW Widok_Serwisowy_Klienta AS          --widok
SELECT 
    s.Koszt,
    k.Kontakt,
    ts.Nazwa_typu,
    sa.Rocznik,
    ko.Silnik,
    ko.Kola,
    m.Nazwa
FROM Serwis s
JOIN Typ_Serwisu ts 
    ON s.Id_typu_serwisu = ts.Id_typu_serwisu       --zlaczenie
JOIN Klient k 
    ON s.Id_klienta = k.Id_klienta
JOIN Samochod sa 
    ON s.VIN = sa.VIN
JOIN Konfiguracja ko 
    ON sa.Id_konfiguracji = ko.Id_konfiguracji
JOIN Modele m 
    ON ko.Id_modelu = m.Id_modelu;
GO

SELECT Koszt
FROM Widok_Serwisowy_Klienta
WHERE Kontakt = 'ewelina.k@example.com'
  AND Nazwa_typu = 'Naprawa silnika'
  AND Rocznik = 2023
  AND Silnik = '4.0 V8 530KM'
  AND Kola = '21 cali AMG'
  AND Nazwa = 'AMG GT';


--2. W ramach kampanii sprzeda¿owej salonu 12 przyznana jest nagroda dla pracownika, który sprzeda³ najwiêksz¹ iloœæ samochodów Mercedes E300de w przeci¹gu minionego roku.
--"Wyœwietl imiê, nazwisko i id_sprzedawcy dla Sprzedawcy pracuj¹cego w Salonie o id 12 z najwiêksz¹ iloœci¹ Transakcji, których data sprzeda¿y mieœci siê w przedziale <2025-01-01; 2025-12-31>, gdzie sprzedany Samochód jest Modelu E300de.
--Pytanie dostosowane do mojej bazy: "Wyswietl imie, nazwisko oraz ID sprzedawcy dla Sprzedawcy pracujacego w Salonie w Warszawie przy ul. Marszalkowskiej 10,
--ktory w okresie <2025-01-01; 2025-12-31> sprzedal najwieksza liczbe samochodow typu SUV."
SELECT TOP 1
    sp.Imie,
    sp.Nazwisko,
    sp.Id_sprzedawcy,
    COUNT(t.Id_transakcji) AS Liczba_Sprzedanych_SUVow          --funkcja agregujaca
FROM Sprzedawca sp
JOIN Salon s                                                    --zlaczenie
    ON sp.Id_salonu = s.Id_salonu
JOIN Transakcja t 
    ON sp.Id_sprzedawcy = t.Id_sprzedawcy
JOIN Transakcja_Samochod ts 
    ON t.Id_transakcji = ts.Id_transakcji
JOIN Samochod sa 
    ON ts.VIN = sa.VIN
JOIN Konfiguracja k 
    ON sa.Id_konfiguracji = k.Id_konfiguracji
JOIN Modele m 
    ON k.Id_modelu = m.Id_modelu
JOIN Typ_Modelu tm
    ON m.Id_typu_modelu = tm.Id_typu_modelu
WHERE s.Miasto = 'Warszawa'
  AND s.Ulica = 'Marsza³kowska'
  AND s.Nr_ulicy = 10
  AND s.Kraj = 'Polska'
  AND t.Data_sprzedazy BETWEEN '2025-01-01' AND '2025-12-31'
  AND tm.Nazwa_typu = 'SUV'
GROUP BY                                                        --grupowanie
    sp.Imie,
    sp.Nazwisko,
    sp.Id_sprzedawcy
ORDER BY                                                        --porzadkowanie
    Liczba_Sprzedanych_SUVow DESC;


--3. Sprzedawca z podejrzeniem, ¿e klient nie jest powa¿ny w kwestii zakupu ¿adnego auta sprawdza ile razy mia³ on jazdê próbn¹ i ile samochodów kupi³.
--"Wyœwietl iloœæ Jazd Próbnych i iloœæ Transakcji dla Klienta o ID 676767, które odby³y siê w latach 2020-2025"
--Pytanie dostosowane do mojej bazy: "Wyœwietl iloœæ Jazd Próbnych i iloœæ Transakcji dla Klienta o danych
--kontaktowych '+48 500 111 222' oraz imieniu Jan i nazwisku Nowicki, które odby³y siê w latach 2020-2025"
SELECT 
    k.Imie, 
    k.Nazwisko, 
    k.Kontakt,
    (SELECT COUNT(*)            --podzapytanie, funkcja agregujaca
     FROM Jazda_Probna jp 
     WHERE jp.Id_klienta = k.Id_klienta 
       AND YEAR(jp.Data) BETWEEN 2020 AND 2025) AS Ilosc_Jazd_Probnych,
    (SELECT COUNT(*) 
     FROM Transakcja t 
     WHERE t.Id_klienta = k.Id_klienta 
       AND YEAR(t.Data_sprzedazy) BETWEEN 2020 AND 2025) AS Ilosc_Transakcji
FROM Klient k
WHERE k.Kontakt = '+48 500 111 222'
  AND k.Imie = 'Jan'
  AND k.Nazwisko = 'Nowicki';

--Badacz Struktur

--4. Klient chce zakupiæ samochód I potrzebuje dok³adnych informacji na temat ceny oraz jego typu.
--Wyœwietl liste samochodów z rocznika nie wyprzedzaj¹cego 2010 roku, nie przekraczaj¹cych ceny 20000, nie bêd¹cych na liœcie zarezerwowanych.
--Pytanie dostosowane do mojej bazy: "Wyswietl nr VIN oraz nazwe konfiguracji dla samochodu z rocznika conajmniej 2020 roku 
--o cenie nieprzekraczajaca 650 000 pln oraz w kolorze czarnym dostepnych w salonie w Warszawie ze statusem dostepny."
SELECT 
    sa.VIN, 
    k.Nazwa AS Nazwa_Konfiguracji
FROM Samochod sa
JOIN Konfiguracja k 
    ON sa.Id_konfiguracji = k.Id_konfiguracji
JOIN Salon s 
    ON sa.Id_salonu = s.Id_salonu
JOIN Status_Samochodu ss 
    ON sa.Id_statusu_samochodu = ss.Id_statusu_samochodu
WHERE sa.Rocznik >= 2020
  AND k.Cena <= 650000
  AND sa.Kolor = 'Czarny'
  AND s.Miasto = 'Warszawa'
  AND ss.Nazwa_statusu = 'dostepny';


--5. W³aœciciel na koniec roku potrzebujê informacji o zyskach I stratach z jego sprzeda¿y.
--Wyœwietl listê wszystkich transakcji z roku 2025 segreguj¹c od najwy¿syzch do najni¿szych zysków, na koñcu podaj¹c informacjê o zsumowanym zysku z nich wszystkich.
--Pytanie dostosowane do mojej bazy: "Wyswietl ID transakcji, date sprzedazy, nazwe modelu, cene katalogowa oraz kwote sprzedazy
--dla transakcji zawartych w 2025 roku oraz oblicz marze z nich i okresl czy byl rabat czy nie. 
--Wyswietl takze calkowity bilans przychodow rocznych."

SELECT 
    t.Id_transakcji,
    t.Data_sprzedazy,
    m.Nazwa AS Model,
    k.Cena AS Cena_Katalogowa,
    t.Cena_koncowa AS Kwota_Sprzedazy,
    (t.Cena_koncowa - k.Cena) AS Roznica,
    CASE 
        WHEN t.Cena_koncowa > k.Cena THEN 'Sprzedano powy¿ej ceny katalogowej'
        WHEN t.Cena_koncowa = k.Cena THEN 'Cena katalogowa'
        ELSE 'Udzielono rabatu'
    END AS Status_Finansowy
FROM Transakcja t
JOIN Transakcja_Samochod ts 
    ON t.Id_transakcji = ts.Id_transakcji
JOIN Samochod sa 
    ON ts.VIN = sa.VIN
JOIN Konfiguracja k 
    ON sa.Id_konfiguracji = k.Id_konfiguracji
JOIN Modele m 
    ON k.Id_modelu = m.Id_modelu
WHERE t.Data_sprzedazy BETWEEN '2025-01-01' AND '2025-12-31'
ORDER BY Roznica DESC;

SELECT 
    COUNT(t.Id_transakcji) AS Liczba_Transakcji,
    SUM(t.Cena_koncowa) AS Calkowity_Przychod,
    AVG(t.Cena_koncowa) AS Srednia_Wartosc_Auta,
    SUM(t.Cena_koncowa - k.Cena) AS Calkowity_Bilans
FROM Transakcja t
JOIN Transakcja_Samochod ts 
    ON t.Id_transakcji = ts.Id_transakcji
JOIN Samochod sa 
    ON ts.VIN = sa.VIN
JOIN Konfiguracja k 
    ON sa.Id_konfiguracji = k.Id_konfiguracji
WHERE t.Data_sprzedazy BETWEEN '2025-01-01' AND '2025-12-31';

--Zapytania wlasne

--6. "Wyswietl imiona i nazwiska klientow wraz z suma ich wszystkich wydatkow na serwis oraz liczbe wykonanych
--zlecen posortowanych malejaco wedlug sumy oplat za serwis. W raporcie nalezy uwzglednic tylko te samochody,
--ktorych cena w konfiguracji jest wyzsza od sredniej cen wszystkich pojazdow."
SELECT 
    k.Imie, 
    k.Nazwisko, 
    SUM(s.Koszt) AS Suma_Serwisu,
    COUNT(s.Id_serwisu) AS Liczba_Wizyt
FROM Klient k
JOIN Serwis s 
    ON k.Id_klienta = s.Id_klienta
WHERE s.VIN IN (
    SELECT sa.VIN
    FROM Samochod sa
    JOIN Konfiguracja kon 
        ON sa.Id_konfiguracji = kon.Id_konfiguracji
    WHERE kon.Cena > (SELECT AVG(Cena) FROM Konfiguracja)                       --podzapytanie
)
GROUP BY k.Imie, k.Nazwisko                                                     --grupowanie
ORDER BY Suma_Serwisu DESC;

--7. "Wyswietl nazwisko mechanika, nazwe rodzaju uslugi, liczbe wykonanych napraw oraz sumaryczny koszt prac dla serwisow
--dotyczacych naprawy silnika lub wymiany opon dla pracownikow, ktorzy wykonali conajmniej 1 taka usluge.
--Dane pogrupuj wedlug nazwiska pracownika oraz typu uslugi."

SELECT 
    ps.Nazwisko AS Mechanik,
    ts.Nazwa_typu AS Rodzaj_Uslugi,
    COUNT(s.Id_serwisu) AS Liczba_Napraw,
    SUM(s.Koszt) AS Sumaryczny_Koszt_Prac
FROM Pracownik_Serwisu ps
JOIN Serwis s 
    ON ps.Id_pracownika = s.Id_pracownika
JOIN Typ_Serwisu ts 
    ON s.Id_typu_serwisu = ts.Id_typu_serwisu
WHERE ts.Nazwa_typu = 'Naprawa silnika'
OR ts.Nazwa_typu = 'Wymiana opon'
GROUP BY ps.Nazwisko, ts.Nazwa_typu                 --grupowanie
HAVING COUNT(s.Id_serwisu) >= 1

--8. "Wyswietl miasto, ulice, numer budynku oraz kraj dla trzech salonow, ktore uzyskaly najwyzsza sume sprzedazy w 2025 roku.
--Wyswietl takze liczbe transakcji i sredni zysk na samochod."
SELECT TOP 3
    s.Miasto, 
    s.Ulica, 
    s.Nr_ulicy, 
    s.Kraj,
    COUNT(t.Id_transakcji) AS Liczba_Transakcji,
    SUM(t.Cena_koncowa) AS Sumaryczny_Przychod_2025,
    AVG(t.Cena_koncowa - k.Cena) AS Sredni_Zysk_Na_Aucie
FROM Salon s
JOIN Sprzedawca sp 
    ON s.Id_salonu = sp.Id_salonu
JOIN Transakcja t 
    ON sp.Id_sprzedawcy = t.Id_sprzedawcy
JOIN Transakcja_Samochod ts 
    ON t.Id_transakcji = ts.Id_transakcji
JOIN Samochod sa 
    ON ts.VIN = sa.VIN
JOIN Konfiguracja k 
    ON sa.Id_konfiguracji = k.Id_konfiguracji
WHERE t.Data_sprzedazy BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 
    s.Id_salonu, 
    s.Miasto, 
    s.Ulica, 
    s.Nr_ulicy, 
    s.Kraj
ORDER BY Sumaryczny_Przychod_2025 DESC;