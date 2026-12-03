%scrivere un predicato trasposta(Matrice, MatriceTrasposta) che è vero se MatriceTrasposta è la trasposta di Matrice

estrai_colonna([], [], []). 
estrai_colonna([[H|T]|MatriceRestante], [H|RestoColonna], [T|CodaRestante]):-
    estrai_colonna(MatriceRestante, RestoColonna, CodaRestante).

trasposta([[]|_], []). 
trasposta(Matrice, [C|MatriceTrasposta]):-
    estrai_colonna(Matrice, C, MatriceRestante), 
    trasposta(MatriceRestante, MatriceTrasposta). 


reverse([], []).
reverse([H|T], X):-
    reverse(T, L), 
    concatena(L, [H], X). 

controllo_can(H):-
    append(L1, [1|L2], H)
        tutti_zeri(L1).
        tutti_zeri(L2).


tutti_zeri([]).
tutti_zeri([0|T]):-
    tutti_zeri(T). 

controllo_campo([H, H|T]):-
    tutti_zeri(H), 
    controllo_campo(T).

controllo_campo([H|T]):-
    tutti_zeri(H),
    controllo_campo(T). 

controllo_campo([H, H|T]):-
    append(L, [1, 1|R], H), 
    tutti_zeri(L), 
    tutti_zeri(R).



spara(Matrice_iniziale, Matrice_stato_finale):-
    reverse(Matrice_iniziale, [H, H|T]). 
    controllo_can(H),
    controllo_campo(T), 

    ruota_orario(M, R):-
        reverse(M, MR),
        trasposta(MR, R).

    rimuovi_nemico(R)





