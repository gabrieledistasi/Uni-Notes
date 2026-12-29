# Esercizio 1. 

## A.

Notazione asintotica. Dire quali delle seguenti relazioni asintotiche sono vere:
### A: 

$$\sqrt{n}+\sqrt{logn} = O(n^{2/3})$$
Per verificare la notazione asintotica valutiamo il limite: 
$$\lim_{n \to +\infty}\frac{f(n)}{g(n)}=\lim_{n \to +\infty} \frac{n^{\frac{1}{2}}}{n^{\frac{2}{3}}}+\frac{\sqrt{logn}}{n^{\frac{2}{3}}}$$
Sapendo che $n^{\alpha} \gt logn$ possiamo trascurare il secondo termine approssimandolo a 0. 
Nel primo termine invece otteniamo: 
$$\lim_{n \to +\infty}\frac{1}{n^{\frac{1}{6}}} \rightarrow 0$$
Sapendo che $f(n)$ è $O(g(n))$ se $\exists c \gt 0, n_0 \geq 0$      con $0 \leq f(n) \leq c\cdot g(n) \ \ \ \ \ \forall n\geq n_0$
Possiamo allora concludere che questa relazione è vera. 

### B: 
$$\sqrt{logn}=\Theta(log\sqrt{n})$$
Il limite da calcolare è: 
$$\lim_{n \to \infty}\frac{f(n)}{g(n)}=\lim_{n\to \infty}\frac{\sqrt{logn}}{log\sqrt{n}}$$
Applicando la proprietà dei logaritmi sappiamo che: 
$$\lim_{n \to +\infty} \frac{(logn)^{\frac{1}{2}}}{\frac{1}{2}logn}$$
semplificando otteniamo: 
$$\lim_{n \to \infty}\frac{1}{2}\cdot\frac{1}{(logn)^{\frac{1}{2}}} \to 0$$
Da questo possiamo concludere che la relazione asintotica è falsa, poiché $\sqrt{logn}$ = $O(log\sqrt{n})$

### C:

$$n^{2.5}=\Theta(\frac{n^3+logn}{\sqrt{n}})$$
possiamo riscrivere $g(n)$ come: 
$$n^{\frac{5}{2}}$$
Poiché sappiamo che $logn < n^\alpha$ il secondo termine è trascurabile

Scriviamo il limite come: 

$$\lim_{n \to \infty} \frac{n^{2.5}}{n^{\frac{5}{2}}}$$
E poiché $2.5 = \frac{5}{2}$ il limite tende a 1, rendendo vera questa relazione

### D: 
$$2^n=\Theta(3^n)$$
Il limite: 
$$\lim_{n \to \infty} \frac{2^n}{3^n}$$
è possibile riscriverlo come: 
$$\lim_{n \to \infty} (\frac{2}{3})^n$$
Poiché $\frac{2}{3} < 1$ ad infinito il limite tende a 0, questo significa che questa relazione è falsa.


## B.
### 1: 
Equazioni di ricorrenza. Fornire la soluzione asintotica alle seguenti relazioni di ricorrenza:
$$T(n)=16T(\frac{n}{2})+n^3$$

Per la forma di tale equazione di ricorrenza è possibile applicare il teorema master: 
Con $a=16, b=2 \ e \ f(n)=n^3$

confrontiamo $n^{log_2 16} \ e \ n^3$ e otteniamo: 
$$\lim_{n \to \infty} \frac{n^3}{n^4}=n=0$$
Quindi sappiamo $f(n)$ è $o(g(n))$, ci troviamo nel primo caso del teorema master, 
e dunque possiamo concludere che $T(n) = \Theta(n^4)$

### 2: 
$$T(n)=T(n-2)+n^3$$
In questo caso non abbiamo la possibiltà di applicare il teorema master, 
$$T(n-2)=T(n-4)+(n-2)^3 \\ T(n-4)=T(n-6)+(n-4)^3$$

Dopo k iterazioni otteniamo: 
$$T(n)=T(n-2k)+\sum_{i=0}^{k-1}(n-2i)^3$$
Per il caso base, calcoliamo $n-2k=0$, il che significa che $k=\frac{n}{2}$: 
Quindi possiamo riscrivere: 
$$T(0)=T(0)+\sum_{i=0}^{\frac{n}{2}-1}(n-2i)^3$$
E sapendo che la formula dei primi n cubi è $$(\frac{n(n+1))}{2})^2$$
con $n/2$ la formula diventa: 
$$(\frac{(n^2/4)}{2})^=\frac{n^4}{64}$$
Quindi otteniamo: 
$$T(n)=\Theta(n^4)$$


## C.
algoritmi e complessità. Quale algoritmo useresti e quanto costa se devi:

#### • costruire un heap binario a partire da n numeri:
Costruisco un heap binario con Build-Heap con approccio bottom-up è $\Theta(n)$

#### • Restituire tutte le chiavi di un BST ordinate in ordine decrescente:
Userei una visita in ordine inverso con complessità $\Theta(n)$ 

#### • Dato un grafo non orientato e non pesato, capire se esiste un cammino fra ogni coppia di nodi:
Una BFS mi permette di capire se il grafo è connesso oppure no, se restituisce tutti i nodi del grafo allora lo è, altrimenti il grafo non è connesso, la complessità di questa operazione dipende solo dalla BFS O(n+m)
#### • Dato un grafo G non orientato e pesato e k + 1 nodi s1 , . . . , sk e t, quale nodo $s_i$ è il più vicino a t:
Eseguo Dijkstra partendo da t, ottengo le distanze minime verso tutti i nodi raggiungibili, considero solo i nodi $s_1,\dots,s_k$ e restituiamo quello con distanza minima. 
Il costo di tale operazione è: 
$$O((n+m)logn)$$

# Esercizio 2
Avete una bancarella di libri usati con cui volete partecipare al mercato di quartiere. Il mercato
si svolge lungo una via divisa in n segmenti chiamati posteggi. Il costo per affittare il posteggio
i-esimo è ci . La vostra bancarella ha bisogno di k posteggi consecutivi.
Progettare un algoritmo che calcola la soluzione di costo minimo in cui installare la vostra banca-
rella. L’algoritmo deve avere complessità di complessità O(n) indipendentemente dal valore di k.1
Si fornisca lo pseudocodice dettagliato dell’algoritmo.


## Svolgimento
### **Idea dell'algoritmo**

Un approccio ingenuo consiste nel calcolare la somma di ogni possibile sequenza di \(k\) elementi. Questo richiederebbe \(O(nk)\) operazioni.

Per migliorare l'efficienza utilizziamo la tecnica della **finestra scorrevole**:

1. Calcoliamo la somma dei primi \(k\) elementi.
    
2. Memorizziamo questa somma nella variabile `min`.
    
3. Spostiamo la finestra di una posizione verso destra.
    
4. Per aggiornare la somma:
    
    - sottraiamo l'elemento che esce dalla finestra;
        
    - aggiungiamo l'elemento che entra nella finestra.
    
5. Confrontiamo la nuova somma con `min` e aggiorniamo il minimo se necessario.
    
6. Ripetiamo fino alla fine dell'array.
    

### **Formula di aggiornamento**

Se `i` rappresenta l'indice dell'elemento che entra nella finestra:

 $$ somma = somma - C[i-k] + C[i] $$

### Pseudocodice


```
trovaAffittoMinimo(C, k): 
Sia C un array di n elementi
somma = C[0]+C[1]+...+C[k-1]
min = somma
i = k

while i < n: 
	somma = somma - C[i-k]+C[i]
	if somma < min then min = somma
	
	i = i+1

return min
```


# Esercizio 3

Dovete recuperare un tesoro in un complesso di grotte subacquee. Le grotte sono n e per ogni coppia di grotte x e y conoscete i secondi necessari w(x, y) per nuotare da x a y o viceversa. Il posto non permette di indossare bombole di ossigeno e voi riuscite a nuotare senza respirare per al più ∆ secondi. Fortunatamente ogni grotta contiene delle camera d’aria dove è possibile respirare. Voi vi immergete nella grotta s e il tesoro si trova nella grotta t. Progettate un algoritmo efficiente che decida se è possibile recuperare il tesoro

## Svolgimento
#### Idea dell'algoritmo
Poiché ogni grotta contiene una camera d'aria, possiamo recuperare ossigeno ogni volta che raggiungiamo una grotta. Pertanto, è sufficiente verificare l'esistenza di un cammino da s a t in cui ogni arco abbia peso minore o uguale a $\Delta$. Possiamo eseguire una BFS considerando esclusivamente gli archi che rispettano tale condizione. 

```
TrovaTesoro(G, s, t, Δ):

    inizializza BFS da s

    while la coda non è vuota:
        u = estrai dalla coda

        for ogni vicino v di u:
            if w(u,v) <= Δ AND v non visitato:
                marca v come visitato
                inserisci v nella coda

    if t è stato visitato:
        return true
    else:
        return false
```
