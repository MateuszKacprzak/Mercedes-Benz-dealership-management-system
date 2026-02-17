SELECT VIN AS przed FROM Samochod WHERE VIN='1HGCM82633A004002';
SELECT Id_jazdy AS id_jazdy, VIN AS przed FROM Jazda_Probna WHERE VIN='1HGCM82633A004002';
SELECT Id_serwisu AS id_serwisu, VIN AS przed FROM Serwis WHERE VIN='1HGCM82633A004002';
SELECT Id_transakcji AS id_transakcji, VIN AS przed FROM Transakcja_Samochod WHERE VIN='1HGCM82633A004002';

DELETE FROM Samochod WHERE VIN='1HGCM82633A004002';

SELECT VIN AS po_zmianie FROM Samochod WHERE VIN='1HGCM82633A004002';
SELECT Id_jazdy AS id_jazdy, VIN AS po_zmianie FROM Jazda_Probna WHERE VIN='1HGCM82633A004002';
SELECT Id_serwisu AS id_serwisu, VIN AS po_zmianie FROM Serwis WHERE VIN='1HGCM82633A004002';
SELECT Id_transakcji AS id_transakcji, VIN AS po_zmianie FROM Transakcja_Samochod WHERE VIN='1HGCM82633A004002';