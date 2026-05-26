/*
Za svako izvodjenje eksperimenta koje je imalo bar jednog pasivnog pacijenta, 
prikazati naziv eksperimenta, naziv laboratorije u kojoj se izvodjenje odvijalo, 
redni broj izvodjenja, broj pasivnih pacijenata koji su ucestvovoali u tom izvodjenju, 
kao i prosecnu vrednost rezultata tog izvodjenja. 
Rezultate sortirati u opadajucem redosledu prema uspesnosti eksperimenta.
*/


select 
e.naziv as ekspriment,
l.naziv as laboratorija,
i.rb_izvodjenja as `Redni broj izvodjenja`,
count(distinct u.id_pacijent) as `Broj pasivnih pacijenata`,
rez.prosecna_vrednost as `Uspesnost eksprimenta`
from ekspriment e join izvodjenje i
on e.id_ekspriment = i.id_ekspriment
join laboratorija l
on i.id_laboratorija = l.id_laboratorija
join sesija s
on s.id_ekspriment = i.id_ekspriment and s.rb_izvodjenja = i.rb_izvodjenja
join ucestvovanje u
on s.id_ekspriment = u.id_ekspriment and s.rb_izvodjenja = u.rb_izvodjenja and s.rb_sesije = u.rb_sesije
join rezultat_eksprimenta rez
on rez.id_ekspriment = i.id_ekspriment and rez.rb_izvodjenja = i.rb_izvodjenja
where u.status = 'Pasivan'
group by e.id_ekspriment, l.id_laboratorija, e.naziv, l.naziv, i.rb_izvodjenja, rez.prosecna_vrednost
order by `Uspesnost eksprimenta` desc;