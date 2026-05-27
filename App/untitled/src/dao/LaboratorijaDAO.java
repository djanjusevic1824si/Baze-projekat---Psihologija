package dao;

import db.DataBaseConnection;
import model.Laboratorija;

import java.security.spec.ECField;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class LaboratorijaDAO {
    public List<Laboratorija> getAllLaboratorije() {
        List<Laboratorija> laboratorije = new ArrayList<>();

        try {
            Connection connection = DataBaseConnection.getConnection();
            String query = "SELECT * FROM laboratorija";
            Statement statement = connection.createStatement();
            ResultSet resultSet = statement.executeQuery(query);

            while (resultSet.next()) {
                Laboratorija laboratorija = new Laboratorija(
                        resultSet.getInt("id_laboratorija"),
                        resultSet.getString("naziv"),
                        resultSet.getString("adresa"),
                        resultSet.getString("grad"),
                        resultSet.getString("tip"),
                        resultSet.getInt("kapacitet")
                );

                laboratorije.add(laboratorija);
            }

            connection.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return laboratorije;
    }
}
