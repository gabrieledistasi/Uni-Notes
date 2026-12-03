
public class Ristorante extends Attivita {

    private String partitaIVA;
    private Categoria categoria;

        public Ristorante(String partitaIVA, Categoria categoria, String sede, int anno) {

            super(sede, anno);
            this.partitaIVA = partitaIVA;
            this.categoria = categoria;
            
        }


    }
