-- 1.  Utwórz tabelę Dane z jednym polem typu int o nazwie numer.

CREATE TABLE Dane(
    numer int
);

-- 2. Zapisz w tabeli liczbę 10.

INSERT INTO Dane(
    numer
)
VALUES(
    10
);

-- 3.  rozpocznij transakcję  
START TRANSACTION;

-- 4. Zmień liczbę na 20
UPDATE Dane
SET numer =20
WHERE numer =10;

-- 5. Wycofaj się z transakcji. 
ROLLBACK;

-- 6. jaka jest zawartość tabeli Dane?

select * from dane;


-- 7. rozpocznij transakcję

start transaction;


-- 8. zmień liczbę na 30

update dane
set numer=30;


-- 9. zatwierdź transakcję


commit;

-- 10. Jaka jest zawartość tabeli Dane?

select * from dane;

-- -----------------------------

-- 11 Utwórz tabelę statystyki z dwoma polami typu int: numer i kwota. Wpisz dwa wiersze: (1, 10) oraz (2, 20).

create table statystyki(numer int, kwota int);

insert into statystyki(numer ,kwota)
VALUES
(1,10),(2,20);

-- 12. Otwórz dwa wiersze okna poleceń Rozpocznij w obu transakcje.
start transaction;

-- 13. Pokaż zawartość tabeli dane;

select * from statystyki;

-- 14. W pierwszej zmodyfikuj kwotę w wierszu o numerze 1, w drugiej kwotę w wierszu o numerze 2 (udało się? ____ )

update statystyki
set kwota=30
where numer=1;

update statystyki
set kwota=40
where numer=2;


-- 15. Zatwierdź transakcję w tym oknie, w którym jest to możliwe. Co się stało w drugim oknie? 

commit;

-- 16. Jaka jest zawartość tabeli statystyki?

select * from statystyki;

-- 17. Zatwierdź drugą transakcję. Jaka jest zawartość tabeli statystyki?

commit;