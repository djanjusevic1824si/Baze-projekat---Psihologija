/*
Pogled prikazuje aktivne laboratorije sa vise od 2 izvodjenja, 
brojem izvodjaca i prosecnom vrednoscu rezultata vecom tih laboratorija.
*/
use test_baza;

create or replace view aktivne_laboratorije as
select 
l.naziv,
l.grad,
l.tip,
l.kapacitet,
count(distinct concat(i.id_ekspriment, '-', i.rb_izvodjenja)) as 'Broj izvodjenja',
count(distinct ang.id_istrazivac) as 'Broj angazovanih izvodjaca',
round(avg(r.prosecna_vrednost), 2) as 'Prosecna vrednost'
from laboratorija l join izvodjenje i
on l.id_laboratorija = i.id_laboratorija
join angazovanje_izvodjaca ang
on ang.rb_izvodjenja = i.rb_izvodjenja and ang.id_ekspriment = i.id_ekspriment
join izvodjac izv 
on ang.id_istrazivac = izv.id_istrazivac
join rezultat_eksprimenta r
on r.rb_izvodjenja = i.rb_izvodjenja and r.id_ekspriment = i.id_ekspriment
group by l.id_laboratorija, l.naziv, l.grad, l.tip, l.kapacitet
having count(distinct concat(i.id_ekspriment, '-', i.rb_izvodjenja)) > 2;


select * from aktivne_laboratorije
order by `Prosecna vrednost` desc;



/*
Procedura azurira rezultat jedne sesije i zatim ponovo racuna
prosecnu vrednost rezultata za odgovarajuce izvodjenje eksperimenta,
sluzi da rezultati jednog izvodjenja eksprimenta ostanu u skladu sa razultatima jedne sesije
unutar tog izvodjenja eksprimenta.
*/

drop procedure if exists azuriraj_rezultat_sesije;

delimiter $$

create procedure azuriraj_rezultat_sesije(
	in p_rb_rez_sesije int,
    in p_rb_sesije int,
    in p_id_ekspriment int,
    in p_rb_izvodjenja int, 
    in p_nova_vrednost decimal(5, 2)
)

begin
declare novi_prosek decimal(5, 2);
declare broj_rezultata int default 0;

start transaction;

select count(*) into broj_rezultata
from rezultat_sesije
where p_rb_rez_sesije = rb_rez_sesije 
	and p_rb_sesije = rb_sesije
	and p_id_ekspriment = id_ekspriment
	and p_rb_izvodjenja = rb_izvodjenja;

if broj_rezultata = 0 then
	rollback;
else
	
    update rezultat_sesije
    set ostvarene_vrednosti = p_nova_vrednost
    where p_rb_rez_sesije = rb_rez_sesije 
		and p_rb_sesije = rb_sesije
		and p_id_ekspriment = id_ekspriment
		and p_rb_izvodjenja = rb_izvodjenja;
	
    select round(avg(ostvarene_vrednosti), 2) 
    into novi_prosek
    from rezultat_sesije
    where p_rb_izvodjenja = rb_izvodjenja
		and p_id_ekspriment = id_ekspriment;
        
	update rezultat_eksprimenta
    set prosecna_vrednost = novi_prosek
    where p_rb_izvodjenja = rb_izvodjenja
		and p_id_ekspriment = id_ekspriment;
        
	select p_id_ekspriment, p_rb_izvodjenja, novi_prosek as 'Prosecna vrednost';
    
    commit;
		
end if;
end$$

delimiter ;


select * from rezultat_sesije
limit 10;

call azuriraj_rezultat_sesije(
	2,
    1,
    88,
    2,
    78.90
);
select * from rezultat_eksprimenta
where rb_izvodjenja = 2 and id_ekspriment = 88;


/*
Funkcija sluzi da prikaze broj aktivnih pacijenata za konkretno izvodjenje
*/

drop function if exists broj_aktivnih_pacijenata;

delimiter $$

create function broj_aktivnih_pacijenata(
	p_rb_izvodjenja int,
    p_id_ekspriment int
)
returns int
deterministic
reads sql data

begin
	declare br_aktivnih int default 0;
    
    select count(distinct id_pacijent) into br_aktivnih
    from ucestvovanje
    where p_rb_izvodjenja = rb_izvodjenja 
		and p_id_ekspriment = id_ekspriment
		and status = 'Aktivan';
        
	return br_aktivnih;

end$$
delimiter ;

/*
Test funkcija za proveru funkcije broj_aktivnih_pacijenata
*/

drop function if exists test_broj_aktivnih_pacijenata;

delimiter $$

create function test_broj_aktivnih_pacijenata()
returns boolean
deterministic
reads sql data
begin
	declare test1 boolean default false;
    declare test2 boolean default false;
    declare test3 boolean default false;
    declare test4 boolean default false;
    declare test5 boolean default false;
    
    set test1 = broj_aktivnih_pacijenata(4, 61) =
    (
		select count(distinct id_pacijent)
        from ucestvovanje
        where rb_izvodjenja = 4
			and id_ekspriment = 61
            and status = 'Aktivan'
    );
    
    set test2 = broj_aktivnih_pacijenata(23, 83) =
    (
		select count(distinct id_pacijent)
        from ucestvovanje
        where rb_izvodjenja = 23
			and id_ekspriment = 83
            and status = 'Aktivan'
    );
    
	set test3 = broj_aktivnih_pacijenata(29, 49) =
    (
		select count(distinct id_pacijent)
        from ucestvovanje
        where rb_izvodjenja = 29
			and id_ekspriment = 49
            and status = 'Aktivan'
    );
    
	set test4 = broj_aktivnih_pacijenata(38, 93) =
    (
		select count(distinct id_pacijent)
        from ucestvovanje
        where rb_izvodjenja = 38
			and id_ekspriment = 93
            and status = 'Aktivan'
    );
    
    
	set test5 = broj_aktivnih_pacijenata(50, 82) =
    (
		select count(distinct id_pacijent)
        from ucestvovanje
        where rb_izvodjenja = 50
			and id_ekspriment = 82
            and status = 'Aktivan'
    );
    
    return test1 and test2 and test3 and test4 and test5;
end$$
delimiter ;

select test_broj_aktivnih_pacijenata();