-- 1. Indeksy na kolumnach używanych w WHERE i JOIN
CREATE INDEX idx_zamowienia_data_kwota ON zamowienia (data_zam, kwota);
CREATE INDEX idx_klienci_miasto ON klienci (miasto);
CREATE INDEX idx_zamowienia_klient_id ON zamowienia (klient_id);

-- 2. Aktualizacja statystyk tabel
ANALYZE klienci;
ANALYZE zamowienia;

-- 3. Zapytanie 1 po poprawce (zakres dat zamiast funkcji EXTRACT)
EXPLAIN ANALYZE
SELECT id, klient_id, kwota, data_zam
FROM zamowienia
WHERE data_zam >= '2025-01-01'
  AND data_zam < '2026-01-01'
  AND kwota > 400;

-- 4. Zapytanie 2 po poprawce (LEFT JOIN + GROUP BY zamiast podzapytania skorelowanego)
EXPLAIN ANALYZE
SELECT k.email,
       COUNT(z.klient_id) AS ile_zamowien
FROM klienci k
LEFT JOIN zamowienia z ON z.klient_id = k.id
WHERE k.miasto = 'Rzeszów'
GROUP BY k.id, k.email;
