%scrivere un predicato trasposta(Matrice, MatriceTrasposta) che è vero se MatriceTrasposta è la trasposta di Matrice

estrai_colonna([], [], []). 
estrai_colonna([[H|T]|MatriceRestante], [H|RestoColonna], [T|CodaRestante]):-
    estrai_colonna(MatriceRestante, RestoColonna, CodaRestante).

trasposta([[]|_], []). 
trasposta(Matrice, [C|MatriceTrasposta]):-
    estrai_colonna(Matrice, C, MatriceRestante), 
    trasposta(MatriceRestante, MatriceTrasposta). 


