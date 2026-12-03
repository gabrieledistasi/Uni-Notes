
public class Negozio extends Attivita{

    private String partitaIVA; 
    private String merceVenduta; 
    
    public Negozio(String partitaIVA, String sede, String merceVenduta, int anno){

        super( sede, anno); 
        this.partitaIVA = partitaIVA; 
        this.merceVenduta = merceVenduta; 


    }
}
