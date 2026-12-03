
# Esercizio 1

## A
### a)
Verifichiamo quali relazioni asintotiche sono vere: 
$$\sqrt nlogn + \sqrt{logn}= O(n)$$
facciamo il limite: 

$$\lim_{n \rightarrow \infty} \frac{\sqrt nlogn+\sqrt{logn}}{n}$$
Dividiamo la frazione ottenendo: 
$$\lim_{n \to \infty} \frac{\sqrt nlogn}{n}+\frac{\sqrt{logn}}{n}$$

Sappiamo che $logn < n^{\alpha}  \ \ \ \ \ \ \forall \alpha \gt 0$ *

Dunque semplificando otteniamo: 
$$\lim_{n \to \infty}{n^{\frac{1}{2}-1}} = n^{\frac{-1}{2}} \to 0$$
La seconda parte, come abbiamo scritto sopra * tenderà anch'essa a 0. 
Quindi la relazione è **vera**. 

### b)
$$\sqrt{logn}=\omega(loglogn)$$
poniamo $t=logn$: 
$$\sqrt t = \omega(logt)$$
ora facciamo il rapporto tra i due e otteniamo: 
$$\lim_{n \to \infty} \frac{\sqrt t}{logt} \to \infty$$
Sappiamo che le potenze di una variabile crescono più velocemente dei logaritmi, quindi questa relazione è **vera**. 

### c)

$$n^{2.5}=\Theta(\frac{n^3+logn}{\sqrt n})$$
Per verificarla, consideriamo prima la RHS: 
$$\lim_{n \to \infty} \frac{n^3+logn}{\sqrt n}$$
Semplificando otteniamo: 
$$\lim_{n \to \infty}=n^{\frac{5}{2}}$$
il rapporto tra il logaritmo e la radice di n tende a 0, quindi non la scrivo. 
E qui rimane $n^{2.5}=\Theta(n^{\frac{5}{2}})$, dunque anche questa relazione è **vera**. 

### d) 
$$2^{\frac{1}{2}n}=o(2^n)$$
Facciamo il limite: 
$$\lim_{n \to \infty} \frac{2^{\frac{1}{2}n}}{2^n}$$
A basi uguali possiamo lavorare sugli esponenti: 
$$\frac{n}{2}-n=-\frac{n}{2}$$
Quindi il limite tende a 0 e anche questa relazione è **vera**. 

## B
### a)
$T(n)=3T(\frac{n}{27})+3\sqrt n$

Possiamo applicare il teorema master:
$a = 3$
$b=27$
$f(n)=3\sqrt n$

Ora calcoliamo: 
$$n^{log_ba}=n^{log_{27}3}$$
Confrontiamo: 
$$\lim_{n \to \infty} \frac{n^{\frac{1}{3}}}{n^{\frac{1}{2}}} \to 0$$

Siamo nel terzo caso del teorema master, dobbiamo verificare che: 
$$af(n/b)\leq c(f(n)$$
$$3\sqrt{\frac{n}{27}} \leq 9\sqrt n$$
Dividiamo entrambi i membri per $3\sqrt n$ e otteniamo
$$\frac{3}{\sqrt 3} \leq c$$
Quindi la conclusione è: 
$$T(n)=\Theta(n)$$
### b)
$$T(n)=T(n-2)+n$$
Qui non possiamo applicare il teorema master: 

$$T(n-2)=T(n-4)+(n-2)$$
Continuando: 
$$T(n-4)=T(n-6)+(n-4)$$
Quindi: 
$$T(n)=T(n-6)+T(n-4)+T(n-2)+(n-4)+(n-2)+n$$
Dopo $k$ iterazioni otteniamo: 
$$T(n)=T(n-2k)+\sum_{i=0}^{k-1}(n-2i)$$

Per arrivare al caso base, abbiamo: 
$n-2k=0 \rightarrow \frac{n}{2}=k$ 

Sostituiamo all'interno dell'equazione di ricorrenza precedente: 
$$T(n)=T(0)+\sum_{i=0}^{\frac{n}{2}-1}(n-2i)$$La sommatoria diventa: 
$$\frac{(n+2)\cdot(\frac{n}{2})}{2}$$
Semplificando otteniamo: 
$$\frac{n(n+2)}{4}$$
Dunque $T(n) = \Theta(n^2)$

## C

Quale algoritmo useresti e quanto costa se devi: 

- **Ordinare $n$ caratteri dell'alfabeto italiano?**

Userei **Counting Sort**, perché l'alfabeto italiano ha un numero limitato e fisso di caratteri. La complessità ha costo $O(n)$ per il conteggio e la ricostruzione dell'array ordinato costa $O(n+21)$
Quindi: 
$$T(n)=O(n+21)=O(n)$$

- **Capire se un grafo diretto ammette un ordinamento topologico**
Userei una DFS , utilizzando tre stati per nodo, se durante la DFS troviamo un nodo che collega a un nodo attualmente nella ricorsione DFS abbiamo individuato un ciclo diretto. 
Quindi: 
- Se troviamo un ciclo, non esiste un ordinamento topologico.
- Se non troviamo cicli, esiste un ordinamento topologico. 
La complessità è: 
$$O(|V|+|E|)$$
- **Dato un grafo non orientato e non pesato, calcolare tutte le eccentricità dei nodi**
Userei una BFS ripetuta su tutti i nodi, la BFS da sola ha complessità $O(|V|+|E|)$, quindi ripetendola per tutti i nodi: 
$$O(|V|(|V|+|E|))$$
- **Dato un grafo diretto G con pesi positivi sugli archi, un nodo s e un valore L, dire se esiste un nodo t la cui distanza verso s è esttamente $L$**. 
Userei Dijkstra, calcolando le distanze verso s e non partendo da s. 
1. Invertiamo gli archi del grafo. 
2. Eseguiamo Dijkstra sul grafo invertito, partendo da s. 
3. Per ogni nodo $t$, controlliamo se la distanza calcolata è esattamente $L$. 
4. Se almeno un nodo soddisfa la condizione restituiamo `true`, `false` altrimenti. 
Complessità: 
$$O((n+m)logn)$$




