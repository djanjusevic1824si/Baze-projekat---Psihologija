-- Upit prikazuje pacijente koji su učestvovali u sesijama održanim između 2022. i 2024. godine.
-- U obzir se uzimaju samo sesije čija je ostvarena vrednost veća od 50.
-- Dodatno se proverava da je prosečna vrednost celog izvođenja eksperimenta veća od 55.
-- Za svakog pacijenta prikazuje se broj različitih eksperimenata i broj validnih sesija.
-- Računa se i prosečna ostvarena vrednost tih sesija, zaokružena na dve decimale.
-- Rezultati su sortirani od pacijenata sa najvećim prosekom ka nižim vrednostima.

select 
    p.id_pacijent as id,
    p.ime as ime,
    p.prezime as prezime,
	count(distinct e.id_ekspriment) as `Broj eksperimenata`,
    count(distinct s.id_ekspriment, s.rb_izvodjenja, s.rb_sesije) as `Broj sesija`,
	round(avg(ses_rez.ostvarene_vrednosti), 2) as `Prosecna vrednost sesija`
from ekspriment e join izvodjenje i
on e.id_ekspriment = i.id_ekspriment
join sesija s
on s.id_ekspriment = i.id_ekspriment and s.rb_izvodjenja = i.rb_izvodjenja
join rezultat_sesije ses_rez
on ses_rez.id_ekspriment = s.id_ekspriment and ses_rez.rb_sesije = s.rb_sesije and ses_rez.rb_izvodjenja = s.rb_izvodjenja
join ucestvovanje u
on s.id_ekspriment = u.id_ekspriment and s.rb_izvodjenja = u.rb_izvodjenja and s.rb_sesije = u.rb_sesije
join pacijent p
on u.id_pacijent = p.id_pacijent
join rezultat_eksprimenta rez
on e.id_ekspriment = rez.id_ekspriment and i.rb_izvodjenja = rez.rb_izvodjenja
where s.datum between '2022-01-01' and '2024-12-31'
	and ses_rez.ostvarene_vrednosti > 50
    and rez.prosecna_vrednost > 55
group by p.id_pacijent, p.ime, p.prezime
order by `Prosecna vrednost sesija` desc;
    
 
