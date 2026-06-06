package db;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import org.bson.Document;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.Arrays;
import java.util.List;
import java.util.Random;

public class MongoDataInserter {

    public static void insertAll() {
        try {
            MongoDatabase db = MongoConnection.getDatabase();
            MongoCollection<Document> collection = db.getCollection("rezultati_eksperimenata");
            collection.drop();

            Connection conn = DataBaseConnection.getConnection();
            Statement stmt = conn.createStatement();

            ResultSet rs = stmt.executeQuery(
                    "SELECT i.rb_izvodjenja, i.id_ekspriment, e.naziv, " +
                            "r.zakljucak, r.prosecna_vrednost " +
                            "FROM izvodjenje i " +
                            "JOIN ekspriment e ON i.id_ekspriment = e.id_ekspriment " +
                            "JOIN rezultat_eksprimenta r " +
                            "ON r.rb_izvodjenja = i.rb_izvodjenja " +
                            "AND r.id_ekspriment = i.id_ekspriment " +
                            "WHERE i.status = 'Zavrsen'"
            );

            Random rand = new Random();

            List<String> opservacije = Arrays.asList(
                    "Ucestvnici su pokazali visok nivo koncentracije tokom sesija.",
                    "Primecena je znacajna varijabilnost u odgovorima izmedju ucestvnika.",
                    "Vecina ucestvnika je zavrsila zadatke u predvidjenom roku.",
                    "Uocen je efekat umora u kasnijim sesijama eksperimenta.",
                    "Ucestvnici su bili motivisani i kooperativni tokom celog trajanja."
            );

            List<String> ponasanja = Arrays.asList(
                    "Ucestvnici su pokazivali znake anksioznosti na pocetku, koji su splasli tokom sesija.",
                    "Grupna dinamika je pozitivno uticala na individualne rezultate.",
                    "Primecena je adaptacija strategija resavanja tokom uzastopnih sesija.",
                    "Pojedini ucestvnici su pokazali izrazitu perseveraciju pri tezim zadacima.",
                    "Socijalna facilitacija je uocena kod ucestvnika koji su radili u parovima."
            );

            List<String> preporuke = Arrays.asList(
                    "Preporucuje se prosirenje uzorka u narednoj fazi istrazivanja.",
                    "Potrebno je kontrolisati varijablu spoljasnje motivacije u buducim studijama.",
                    "Predlaze se uvodjenje kontrolne grupe radi jaceg dokaza kauzalnosti.",
                    "Vredi razmotriti longitudinalni dizajn za pracenje dugorocnih efekata.",
                    "Preporucuje se replikacija studije sa razlicitim demografskim grupama."
            );

            while (rs.next()) {
                int rbIzv = rs.getInt("rb_izvodjenja");
                int idEksp = rs.getInt("id_ekspriment");
                String naziv = rs.getString("naziv");
                String zakljucak = rs.getString("zakljucak");
                double prosek = rs.getDouble("prosecna_vrednost");

                Document doc = new Document()
                        .append("rb_izvodjenja", rbIzv)
                        .append("id_ekspriment", idEksp)
                        .append("naziv_eksperimenta", naziv)
                        .append("kvalitativni_rezultati", new Document()
                                .append("opste_opservacije", opservacije.get(rand.nextInt(opservacije.size())))
                                .append("ponasanje_ucestvnika", ponasanja.get(rand.nextInt(ponasanja.size())))
                                .append("zakljucak_istrazivaca", zakljucak)
                        )
                        .append("kvantitativni_rezultati", new Document()
                                .append("prosecna_vrednost_sesija", prosek)
                                .append("prosecno_vreme_reakcije_ms", 200 + rand.nextInt(400))
                                .append("procenat_tacnih_odgovora", Math.round((50 + rand.nextDouble() * 50) * 10.0) / 10.0)
                                .append("nivo_stresa_skala_1_10", Math.round((1 + rand.nextDouble() * 9) * 10.0) / 10.0)
                        )
                        .append("preporuke", preporuke.get(rand.nextInt(preporuke.size())));

                collection.insertOne(doc);
            }

            rs.close();
            stmt.close();
            conn.close();

            System.out.println("MongoDB podaci uspesno uneti.");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}