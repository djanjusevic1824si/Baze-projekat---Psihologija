package model;

public class Laboratorija {
    private int id;
    private String naziv;
    private String adresa;
    private String grad;
    private String tip;
    private int kapacitet;

    public Laboratorija(int id, String naziv, String adresa,  String grad, String tip, int kapacitet) {
        this.id = id;
        this.naziv = naziv;
        this.adresa = adresa;
        this.grad = grad;
        this.tip = tip;
        this.kapacitet = kapacitet;
    }

    @Override
    public String toString() {
        return id + " | " + naziv + " | " + adresa + " | " + grad + " | " + tip + " | " + kapacitet;
    }

    public int getId() {
        return id;
    }

    public String getNaziv() {
        return naziv;
    }

    public String getAdresa() {
        return adresa;
    }

    public String getGrad() {
        return grad;
    }

    public String getTip() {
        return tip;
    }

    public int getKapacitet() {
        return kapacitet;
    }
}
