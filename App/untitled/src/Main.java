import dao.ZadatakDAO;
import db.MongoDataInserter;
import ui.LoginFrame;

public class Main {
    public static void main(String[] args) {
        ZadatakDAO zadatakDAO = new ZadatakDAO();
        zadatakDAO.getZadatak();
        MongoDataInserter.insertAll();
        new LoginFrame();
    }
}