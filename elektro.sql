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
SELECT id_klienta, CONCAT(UPPER(LEFT(imie, 1)), '.', UPPER(LEFT(nazwisko, 1)), '.') AS inicjaly, UPPER(LEFT(miasto, 3)) AS miasto FROM klienci WHERE id_klienta BETWEEN 1 AND 10;
SELECT imie, nazwisko, CONCAT_WS(', ', kod_pocztowy, miasto) AS adres FROM klienci WHERE nazwisko LIKE '%ska' AND miasto = 'Warszawa';
Część 3
SELECT nazwa, cena_netto, ROUND(cena_netto * 1.23, 2) AS cena_brutto, ROUND(cena_netto * 0.23, 2) AS VAT FROM produkty ORDER BY cena_netto LIMIT 15;
SELECT nazwa, CEIL(cena_netto * 1.23) AS cena_brutto_ceil, FLOOR(cena_netto * 1.23) AS cena_brutto_floor FROM produkty ORDER BY cena_netto DESC LIMIT 15;
SELECT id_pozycji, id_zamowienia, ilosc, cena_jednostkowa, rabat_proc, ROUND(ilosc * cena_jednostkowa * (1 - rabat_proc / 100), 2) AS wartosc_po_rabacie FROM pozycje_zamowien WHERE id_zamowienia = 100;
SELECT pz.id_pozycji, p.nazwa, pz.cena_jednostkowa, p.cena_netto, ABS(pz.cena_jednostkowa - p.cena_netto) AS roznica FROM pozycje_zamowien pz JOIN produkty p ON p.id_produktu = pz.id_produktu ORDER BY roznica DESC LIMIT 10;
SELECT nazwa, ROUND(cena_netto * 1.23 / 12, 2) AS rata_miesieczna FROM produkty WHERE cena_netto > 1000 ORDER BY rata_miesieczna DESC;
SELECT imie, nazwisko, pensja, pensja * 12 AS pensja_roczna, ROUND(pensja * 1.07) AS pensja_po_podwyzce, MOD(pensja, 1000) AS reszta FROM pracownicy;
SELECT nazwa, ROUND(SQRT(cena_netto), 2) AS pierwiastek, POWER(cena_netto, 2) AS cena_do_kwadratu FROM produkty WHERE id_kategorii = 15;
SELECT id_pozycji, id_zamowienia, ilosc, cena_jednostkowa, rabat_proc, ROUND(ilosc * cena_jednostkowa * rabat_proc / 100, 2) AS kwota_rabatu FROM pozycje_zamowien WHERE id_zamowienia BETWEEN 1 AND 200 AND rabat_proc > 0 ORDER BY kwota_rabatu DESC LIMIT 15;
Część 4
SELECT YEAR(data_zamowienia) AS rok, COUNT(*) AS liczba_zamowien FROM zamowienia GROUP BY YEAR(data_zamowienia) ORDER BY rok;
SELECT imie, nazwisko, data_urodzenia, TIMESTAMPDIFF(YEAR, data_urodzenia, '2026-11-23') AS wiek FROM klienci WHERE TIMESTAMPDIFF(YEAR, data_urodzenia, '2026-11-23') > 65 ORDER BY wiek DESC;
SELECT metoda_platnosci, ROUND(AVG(DATEDIFF(data_wysylki, data_zamowienia)), 2) AS sredni_czas_wysylki FROM zamowienia WHERE data_wysylki IS NOT NULL GROUP BY metoda_platnosci;
SELECT id_zamowienia, DATE_FORMAT(data_zamowienia, '%d.%m.%Y %H:%i') AS data_sformatowana, status FROM zamowienia WHERE data_zamowienia >= '2026-11-01' AND data_zamowienia < '2026-12-01' ORDER BY data_zamowienia;
SELECT ELT(WEEKDAY(data_zamowienia) + 1, 'Poniedziałek', 'Wtorek', 'Środa', 'Czwartek', 'Piątek', 'Sobota', 'Niedziela') AS dzien_tygodnia, COUNT(*) AS liczba_zamowien FROM zamowienia GROUP BY WEEKDAY(data_zamowienia) ORDER BY WEEKDAY(data_zamowienia);
SELECT COUNT(*) AS liczba_zamowien FROM zamowienia WHERE WEEKDAY(data_zamowienia) IN (5, 6) AND TIME(data_zamowienia) > '20:00:00';
