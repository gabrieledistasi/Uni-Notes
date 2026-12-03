%PL01: find the last element of a list

ultimo([X], X). 
ultimo([H|T], Y):-
    ultimo(T, Y). 


%PL02: trova il penultimo elemento 

penultimo([X, _], [X]). 

penultimo([_|T], X):-
    penultimo(T, X). 



%PL03: Trova il k-esimo elemento in una lista

trovak([X|_], 1, X).

trovak([H|T], K, X):-
    N is K-1, 
    trovak(T, N, X). 

%PL04: trova la lunghezza di una lista


lunghezza([], 0). 

lunghezza([H|T], N):-
    lunghezza(T, M), 
    N is M+1.

%PL05: date due liste, scrivere un predicato che è vero se le due liste sono una l inversa dell altra

invertita([], []). 

invertita([H|T], L1):-
    concatena(X, [H], L1), 
    invertita(T, X). 

%PL06: Scrivere un predicato che è vero se, date due liste in input, esse sono palindrome. 

palindroma(L, L1):-
    invertita(L, L1), 
    L=L1.

%PL07: appiattire una lista che contiene al suo interno liste annidate

flatten([], []). 

flatten([H|T], L):-
    flatten(H, L2),
    flatten(T, L1), 
    concatena(L2, L1, L).

flatten([H|T], L):-
    flatten(T, L1), 
    concatena([H], L1, L)

%PL08: Scrivere un predicato che elimina i duplicati consecutivi in una lista
compress([], []).

compress([H|T], L):-
    compress(T, L1), 
    H \= H1,
    concatena([H], L1, L). 

% [a, a, a, b, b, b, c, c, c]

%EXTRA: rimuovi tutti i duplicati da una lista (anche non consecutivi)

senzaduplicati([], []). 
senzaduplicati([H|T], L):-
    appartiene(H, T), 
    senzaduplicati(T, L). 
    
senzaduplicati([H|T], [H|L]):-
    senzaduplicati(T, L).




    


