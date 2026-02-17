# Mercedes-Benz Dealership Management System

## O projekcie
Kompleksowy projekt relacyjnej bazy danych zaprojektowany dla sieci salonów Mercedes-Benz. System wspiera zarządzanie sprzedażą samochodów (nowych i używanych), procesami serwisowymi, jazdami próbnymi oraz relacjami z klientami (CRM).

## Kluczowe Funkcjonalności
- **Zakupy Flotowe:** Dzięki relacji wiele-do-wielu, system umożliwia obsługę wielu pojazdów w ramach jednej transakcji.
- **Pełna Historia VIN:** Śledzenie historii serwisowej i sprzedażowej konkretnego egzemplarza.
- **Zaawansowana Walidacja:** Implementacja więzów spójności (CHECK) dla numerów VIN (ISO), kontaktów i reguł biznesowych.
- **Analityka Zarządcza:** Gotowe widoki i zapytania raportujące zyski salonów oraz wydajność pracowników.

## Architektura Bazy
Projekt składa się z 11 encji głównych i tabel łączących. 

### Kluczowe Relacje:
- **Transakcja <-> Samochód (N:N):** Realizowana przez tabelę pośredniczącą `Transakcja_Samochod`. Pozwala na obsługę zakupów flotowych (wiele aut na jednej fakturze) oraz precyzyjne rozliczanie marży każdego pojazdu w ramach wspólnej sprzedaży.
- **Klient <-> Sprzedawca / Transakcje (1:N):** Każdy klient jest przypisany do opiekuna (Sprzedawcy) i posiada unikalną historię zakupową. System kategoryzuje klientów (np. osoba fizyczna, firma), co umożliwia personalizację ofert marketingowych i budowanie trwałych relacji (CRM).
- **Samochód -> Serwis / Jazda Próbna (1:N):** Każdy pojazd (VIN) gromadzi indywidualną historię serwisową i operacyjną. Umożliwia to generowanie pełnej karty pojazdu, niezbędnej przy weryfikacji stanu technicznego i obrocie autami używanymi.
- **Model -> Konfiguracja -> Samochód (1:N):** Trójstopniowa struktura oddzielająca ogólną definicję modelu od specyfikacji technicznej i konkretnego egzemplarza. Pozwala na łatwe zarządzanie cennikami i wersjami wyposażenia.
- **Salon -> Pracownicy / Samochody (1:N):** Definiuje strukturę organizacyjną bazy. Umożliwia przypisanie zasobów i personelu do konkretnych lokalizacji oraz raportowanie wydajności (KPI) poszczególnych oddziałów.

## Technologie
- **Silnik:** Microsoft SQL Server 
- **Narzędzia:** SQL Server Management Studio (SSMS)

## Struktura Repozytorium
- `/SQL/DealerSamochodowyTable.sql` - Skrypty tworzące strukturę tabel.
- `/SQLDealerSamochodowySelect.sql` - Zapytania analityczne i raportowe.
- `/SQL/DealerSamochodowyCascadeUpdate.sql` - Scenariusze testowe dla kaskadowych aktualizacji.
- `/SQL/DealerSamochodowyCascadeDelete.sql` - Scenariusze testowe dla kaskadowego usuwania.
- `/SQL/DealerSamochodowyInsert.sql` - Implementacja przykładowtch danych.
- `/SQL/DealerSamochodowyDrop.sql` - Usuwanie istniejących tabel.
- `/docs/RaportBazyDanych.pdf` - Pełna dokumentacja projektowa.
- `/docs/DiagramERD.png` - Diagram ERD w oddzielnym pliku `.png`.

### Kolejność uruchamiania skryptów:
1. `DealerSamochodowyDrop.sql` – czyszczenie bazy.
2. `DealerSamochodowyTable.sql` – tworzenie struktury tabel.
3. `DealerSamochodowyInsert.sql` – implementacja danych testowych.
4. `DealerSamochodowySelect.sql` – weryfikacja zapytań analitycznych.

## Dodatkowe informacje
- Dane są jedynie przykładowe, jednak zadbano o ich spójność i logikę biznesową.
- Dane zostały w większości wygenerowane przy wsparciu sztucznej inteligencji na potrzeby testów..

Author: Mateusz Kacprzak
Project: Mercedes-Benz Dealership Management System
All rights reserved.