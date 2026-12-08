-- 1. Wyświetl rating, tytul i ocenę książki: jeśli rating jest > 4, to "dobra" , w przeciwnym wypadku "przeciętna", autora
SELECT 
    rating, 
    title,
    CASE
        WHEN rating > 4 THEN 'dobra'
        ELSE 'przeciętna'
    END AS 'ocena ksiazki',
    author
FROM ksiazki;


-- 2.  >4.2 bardzo dobra, pomiędzy 3.8 a 4.3 dobra, poniżej przeciętna

SELECT rating, title,
    CASE 
        WHEN rating > 4.2 THEN 'bardzo dobra'
        WHEN rating BETWEEN 3.8 AND 4.2 THEN 'dobra'
        ELSE 'przeciętna'
        END as 'ocena księgi',
    author 
FROM ksiazki;

-- IF(warunek, wartość_jeśli_prawda , wartość_jeśli_fałsz)
-- 3. to co w zadaniu 1, ale z wykorzystaniem instrukcji IF

SELECT rating, title,
        IF(rating > 4, 'dobra', 'przeciętna') AS 'Ocena ksiazki'
FROM ksiazki;


-- 4. Ile mamy książek dobrych, ale ile mniej dobrych? (granicą niech będzie rating 4)

-- SELECT id,
--     CASE 
--         WHEN rating > 4 THEN'dobra'
--         ELSE 'przecietna'
--     END as ocena_ksiazki
-- FROM ksiazki;

-- CREATE VIEW Widok_ocena_ksiazki as
-- SELECT id,
--     CASE 
--         WHEN rating > 4 THEN'dobra'
--         ELSE 'przecietna'
--     END as ocena_ksiazki
-- FROM ksiazki;

-- SELECT COUNT(id) as Ile_ksiazek,ocena_ksiazki 
-- FROM Widok_ocena_ksiazki
--     GROUP BY ocena_ksiazki;

SELECT 
    SUM(CASE WHEN rating > 4 THEN 1 ELSE 0 END ) as dobre,
    SUM(CASE WHEN rating <=   4 THEN 1 ELSE 0 END) as zle
FROM ksiazki;
