

concatena([], L, L).
concatena([H|T], L, [H|R]) :-
    concatena(T, L, R).


permutata([], []).
permutata([H|T], L) :-
    concatena(Prima, [H|Dopo], L),     
    concatena(Prima, Dopo, L1),        
    permutata(T, L1).



estrai_colonna([], [], []).
estrai_colonna([[H|T]|MatriceRestante], [H|RestoColonna], [T|CodaRestante]) :-  
    estrai_colonna(MatriceRestante, RestoColonna, CodaRestante).

trasposta([[]|_], []).               
trasposta(Matrice, [C|MatriceTrasposta]) :-   
    estrai_colonna(Matrice, C, MatriceRestante),
    trasposta(MatriceRestante, MatriceTrasposta).   



controlla_righe([]).
controlla_righe([H|T]) :-
controlla_righe([H|T]) :-  
    permutata([1,2,3,4,5,6,7,8,9], H),
    controlla_righe(T).

controlla_colonne(Campo_Sudoku) :-
    trasposta(Campo_Sudoku, SudokuRivoltato),
    controlla_righe(SudokuRivoltato).

controlla_quadrati([]).
controlla_quadrati([R1,R2,R3|Altre]) :-         
    controlla_fascia(R1, R2, R3),               
    controlla_quadrati(Altre).

controlla_fascia([], [], []).                   
controlla_fascia([A1,A2,A3|RA], [B1,B2,B3|RB], [C1,C2,C3|RC]) :-
    permutata([1,2,3,4,5,6,7,8,9], [A1,A2,A3,B1,B2,B3,C1,C2,C3]),   
    controlla_fascia(RA, RB, RC).



risolvi_sudoku(Campo_Sudoku) :-
    controlla_righe(Campo_Sudoku),
    controlla_quadrati(Campo_Sudoku),
    controlla_colonne(Campo_Sudoku).






    
