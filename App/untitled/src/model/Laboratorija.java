package model;

public class Laboratorija {
    private int id;
    private String naziv;
    private String lokacija;
    private String tip;
    private int kapacitet;

    public Laboratorija(int id, String naziv, String lokacija, String tip, int kapacitet) {
        this.id = id;
        this.naziv = naziv;
        this.lokacija = lokacija;
        this.tip = tip;
        this.kapacitet = kapacitet;
    }

    @Override
    public String toString() {
        return id + " | " + naziv + " | " + lokacija + " | " + tip + " | " + kapacitet;
    }

    public int getId() {
        return id;
    }

    public String getNaziv() {
        return naziv;
    }

    public String getLokacija() {
        return lokacija;
    }

    public String getTip() {
        return tip;
    }

    public int getKapacitet() {
        return kapacitet;
    }
}
