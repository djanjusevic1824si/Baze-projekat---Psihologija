package dao;

import db.DataBaseConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class ZadatakDAO {

    public void getZadatak() {
        try {
            Connection connection = DataBaseConnection.getConnection();

            String query = """
                    with alati_na_raspolaganju as (
                        select 
                            l.id_laboratorija,
                            count(distinct a.id_alat) as broj_alata_na_raspolaganju
                        from laboratorija l
                        left join alat a
                            on l.id_laboratorija = a.id_laboratorija
                        group by l.id_laboratorija
                    ),
                    korisceni_alati as (
                        select 
                            i.id_laboratorija,
                            count(distinct pa.id_alat) as broj_koriscenih_alata
                        from izvodjenje i
                        join potrebni_alati pa
                            on i.id_ekspriment = pa.id_ekspriment
                           and i.rb_izvodjenja = pa.rb_izvodjenja
                        group by i.id_laboratorija
                    )
                    select 
                        l.id_laboratorija,
                        coalesce(anr.broj_alata_na_raspolaganju, 0) as broj_alata_na_raspolaganju,
                        coalesce(ka.broj_koriscenih_alata, 0) as broj_koriscenih_alata,
                        (
                            select count(distinct i2.id_laboratorija)
                            from izvodjenje i2
                            join potrebni_alati pa2
                                on i2.id_ekspriment = pa2.id_ekspriment
                               and i2.rb_izvodjenja = pa2.rb_izvodjenja
                            where not exists (
                                select 1
                                from alat a2
                                where a2.id_laboratorija = i2.id_laboratorija
                                  and a2.id_alat = pa2.id_alat
                            )
                        ) as broj_laboratorija_bez_svih_alata
                    from laboratorija l
                    left join alati_na_raspolaganju anr
                        on l.id_laboratorija = anr.id_laboratorija
                    left join korisceni_alati ka
                        on l.id_laboratorija = ka.id_laboratorija
                    """;

            PreparedStatement preparedStatement = connection.prepareStatement(query);
            ResultSet resultSet = preparedStatement.executeQuery();

            System.out.println("Rezultati zadatka vezba:");

            while (resultSet.next()) {
                int idLaboratorija = resultSet.getInt("id_laboratorija");
                int brojNaRaspolaganju = resultSet.getInt("broj_alata_na_raspolaganju");
                int brojKoriscenihAlata = resultSet.getInt("broj_koriscenih_alata");
                int brojLaboratorijaBezSvihAlata = resultSet.getInt("broj_laboratorija_bez_svih_alata");

                System.out.printf("%-18d %-30d %-25d %-30d%n",
                        idLaboratorija,
                        brojNaRaspolaganju,
                        brojKoriscenihAlata,
                        brojLaboratorijaBezSvihAlata
                );
            }

            resultSet.close();
            preparedStatement.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}