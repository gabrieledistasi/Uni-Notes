
concatena([], X, X).
concatena([H|T], B, [H|T1]):-
    concatena(T, B, T1).

appartiene(X, [X|_]).
appartiene(X, [_|T]):-
    appartiene(X, T).

comuni([], _, []).
comuni([H|T], L2, [H|R]):-
    appartiene(H, L2),

    comuni(T, T1, R).

comuni(T, L2, R):-
    comuni(T, L2, R).




    
