%data una scacchiera nxn, vogliamo inserire 8 regine sulla scacchiera in modo che nessuna possa catturare un altra regina

permutata(X, X).

permutata([H|T], L):-
    append(Prima, [H|Dopo], L), 
    append(Prima, Dopo, PT), 
    permutata(T, PT).


regine(Scacchiera):-
    permutata([1, 2, 3, 4, 5, 6, 7, 8], Scacchiera), 

sicura([]).
sicura([Regina|AltreRegine]):-
    nonAttacca(Regina, AltreRegine, 1), 
    sicura(AltreRegine). 

nonAttacca(Regina, [ReginaVicina|_], D):-
    ReginaVicina is Regina+D, 
    !, 
    fail. 

nonAttacca(Regina, [ReginaVicina|_], D):-
    ReginaVicina is Regina-D, 
    !, 
    fail. 

nonAttacca(Regina, [ReginaVicina|_], D):-
    ND is D+1
    nonAttacca(Regina, altre, ND). 
    
    



