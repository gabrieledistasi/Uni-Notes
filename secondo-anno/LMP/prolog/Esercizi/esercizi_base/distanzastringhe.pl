%scrivere un predicato di distanza tra due stringhe: distanza(stringa1, stringa2, MossediTrasformazione, CostoTrasformazione)
%che è vero se: 
%Stringa1 Stringa2
%MossediTrasformazione sono le mosse necessarie per trasformare la stringa1 in stringa2 con il minimo costo 
%CostoTrasformazione è il costo della trasformazione
%Le mosse di trasformazione possibili sono le seguenti e ad ogni mossa è associato un costo. Il totale della trasformazione è la somma dei costi delle singole mosse

inv(X, Y, C):-

ins(X, Y, 5):-
    

canc(X, Y, 5):-


distanze(X, X, [], 0).

distanze(Stringa1, Stringa2, ["inv"|T], CostoTrasformazione):-
    distanze(Stringa1, Z, T, CT),
    inv(Stringa1, Z, CH),
    C is CT+CH. 

distanze(Stringa1, Stringa2, ["ins"|T], CostoTrasformazione):-
    distanze(Stringa1, Z, T, CT),
    ins(Stringa1, Z, 5), 
    C is CT+5.

distanze(Stringa1, Stringa2, ["canc"|T], CostoTrasformazione):-
    distanze(Stringa1, Z, T, CT), 
    canc(Stringa1, Z, 5),
    C is CT+5.




