public class ImpresaSportiva{

    private ArrayList<Sportivo> sportivi = new ArrayList<>(); 

    public void aggiungiSportivo(Sportivo sportivo){

        if(sportivo==null){
            throw new IllegalArgumentException("Errore nell'inserimento dello sportivo"); 
        }

        sportivi.add(sportivo); 
    }

    public void trovaSportivi(int N){

        int mesi = 0; 

        for (int goal: sportivo.getGoalSegnati()){
            if(goal>N){
                mesi++; 
            }
        }

        if(mesi > 0){
            System.out.println(String.format("%s %s : %d mesi %n", sportivo.getNome(), sportivo.getCognome(), mesi)); 
        }

        for(Sportivo sportivo: sportivi){
            if(sportivo.getTipologia() != tipologia.GIOCATORE){
                continue; 
            }

            if(sportivo.getGoalSegnati() >= N && sportivo.getLivelloStipendiale() >= 3){
                return sportivo; 
            }
        }
    }

}