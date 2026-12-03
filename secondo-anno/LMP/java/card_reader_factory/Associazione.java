
public class Associazione extends Attivita {

    private Scopo scopo;

    public Associazione(String sede, int anno, Scopo scopo) {
        super(sede, anno);
        if (scopo == null) {
            throw new IllegalArgumentException("Scopo non valido");
        }
        this.scopo = scopo;
    }

}
