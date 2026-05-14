package dao;


import db.DataBaseConnection;
import model.Istrazivac;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class IstrazivacDAO {
    public List<Istrazivac> getIstrazivacFromLabId(int labId) {
        List<Istrazivac> istrazivaci = new ArrayList<>();

        try {
            Connection connection = DataBaseConnection.getConnection();
            String query = "SELECT DISTINCT \n" +
                    "    i.id_istrazivac,\n" +
                    "    i.ime,\n" +
                    "    i.prezime,\n" +
                    "    i.email,\n" +
                    "    i.zvanje,\n" +
                    "    i.oblast,\n" +
                    "    i.kvalifikacije,\n" +
                    "    i.iskustvo\n" +
                    "FROM Laboratorija l\n" +
                    "JOIN Izvodjenje izv \n" +
                    "    ON l.id_laboratorija = izv.id_laboratorija\n" +
                    "JOIN Angazovanje_izvodjaca ai \n" +
                    "    ON ai.rb_izvodjenja = izv.rb_izvodjenja\n" +
                    "   AND ai.id_ekspriment = izv.id_ekspriment\n" +
                    "JOIN Istrazivac i\n" +
                    "    ON i.id_istrazivac = ai.id_istrazivac\n" +
                    "WHERE l.id_laboratorija = ?;";

            PreparedStatement statement = connection.prepareStatement(query);
            statement.setInt(1, labId);

            ResultSet resultSet = statement.executeQuery();

            while(resultSet.next()){
                Istrazivac istrazivac = new Istrazivac(
                        resultSet.getInt("id_istrazivac"),
                        resultSet.getString("ime"),
                        resultSet.getString("prezime"),
                        resultSet.getString("email"),
                        resultSet.getString("zvanje"),
                        resultSet.getString("oblast"),
                        resultSet.getString("kvalifikacije"),
                        resultSet.getString("iskustvo")
                );

                istrazivaci.add(istrazivac);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return istrazivaci;
    }
}
