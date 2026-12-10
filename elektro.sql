Część 1
SELECT nazwa, cena_netto FROM produkty WHERE aktywny = 1 AND cena_netto > 1000 ORDER BY cena_netto DESC;
SELECT nazwa, marka, cena_netto FROM produkty ORDER BY cena_netto DESC LIMIT 10;
SELECT imie, nazwisko, miasto, data_urodzenia FROM klienci WHERE miasto IN ('Lublin', 'Kraków') AND data_urodzenia > '1990-01-01' ORDER BY nazwisko ASC, imie ASC;
SELECT imie, nazwisko, miasto, email FROM klienci WHERE telefon IS NULL ORDER BY miasto ASC, nazwisko ASC;
SELECT * FROM produkty WHERE marka IN('SONY','JBL', 'Bose') AND cena_netto BETWEEN 300 AND 1500 ORDER BY marka ASC, cena_netto DESC
SELECT id_zamowienia, data_zamowienia, metoda_platnosci FROM zamowienia WHERE status = 'anulowane' AND data_zamowienia >= '2025-01-01' AND data_zamowienia < '2026-01-01' ORDER BY data_zamowienia DESC;
SELECT DISTINCT miasto FROM klienci ORDER BY miasto ASC;
SELECT kod_produktu, nazwa, data_dodania FROM produkty WHERE stan_magazynowy = 0 AND aktywny = 1
Część 2
SELECT imie || ' ' || UPPER(nazwisko) AS klient FROM klienci ORDER BY id_klienta ASC LIMIT 20;
SELECT nazwa, LENGTH(nazwa) AS dlugosc FROM produkty WHERE LENGTH(nazwa) > 25 ORDER BY dlugosc DESC;
SELECT LOWER(CONCAT(SUBSTRING(imie, 1, 1), nazwisko)) AS login FROM klienci LIMIT 15;
SELECT SUBSTRING_INDEX(email, '@', -1) AS domena,COUNT(*) AS liczba_klientow FROM klienci GROUP BY domena ORDER BY liczba_klientow DESC;
SELECT id_produktu, kod_produktu, SUBSTRING(kod_produktu, 1, 3) AS przedrostek, CAST(SUBSTRING_INDEX(kod_produktu, '-', -1) AS UNSIGNED) AS numer FROM produkty ORDER BY id_produktu ASC LIMIT 20;
SELECT id_produktu, nazwa, LOWER(REPLACE(nazwa, ' ', '-')) AS slug FROM produkty ORDER BY id_produktu ASC LIMIT 10;
SELECT id_zamowienia, data_zamowienia, uwagi FROM zamowienia WHERE uwagi LIKE '%faktur%';
SELECT LPAD(id_klienta '6', '0') AS numer_klienta, imie, nazwisko FROM klienci WHERE id_klienta BETWEEN 1 AND 12
