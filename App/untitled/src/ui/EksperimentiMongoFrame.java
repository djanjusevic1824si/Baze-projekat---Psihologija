package ui;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import db.MongoConnection;
import org.bson.Document;

import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import java.awt.*;
import java.util.ArrayList;
import java.util.List;

public class EksperimentiMongoFrame extends JFrame {

    private JTable eksperimentiTable;
    private JTextArea detaljiArea;
    private List<Document> dokumenti = new ArrayList<>();

    public EksperimentiMongoFrame() {
        setTitle("Zavrseni eksperimenti - detalji");
        setSize(1000, 650);
        setLocationRelativeTo(null);
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);

        eksperimentiTable = new JTable();
        detaljiArea = new JTextArea();
        detaljiArea.setEditable(false);
        detaljiArea.setFont(new Font("Monospaced", Font.PLAIN, 13));

        JSplitPane splitPane = new JSplitPane(
                JSplitPane.HORIZONTAL_SPLIT,
                new JScrollPane(eksperimentiTable),
                new JScrollPane(detaljiArea)
        );
        splitPane.setDividerLocation(500);

        add(splitPane, BorderLayout.CENTER);

        ucitajEksperimente();

        eksperimentiTable.getSelectionModel().addListSelectionListener(e -> {
            int row = eksperimentiTable.getSelectedRow();
            if (row >= 0 && row < dokumenti.size()) {
                prikaziDetalje(dokumenti.get(row));
            }
        });

        setVisible(true);
    }

    private void ucitajEksperimente() {
        try {
            MongoDatabase db = MongoConnection.getDatabase();
            MongoCollection<Document> collection =
                    db.getCollection("rezultati_eksperimenata");

            String[] columns = {"Rb. izvodjenja", "ID eksperimenta", "Naziv"};
            DefaultTableModel model = new DefaultTableModel(columns, 0);

            for (Document doc : collection.find()) {
                dokumenti.add(doc);
                model.addRow(new Object[]{
                        doc.getInteger("rb_izvodjenja"),
                        doc.getInteger("id_ekspriment"),
                        doc.getString("naziv_eksperimenta")
                });
            }

            eksperimentiTable.setModel(model);

        } catch (Exception e) {
            JOptionPane.showMessageDialog(this,
                    "Greska pri povezivanju sa MongoDB: " + e.getMessage(),
                    "Greska", JOptionPane.ERROR_MESSAGE);
        }
    }

    private void prikaziDetalje(Document doc) {
        StringBuilder sb = new StringBuilder();

        sb.append("=== OSNOVNI PODACI ===\n");
        sb.append("Redni broj izvodjenja: ").append(doc.getInteger("rb_izvodjenja")).append("\n");
        sb.append("ID eksperimenta:       ").append(doc.getInteger("id_ekspriment")).append("\n");
        sb.append("Naziv:                 ").append(doc.getString("naziv_eksperimenta")).append("\n\n");

        Document kval = (Document) doc.get("kvalitativni_rezultati");
        if (kval != null) {
            sb.append("=== KVALITATIVNI REZULTATI ===\n");
            sb.append("Opste opservacije:\n  ").append(kval.getString("opste_opservacije")).append("\n\n");
            sb.append("Ponasanje ucestvnika:\n  ").append(kval.getString("ponasanje_ucestvnika")).append("\n\n");
            sb.append("Zakljucak istrazivaca:\n  ").append(kval.getString("zakljucak_istrazivaca")).append("\n\n");
        }

        Document kvant = (Document) doc.get("kvantitativni_rezultati");
        if (kvant != null) {
            sb.append("=== KVANTITATIVNI REZULTATI ===\n");
            sb.append("Prosecna vrednost sesija:      ").append(kvant.getDouble("prosecna_vrednost_sesija")).append("\n");
            sb.append("Prosecno vreme reakcije (ms):  ").append(kvant.getInteger("prosecno_vreme_reakcije_ms")).append("\n");
            sb.append("Procenat tacnih odgovora (%):  ").append(kvant.getDouble("procenat_tacnih_odgovora")).append("\n");
            sb.append("Nivo stresa (1-10):            ").append(kvant.getDouble("nivo_stresa_skala_1_10")).append("\n\n");
        }

        sb.append("=== PREPORUKE ===\n");
        sb.append(doc.getString("preporuke")).append("\n");

        detaljiArea.setText(sb.toString());
        detaljiArea.setCaretPosition(0);
    }
}