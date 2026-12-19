-- ============================================ -- LAB 6-7: OPTYMALIZACJA ZAPYTAŃ SQL -- Baza danych: sklep_test -- ============================================

-- 1. Indeksy -- Indeks dla filtrowania zamówień po dacie i kwocie
 CREATE INDEX IF NOT EXISTS idx_zamowienia_data_kwota ON zamowienia (data_zam, kwota);

-- Indeks dla wyszukiwania zamówień według klienta 
CREATE INDEX IF NOT EXISTS idx_zamowienia_klient_id ON zamowienia (klient_id);

-- Indeks dla wyszukiwania klientów według miasta 
CREATE INDEX IF NOT EXISTS idx_klienci_miasto ON klienci (miasto);

-- 2. Aktualizacja statystyk tabel 
ANALYZE klienci; ANALYZE zamowienia;

-- 3. Zapytanie 1 po optymalizacji -- Usunięcie funkcji EXTRACT z kolumny data_zam 
EXPLAIN ANALYZE SELECT id, klient_id, kwota, data_zam FROM zamowienia WHERE data_zam >= TIMESTAMP '2025-01-01 00:00:00' AND data_zam < TIMESTAMP '2026-01-01 00:00:00' AND kwota > 400;

-- 4. Zapytanie 2 po optymalizacji 
-- Zastąpienie podzapytania zależnego przez LEFT JOIN i GROUP BY 

EXPLAIN ANALYZE SELECT k.email, COUNT(z.id) AS ile_zamowien FROM klienci k LEFT JOIN zamowienia z ON z.klient_id = k.id WHERE k.miasto = 'Rzeszów' GROUP BY k.id, k.email;