use test_baza;

-- 1. Pretraga eksperimenata po oblasti i tipu
-- Tip strukture: BTREE. Ovaj tip indeksa je pogodan jer se kolone oblast i tip koriste
-- za filtriranje po tacnim vrednostima u WHERE delu upita.
-- Klasterovanost: indeks je neklasterovan, odnosno sekundarni, jer nije primarni kljuc tabele.
-- Klasterovan indeks u ovoj tabeli je primarni kljuc id_ekspriment.
-- Optimizacija: indeks ubrzava pronalazenje eksperimenata koji pripadaju odredjenoj oblasti
-- i odredjenom tipu. Bez indeksa bi baza morala da pregleda celu tabelu ekspriment.
create index idx_ekspriment_oblast_tip
on ekspriment(oblast, tip);


-- 2. Pretraga laboratorija po gradu i tipu
-- Tip strukture: BTREE. Koristi se BTREE jer se grad i tip laboratorije koriste
-- za pretragu po tacnim vrednostima.
-- Klasterovanost: indeks je neklasterovan, odnosno sekundarni, jer nije primarni kljuc tabele.
-- Klasterovan indeks u ovoj tabeli je primarni kljuc id_laboratorija.
-- Optimizacija: indeks ubrzava upite koji traze laboratorije u odredjenom gradu i odredjenog tipa,
-- na primer sve medicinske laboratorije u Beogradu. Bez indeksa bi se skenirala cela tabela.
create index idx_laboratorija_grad_tip
on laboratorija(grad, tip);


-- 3. Pretraga sesija po datumu i vremenu pocetka
-- Tip strukture: BTREE. Ovaj indeks je pogodan jer se datum koristi za filtriranje,
-- a vr_pocetka moze da pomogne pri sortiranju sesija u toku jednog dana.
-- Klasterovanost: indeks je neklasterovan, odnosno sekundarni, jer nije primarni kljuc tabele.
-- Klasterovan indeks u ovoj tabeli je primarni kljuc nad kolonama rb_sesije, rb_izvodjenja i id_ekspriment.
-- Optimizacija: indeks ubrzava prikaz dnevnog rasporeda sesija, jer baza moze brze da pronadje
-- sesije za zadati datum i da ih zatim cita po vremenu pocetka.
create index idx_sesija_datum_vreme
on sesija(datum, vr_pocetka);


-- 4. Pretraga izvodjenja po statusu i datumu
-- Tip strukture: BTREE. Koristi se BTREE jer status sluzi za filtriranje po tacnoj vrednosti,
-- dok se datum cesto koristi za pretragu po opsegu.
-- Klasterovanost: indeks je neklasterovan, odnosno sekundarni, jer nije primarni kljuc tabele.
-- Klasterovan indeks u ovoj tabeli je primarni kljuc nad kolonama rb_izvodjenja i id_ekspriment.
-- Optimizacija: indeks ubrzava upite koji traze izvodjenja odredjenog statusa u odredjenom periodu,
-- na primer sva zavrsena izvodjenja tokom jedne godine.
create index idx_izvodjenje_status_datum
on izvodjenje(status(100), datum);


-- 5. Pretraga pacijenata po polu i dobi
-- Tip strukture: BTREE. Ovaj indeks je pogodan jer se pol koristi za filtriranje po tacnoj vrednosti,
-- a dob za pretragu po opsegu.
-- Klasterovanost: indeks je neklasterovan, odnosno sekundarni, jer nije primarni kljuc tabele.
-- Klasterovan indeks u ovoj tabeli je primarni kljuc id_pacijent.
-- Optimizacija: indeks ubrzava pretragu pacijenata odredjenog pola i starosne grupe.
-- Sam indeks nad kolonom pol ne bi bio dovoljno selektivan, ali kombinacija pol i dob bolje suzava rezultat.
create index idx_pacijent_pol_dob
on pacijent(pol(20), dob);


-- 6. Pretraga rezultata sesija po datumu unosa
-- Tip strukture: BTREE. Datum unosa je pogodan za BTREE indeks jer se cesto koristi za
-- pretragu po tacnom datumu, opsegu datuma ili za sortiranje.
-- Klasterovanost: indeks je neklasterovan, odnosno sekundarni, jer nije primarni kljuc tabele.
-- Klasterovan indeks u ovoj tabeli je primarni kljuc nad kolonama rb_rez_sesije, rb_izvodjenja,
-- id_ekspriment i rb_sesije.
-- Optimizacija: indeks ubrzava upite koji traze rezultate unete u odredjenom periodu,
-- na primer rezultate unete u poslednjih mesec dana.
create index idx_rezultat_sesije_datum_unosa
on rezultat_sesije(datum_unosa);


-- 7. Pretraga resursa po tipu
-- Tip strukture: BTREE. Koristi se BTREE jer se tip resursa koristi za filtriranje po tacnoj vrednosti.
-- Klasterovanost: indeks je neklasterovan, odnosno sekundarni, jer nije primarni kljuc tabele.
-- Klasterovan indeks u ovoj tabeli je primarni kljuc id_resurs.
-- Optimizacija: indeks ubrzava pronalazenje svih resursa odredjenog tipa,
-- na primer opreme, materijala ili softverskih resursa.
create index idx_resurs_tip
on resurs(tip(100));


-- 8. Pretraga istrazivaca po prezimenu i imenu
-- Tip strukture: BTREE. Ovaj indeks je pogodan jer se prezime i ime koriste za tekstualnu pretragu
-- po tacnim vrednostima ili za sortiranje istrazivaca.
-- Klasterovanost: indeks je neklasterovan, odnosno sekundarni, jer nije primarni kljuc tabele.
-- Klasterovan indeks u ovoj tabeli je primarni kljuc id_istrazivac.
-- Optimizacija: indeks ubrzava pronalazenje istrazivaca po prezimenu i imenu.
-- Redosled kolona je prezime pa ime jer se u praksi cesce prvo pretrazuje ili sortira po prezimenu.
create index idx_istrazivac_prezime_ime
on istrazivac(prezime, ime);


-- 9. Pretraga eksperimenata po trajanju
-- Tip strukture: BTREE. Kolona trajanje je numericka, pa je BTREE indeks pogodan za poredjenje
-- i pretragu po opsegu.
-- Klasterovanost: indeks je neklasterovan, odnosno sekundarni, jer nije primarni kljuc tabele.
-- Klasterovan indeks u ovoj tabeli je primarni kljuc id_ekspriment.
-- Optimizacija: indeks ubrzava upite koji traze eksperimente krace ili duze od zadate vrednosti,
-- na primer eksperimente koji traju manje od 60 minuta.
create index idx_ekspriment_trajanje
on ekspriment(trajanje);


-- 10. Pretraga laboratorija po kapacitetu
-- Tip strukture: BTREE. Kolona kapacitet je numericka, pa je BTREE indeks pogodan za pretragu
-- po tacnoj vrednosti, poredjenje i opsege.
-- Klasterovanost: indeks je neklasterovan, odnosno sekundarni, jer nije primarni kljuc tabele.
-- Klasterovan indeks u ovoj tabeli je primarni kljuc id_laboratorija.
-- Optimizacija: indeks ubrzava upite koji traze laboratorije prema kapacitetu,
-- na primer laboratorije koje mogu da prime vise od odredjenog broja ucesnika.
create index idx_laboratorija_kapacitet
on laboratorija(kapacitet);