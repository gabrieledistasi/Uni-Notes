## Informazioni utili: tenere il tempo
La prima novità è l'introduzione di un contatore, chiamato `clock`, utilizzato durante la visita DFS. 
Per ogni nodo $v$, registriamo due valori: 
- **prev(v)**: il tempo in cui il nodo viene scoperto 
- **post(v)**: il tempo in cui il nodo viene abbandonato, cioè quando abbiamo terminato di esplorare tutti i suoi archi e i nodi raggiungibili attraverso di essi. 

Il contatore viene incrementato ogni volta che registriamo uno di questi eventi. 
Inizialmente: 
$$clock=1$$
Quando scopriamo un nodo: 
$$prev(v)=clock \\ \\ clock = clock+1$$
Quando terminiamo la visita del nodo:
$$post(v)=clock \\ \\ clock = clock+1 $$

Immaginiamo di visitare, in un grafo, il nodo A per primo: 
- All'inizio il `clock` è 1 mentre visitiamo A
- Registriamo `prev(A)=1` 
- Incrementiamo il clock
- Visitiamo i suoi nodi adiacenti
- Quando abbiamo terminato, `clock=6`
`post(A)` varrà 6, ovvero il valore del clock una volta che abbiamo visitato tutti gli archi e i nodi raggiungibili da `A`. 

## Quando non tutti i nodi sono raggiungibili
Finora abbiamo considerato una DFS a partire da un singolo nodo. 
Ma cosa succede se il grafo contiene nodi che non sono raggiungibili dal nodo iniziale?
La soluzione è eseguire la DFS più volte: 
1. Inizializziamo tutti i nodi come non marcati 
2. Scorriamo tutti i nodi
3. Se troviamo un nodo non marcato, avviamo una DFS da quel nodo 
4. Aggiungiamo l'albero ottenuto a una foresta $F$

### Esempio
Abbiamo un grafo con 8 nodi (A, B, C, D, E, F, G, H) e i relativi tempi `pre` e `post`. 
Per esempio, il nodo A presenta: 
$$pre(A)=1 \ \ \ \ \ post(A)=16 $$
Questo significa che A è stato il primo nodo scoperto e l'ultimo ad essere stato abbandonato. 
La relazione, in generale è questa:
$$pre(padre) < pre(figlio) < post(figlio) < post(padre)$$
#### Riconoscere il tipo di arco
Possiamo utilizzare i tempi `pre` e `post` per riconoscere il tipo di un arco $(u, v)$?

I tipi di arco considerati sono: 
- Archi in avanti
- Archi all'indietro 
- Archi trasversali

Se $v$ è discendente di $u$, l'arco $(u,v)$ può essere:
- **In avanti**, se collega un antenato a un discendente senza essere un arco dell'albero DFS. 
- **Di albero**, se è proprio l'arco utilizzato dalla DFS per scoprire $v$. 

Un arco $(u,v)$ è **all'indietro** quando $v$ è antenato di $u$ nell'albero DFS. 
In termini di tempi: 
$$prev(v) < prev(u) < post(u) < post(v)$$

Se gli intervalli di visita sono disgiunti, i nodi non hanno una relazione antenato-discendente: possiamo quindi avere un **arco trasversale**. 

## Riconoscere i cicli 
**Proprietà:**
>Un grafo diretto contiene un ciclo se e solo se una visita DFS rivela un arco all'indietro

Quindi per verificare se un grafo contiene cicli, possiamo: 
1. Eseguire una DFS. 
2. Controllare se viene individuato almeno un arco all'indietro. 

Questo perché se abbiamo un arco all'indietro $(u,v)$, significa che: 
- $u$ è discendente di $v$; 
- esiste già un percorso nell'albero DFS da $v$ a $u$; 
- l'arco $(u,v)$ ci permette di tornare da $v$ a $u$; 

Quindi si forma un ciclo diretto. 

Quindi se un grafo ammette un ciclo all'indietro, perché una DFS deve necessariamente trovare almeno un arco all'indietro?
Consideriamo un ciclo: 
$$v_0 \rightarrow v_1 \rightarrow \dots \rightarrow v_k \rightarrow v_0$$
La DFS scoprirà per primo un nodo nel ciclo, supponiamo $v_i$. 
Poiché esiste un percorso diretto da $v_i$ a $v_{i-1}$ la DFS raggiungerà $v_{i-1}$ prima di terminare la visita $v_i$.
Di conseguenza l'arco: 
$$(v_{i-1}, v_i)$$ sarà un arco all'indietro.

# DAG e ordinamento topologico
Introduciamo due definizioni: 

- **DAG (Directed Acyclic Graph)**: un grafo diretto che non contiene cicli diretti. 
- **Ordinamento topologico:** una funzione biettiva: 
$$\sigma : V \to \{1, 2, \dots, n\}$$
tale che per ogni arco $(u,v) \in E$: 
$$\sigma(u) < \sigma(v)$$
In parole semplici, se esiste un arco da $u$ a $v$, nell'ordinamento $u$ deve comparire prima di $v$. 

## Reti delle dipendenze 
Vediamo un'applicazione pratica dei DAG: vogliamo organizzare una serie di compiti che devono essere eseguiti rispettando determinate dipendenze. 
- **Nodi:** rappresentano i compiti da svolgere. 
- **Arco** $(u,v)$: significa che il compito $u$ deve essere eseguito prima del compito $v$. 
Il problema consiste nel trovare un ordinamento che rispetti tutte queste dipendenze. 

## Quali grafi ammettono un ordine topologico?

#### Teorema
$$G \ ammette \ un \ ordinamento \ topologico \Longleftrightarrow G \ è \ un \ DAG$$
Quindi un grafo diretto ammette un ordinamento topologico **se e solo se non contiene cicli diretti**.
Per la dimostrazione procederemo in due direzioni: 
- Se esiste un ordinamento topologico, il grafo non può contenere cicli. 
- Se il grafo è aciclico, possiamo costruire un ordinamento topologico. 

> perché un grafo con un ciclo diretto non ammette ordinamento topologico?

Supponiamo di avere un ciclo: 
$$A \rightarrow B \rightarrow C \rightarrow A$$
Per rispettare l'ordinamento topologico dovremmo avere contemporaneamente: 
$$ \sigma(A) < \sigma(B) \\ \sigma(B) < \sigma(C) \\ \sigma(C) <\sigma(A)$$
Mettendo insieme le tre condizioni: 

$\sigma(A) < \sigma(B) < \sigma(C) < \sigma(A)$

Ma questo è impossibile. 
Quindi un ciclo impedisce di costruire un nuovo ordinamento topologico. 

# Calcolare un ordinamento topologico con la DFS
L'idea è: 
1. Eseguiamo una visita DFS. 
2. Quando terminiamo la visita di un nodo $v$, registriamo il valore in `post(v)`
3. Restituiamo i nodi in **ordine decrescente rispetto ai tempi di fine visita**
La complessità, usando le liste di adiacenza, è: 
$$\Theta(n+m)$$
## Correttezza
Introduciamo la correttezza, sfruttando la proprietà degli intervalli di visita: 
- Gli archi in avanti collegano antenati a discendenti. 
- Gli archi trasversali collegano nodi con intervalli disgiunti. 
- Gli archi all'indietro non possono esistere in un DAG
Di conseguenza, ordinando i nodi per `post` decrescente, ogni arco va da un nodo che compare prima e uno che compare dopo. 

## Algoritmo alternativo per l'ordinamento topologico

#pseudocodice 
```
algoritmo ordinamentoTopologico(grafo G) --> lista
	G^--> G
	ord <-- lista vuota di vertici 
	while(esiste un vertice u senza archi entranti in G^) do
		appendi u come ultimo elemento di ord
		rimuovi da G^ il vertice u e tutti i suoi archi uscenti

	if(G^ non è diventato vuoto) then errore il grafo G non è aciclico
	return ord 
```

L'if in fondo serve perché altrimenti in G^ ogni vertice deve avere almeno un arco entrante, quindi posso trovare un ciclo percorrendo archi entranti a ritroso, e quindi G non può essere aciclico. 

L'idea dell'algoritmo è: 
1. Considerare il grafo diretto G. 
2. Individuare un nodo senza archi entranti. 
3. Inserirlo nell'ordinamento e rimuoverlo dal grafo. 
4. Ripetere fino a quando tutti i nodi sono stati rimossi. 
Se non troviamo più nodi senza archi entranti e rimangono ancora nodi nel grafo, significa che è presente un ciclo. 
La complessità è: 
$$\Theta(n+m)$$
## Simulazione dell'algoritmo alternativo

![[Pasted image 20261120124904.png|445]]

### Prima iterazione
Individuiamo un nodo senza archi entranti, in questo caso abbiamo sia C che F candidate sorgenti, scegliamo F e lo rimuoviamo dal grafo inserendolo nell'ordinamento. 
$$ord = \{F\}$$
### Seconda iterazione
Adesso ripetiamo lo stesso procedimento, prima abbiamo scelto F, ora utilizziamo C, dunque lo rimuoviamo dal grafo e lo inseriamo nell'ordinamento
$$ord=\{F, C\}$$
### Terza iterazione
Dopo aver rimosso F e C l'unico nodo senza archi entranti è A, quindi lo rimuoviamo dal grafo e lo inseriamo nell'ordinamento: 
$$ord = \{ F, C, A \}$$
### Quarta iterazione 
L'unico nodo che ha solo archi uscenti ora è B, procediamo come abbiamo fatto prima: 
$$ord = \{F, C, A, B \}$$ 
### Quinta iterazione 
Ora l'unico nodo senza archi entranti è D, continuiamo ancora: 
$$ord=\{F, C, A, B, D\}$$
### Sesta iterazione
L'unico nodo senza archi entranti è E: 
$$ord=\{F, C, A, B, D, E\}$$
### Settima iterazione
Nel grafo rimane soltanto G, quindi l'ordinamento completo sarà: 
$$ord=\{F, C, A, B, D, E, G\}$$
# Componenti fortemente connesse

## Definizione 
Una componente fortemente connessa di un grafo diretto $G=(V, E)$ è un insieme massimale di vertici $C \subseteq V$ tale che, per ogni coppia di nodi $u, v \in C$: 
- $u$ è raggiungibile da $v$
- $v$ è raggiungibile da $u$

Abbiamo due concetti importanti: 
1. **Fortemente connessa**
	Significa che ogni nodo della componente è raggiungibile da tutti gli altri nodi della stessa componente, seguendo gli archi diretti. 
2. **Massimale**
	Significa che non possiamo aggiungere altri vertici alla componente senza perdere la proprietà di forte connessione. 
### Esempio
Immaginiamo tre nodi: 
$$ A \rightarrow B \rightarrow C \rightarrow A$$
Da ogni nodo possiamo raggiungere tutti gli altri. Quindi: 
$$C=\{A, B, C\}$$
è una componente fortemente connessa. 
