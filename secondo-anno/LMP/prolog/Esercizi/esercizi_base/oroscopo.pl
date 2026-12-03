/*
Abbiamo individuato un business molto interessante: vendere sogni alle persone. Si vuol far credere che il 
futuro delle persone dipenda dall’uso delle vocali all’interno dell’oroscopo per il loro segno zoodiacale. La 
giornata è positiva se nell’oroscopo la frequenza media delle vocali è esattamente uguale alla frequenza 
media delle consonanti. 
Si vuole dunque definire un predicato prolog che consenta di calcolare la frequenza media delle vocali e 
quella delle consonanti e di un altro che poi permetta di dire se una giornata è fortunata
*/

vocale("a"). 
vocale("e").
vocale("i"). 
vocale("o"). 
vocale("u"). 


frequenza([], 0, 0).

frequenza([H|T], Vocali, Consonanti):-
    vocale(H),
    !, 
    frequenza(T, M, Consonanti),
    Vocali is M+1.
    

frequenza([_|T], Vocali, Consonanti):-
    frequenza(T, Vocali, N),
    Consonanti is N+1.



