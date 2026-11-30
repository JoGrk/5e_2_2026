-- 1. Z poziomu wiersza poleceń utwórz tabelę uczniowie  (tabela ma pasować do pliku o tej nazwie)

create table uczniowie(
    IDucznia int primary key auto_increment,
    nazwisko varchar(20), 
    imie varchar(20), 
    ulica varchar(20), 
    dom int, 
    IDklasy varchar(20) 
);

-- 2. Z poziomu wiersza poleceń zaimportuj dane do tabeli uczniowie

LOAD DATA LOCAL INFILE 'C:\\xampp\\htdocs\\5e_2\\tizbd\\04_inne\\uczniowie.txt' 
into table uczniowie
fields terminated by ';'
lines terminated by '\n' 
ignore 1 lines;

-- 3.  zaimportuj tabelę oceny oraz przedmioty  z poziomu phpMyAdmin 

-- 4. Sprawdź strukturę zaimportowanych tabel. Jeśli trzeba, popraw typy danych.

-- 5. Z poziomu wiersza poleceń
-- dodaj do tabeli oceny pole idOceny,
-- określi klucz podstawowy na tym polu, pole typu całkowitego, autonumerowane.
-- dodai do tabeli przedmioty indeks na polu nazwaPrzedmiotu

ALTER TABLE oceny
ADD idOceny int PRIMARY KEY auto_increment;

-- 6.  Z poziomu phpMyAdmin wyeksportuj do pliku uczniowie.csv imiona i nazwiska uczniów z wszystkich klas pierwszych posortowane rosnąco według klas, następnie według nazwisk. Dane oddziel znakiem tabulatora, pierwszy wiersz powinien zawierać nazwy pól.



-- 7. Utwórz widok OcenyUczniowie z polami idUcznia, imie, nazwisko, idKlasy, ocena

-- 8. Korzystając z widoku wyświetl nazwisko, imię, klasę oraz średnią ocen osoby, która osiągnęła najwyższą średnią ocen w całej szkole

-- 9. Utwórz widok przedmiotySrednie obliczający średnią ocenę dla każdego idPrzedmiotu

-- 10. Korzystając z widoku przedmiotySrednie i tabeli przedmioty wyświetl nazwy dwóch przedmiotów, które mają najwyższe średnie