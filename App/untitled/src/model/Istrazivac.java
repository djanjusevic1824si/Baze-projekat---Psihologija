package model;

public class Istrazivac {
    private int id;
    private String ime;
    private String prezime;
    private String email;
    private String zvanje;
    private String oblast;
    private String kvalifikacije;
    private String iskustvo;

    public Istrazivac(int id, String ime, String prezime, String email, String zvanje, String oblast, String kvalifikacije, String iskustvo) {
        this.id = id;
        this.ime = ime;
        this.prezime = prezime;
        this.email = email;
        this.zvanje = zvanje;
        this.oblast = oblast;
        this.kvalifikacije = kvalifikacije;
        this.iskustvo = iskustvo;
    }

    public int getId() {
        return id;
    }

    public String getIme() {
        return ime;
    }

    public String getPrezime() {
        return prezime;
    }

    public String getEmail() {
        return email;
    }

    public String getZvanje() {
        return zvanje;
    }

    public String getOblast() {
        return oblast;
    }

    public String getKvalifikacije() {
        return kvalifikacije;
    }

    public String getIskustvo() {
        return iskustvo;
    }
}
