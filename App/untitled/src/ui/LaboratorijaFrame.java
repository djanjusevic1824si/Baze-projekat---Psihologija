package ui;

import dao.IstrazivacDAO;
import dao.LaboratorijaDAO;
import model.Istrazivac;
import model.Laboratorija;

import javax.swing.*;
import java.awt.*;
import java.awt.event.MouseAdapter;
import java.awt.event.MouseEvent;
import java.util.List;
import javax.swing.table.DefaultTableModel;

public class LaboratorijaFrame extends JFrame {

    private JTable laboratorijaTable;
    private JTable istrazivaciTable;
    private JButton loadButton;

    public LaboratorijaFrame() {
        this.setTitle("Aplikacija");
        this.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        this.setResizable(false);
        this.setSize(1000, 700);
        this.setLayout(new BorderLayout());

        loadButton = new JButton("Uticaj labortorije");
        laboratorijaTable = new JTable();
        istrazivaciTable = new JTable();

        JSplitPane splitPane = new JSplitPane(
                JSplitPane.VERTICAL_SPLIT,
                new JScrollPane(laboratorijaTable),
                new JScrollPane(istrazivaciTable)
        );

        splitPane.setDividerLocation(350);

        this.add(loadButton, BorderLayout.NORTH);
        this.add(splitPane, BorderLayout.CENTER);

        loadButton.addActionListener(e -> loadLaboratorije());

        laboratorijaTable.addMouseListener(new MouseAdapter() {
            @Override
            public void mouseClicked(MouseEvent e) {
                int selectedRow = laboratorijaTable.getSelectedRow();

                if(selectedRow != -1) {
                    int labId = (int) laboratorijaTable.getValueAt(selectedRow, 0);
                    loadIstraivaciForLabId(labId);
                }
            }
        });

        this.setVisible(true);
    }

    private void loadLaboratorije() {
        LaboratorijaDAO laboratorijaDAO = new LaboratorijaDAO();
        List<Laboratorija> laboratorije = laboratorijaDAO.getAllLaboratorije();

        String[] columns = {"ID", "Naziv", "Lokacija", "Tip", "Kapacitet"};
        DefaultTableModel model = new DefaultTableModel(columns, 0);

        for(Laboratorija l : laboratorije) {
            Object[] row = {
                    l.getId(),
                    l.getNaziv(),
                    l.getLokacija(),
                    l.getTip(),
                    l.getKapacitet()
            };

            model.addRow(row);
        }

        laboratorijaTable.setModel(model);
    }

    private void loadIstraivaciForLabId(int labId) {
        IstrazivacDAO istrazivacDAO = new IstrazivacDAO();
        List<Istrazivac> istrazivaci = istrazivacDAO.getIstrazivacFromLabId(labId);

        String[] columns = {"ID", "Ime", "Prezime", "Email", "Zvanje", "Oblast", "Kvalifikacije", "Iskustvo"};
        DefaultTableModel model = new DefaultTableModel(columns, 0);

        for(Istrazivac i : istrazivaci) {
            Object[] row = {
                    i.getId(),
                    i.getIme(),
                    i.getPrezime(),
                    i.getEmail(),
                    i.getZvanje(),
                    i.getOblast(),
                    i.getKvalifikacije(),
                    i.getIskustvo()
            };

            model.addRow(row);
        }

        istrazivaciTable.setModel(model);
    }
}
