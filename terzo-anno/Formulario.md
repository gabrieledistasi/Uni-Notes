# 1.1 costanti fondamentali

| Grandezza                        | Simbolo      | Valore                    |
| -------------------------------- | ------------ | ------------------------- |
| Velocità della luce              | $c_0$        | $3\cdot 10^8$ m/s         |
| Permittività elettrica del vuoto | $\epsilon_0$ | $8.85 \cdot 10^{-12}$ F/m |
| Permeabilità magnetica del vuoto | $\mu_0$      | $4\pi \cdot 10^{-7}$ H/m  |
| Impedenza del vuoto              | $\eta_0$     | $377 \ \Omega$            |
**Pulsazione**
$$\omega = 2\pi f$$
**Lunghezza d'onda nel vuoto**
$$\lambda_0=\frac{c_0}{f}$$
**Numero d'onda**
$$\beta = \frac{2\pi}{\lambda}$$

Nota Bene: le frequenze si esprimono in Hz, non in GHz 

# 1.2 parametri dei materiali
Quando un'onda elettromagnetica attraversa un materiale, dobbiamo conoscere due proprietà: 
- Permittività elettrica $\epsilon$. 
- Permeabilità magnetica $\mu$. 
Si esprimono attraverso i valori relativi: 
$$\epsilon = \epsilon_r \epsilon_0 \\ \\ \\ \mu=\mu_r \mu_0$$
Da questi ricaviamo l'impedenza caratteristica del mezzo: 
$$\eta=\sqrt{\frac{\mu}{\epsilon}}$$
E la costante di propagazione: 
$$\beta=\omega \sqrt{\mu \epsilon}$$
Nel vuoto: 
$$\eta_0 = 377 \ \Omega$$
Distinzione importante negli esercizi su **riflessione e rifrazione**. 

## Altre grandezze 
| Grandezza                     | Formula                                        | Unità    |
| ----------------------------- | ---------------------------------------------- | -------- |
| Lunghezza d'onda              | $\lambda = \frac{u}{f}$                        | m        |
| Conducibilità elettrica       | $g = \frac{J}{E}$                              | S/m      |
| Impedenza del mezzo           | $\eta_m = \sqrt{\frac{\mu_m}{\epsilon_m}}$     | $\Omega$ |
| Velocità della luce nel vuoto | $c_0 = \frac{1}{\sqrt{\mu_0\cdot \epsilon_0}}$ | m/s      |
# 1.3 - Vettori complessi 
Nel dominio della frequenza, un vettore può essere rappresentato come: 
$$\hat{E} = E_r + jE_j$$
Dove: 
- $E_r$: parte reale
- $E_i$: parte immaginaria
- $j$: unità immaginaria, con $j^2=-1$
Il modulo è: 
$$|\hat{E}| = \sqrt{E^2_r+E^2_i}$$
Per un vettore: 
$$\hat{E} = E_r + jE_i$$

Il modulo diventa: 
$$|\hat{E}|= \sqrt{|\overrightarrow{E}_r|^2+|\overrightarrow{E}_i|^2}$$
La rappresentazione temporale è:
$$\overrightarrow{E}(t)=\overrightarrow E_r cos(\omega t) \ - \ \overrightarrow{E}_i sin(\omega t)$$
--- 
# 1.4 - Polarizzazione 

| Condizione                                                                  | Polarizzazione |
| --------------------------------------------------------------------------- | -------------- |
| $\overrightarrow{E}_r \times \overrightarrow{E}_i=0$                        | Lineare        |
| $\overrightarrow{E}_r \cdot \overrightarrow{E}_i = 0 \ e \ \|E_r\|=\|E_i\|$ | Circolare      |
| Nessuna delle precedenti                                                    | Ellittica      |

La polarizzazione è individuata da due parametri: 
- Inclinazione $\psi$ angolo tra asse orizzontale e $E_{max}$
- Elletticità $\chi$: $\pm arctan(\frac{E_{min}}{E_{max}})$   
Dove $E_{min} \ e \ E_{max}$ sono rispettivamente il semiasse minore e il semiasse maggiore


- $\chi$ = 0 $\rightarrow$ polarizzazione lineare
- $\chi \pm \frac{\pi}{4} \rightarrow$ polarizzazione circolare

Se segno $\chi \begin{cases} + \rightarrow rotazione \ oraria = polarizzazione \ sx \\ - \rightarrow rotazione \ antioraria = polarizzazione \ dx \end{cases}$

Per trovare il senso di rotazione $E_r$ e giro verso $-E_j$ 

# 1.5 - Teorema di Poynting 
**Formula generale**: 
$$\int_V(-\frac{J_i\cdot E}{2} -\frac{J_{im} \cdot H}{2}) \ dV\ = \\ \int_V g \cdot \frac{E \cdot E*}{2} \ dV + jw \int(\mu \cdot \frac{H \cdot H*}{2}- \epsilon * \frac{E \cdot E*}{2}) \ dV \ + \frac{1}{2} ∯_{S} (E \times H*) \cdot n \ \ dS $$
### Potenza erogata dalla sorgente
$$W_g = Re[-\frac{1}{2} \int_v \overrightarrow{J_i*} \cdot \overrightarrow{E} dV]$$
### Potenza che attraversa una superficie
$$W_s = Re[\frac{1}{2} \oiint_{S} \mathbf{(\overrightarrow{E}} \times \overrightarrow{H*}) \cdot \overrightarrow{n} \ dS]
$$
### Potenza dissipata 
Nel caso di esercizi con sole sorgenti elettriche: 
$$W_d = W_g-W_S$$
Se la superficie è sferica e il vettore di Poynting è radiale e uniforme: 
$$W_s = |\overrightarrow P| 4\pi R^2$$
--- 
# 1.6 -Onda piana uniforme 
### 1. campo elettrico
$$\overrightarrow E(\overrightarrow r)= \overrightarrow E_0 e^{-j \overrightarrow \beta \cdot \overrightarrow r}$$
Dove: 
- $\overrightarrow E_0$: ampiezza complessa del campo elettrico
- $\overrightarrow \beta$: vettore di propagazione
- $\beta = |\overrightarrow \beta|$: numero d'onda

### 2. Parametri di propagazione
$$\beta = \omega \sqrt{\mu \epsilon} \\ \\ \\ \eta = \sqrt{\frac{\mu}{\epsilon}} \\ \\ \\ u_{\phi} = \frac{\omega}{\beta}$$
### 3. Campo magnetico 
$$\overrightarrow H_0 = \frac{1}{\eta}\hat{\beta} \times \overrightarrow E_0$$
Relazione inversa: 
$$\overrightarrow E_0 = -\eta \hat{\beta} \times \overrightarrow H_0$$

### 4. Onda piana uniforme: proprietà 
$$\overrightarrow E_0 \cdot \hat{\beta}=0 \\ \\ \\ \overrightarrow H_0 \cdot \hat{\beta} = 0 \\ \\ \\ \overrightarrow E_0 \cdot \overrightarrow H_0 = 0$$
I campi elettrici e magnetico sono ortogonali tra loro e alla direzione di propagazione. 


--- 

# 1.7 - Incidenza, riflessione e rifrazione 

### 1. Direzioni di propagazione
Consideriamo un'onda incidente 
## 1.7 Incidenza, riflessione e rifrazione

**Versore di propagazione dell'onda incidente:**
$$
\hat{\beta}_0=\cos\theta\,\hat{z}_0+
\sin\theta\,\hat{x}_0
$$

**Versore di propagazione dell'onda riflessa:**
$$
\hat{\beta}_0''=\sin\theta\,\hat{x}_0-
\cos\theta\,\hat{z}_0
$$


**Versore di propagazione dell'onda rifratta:**
$$
\hat{\beta}_0'=\cos\theta'\,\hat{z}_0+
\sin\theta'\,\hat{x}_0
$$

**Legge di Snell:**
$$
\beta\sin\theta=\beta'\sin\theta'


\\ \\ \\


\theta'=\arcsin\left(
\frac{\beta}{\beta'}\sin\theta
\right)
$$

**Legge della riflessione:**
$$
\theta''=\theta
$$

**Impedenze dei mezzi:**
$$

\eta_1=\sqrt{\frac{\mu_1}{\epsilon_1}}
\qquad 
\eta_2=\sqrt{\frac{\mu_2}{\epsilon_2}}

$$
**Angolo di Brewster (mezzi non magnetici):**
$$
\theta_B=\arcsin\sqrt{
\frac{\epsilon_2}{\epsilon_1+\epsilon_2}
}



\theta=\theta_B\Rightarrow q_{Ev}=0

$$

**Coefficienti di riflessione:**
$$
Polarizzazione \ orizzontale:

q_{Eh}=
\frac{\eta_2\cos\theta-\eta_1\cos\theta'}
{\eta_2\cos\theta+\eta_1\cos\theta'}

$$
**Polarizzazione verticale:**
$$
q_{Ev}=
\frac{\eta_1\cos\theta-\eta_2\cos\theta'}
{\eta_1\cos\theta+\eta_2\cos\theta'}
$$

### **Coefficienti di trasmissione:**

**Polarizzazione orizzontale:**
$$
t_{Eh}=
\frac{2\eta_2\cos\theta}
{\eta_1\cos\theta'+\eta_2\cos\theta}
$$

**Polarizzazione verticale:**
$$
t_{Ev}=
\frac{2\eta_2\cos\theta}
{\eta_1\cos\theta+\eta_2\cos\theta'}
$$

**Versori di polarizzazione:**

**Orizzontale:**
$$
\hat{h}=\hat{y}_0
$$

**Verticale incidente:**
$$
\hat{v}_0=\cos\theta\,\hat{x}_0-
\sin\theta\,\hat{z}_0
$$

**Verticale riflessa:**
$$
\hat{v}_0''=-\cos\theta\,\hat{x}_0-
\sin\theta\,\hat{z}_0
$$

**Verticale rifratta:**
$$
\hat{v}_0'=\cos\theta'\,\hat{x}_0-
\sin\theta'\,\hat{z}_0
$$

**Campo elettrico incidente:**
$$
\vec{E}(\vec{r})=
(E_{0h}\hat{y}_0+E_{0v}\hat{v}_0)
e^{-j\vec{\beta}\cdot\vec{r}}
$$

**Campo elettrico riflesso:**
$$
\vec{E}''(\vec{r})=
(q_{Eh}E_{0h}\hat{y}_0+
q_{Ev}E_{0v}\hat{v}_0'')
e^{-j\vec{\beta}''\cdot\vec{r}}
$$

**Campo elettrico rifratto:**
$$
\vec{E}'(\vec{r})=
(t_{Eh}E_{0h}\hat{y}_0+
t_{Ev}E_{0v}\hat{v}_0')
e^{-j\vec{\beta}'\cdot\vec{r}}
$$

**Campi totali nel primo mezzo:**
$$
\vec{E}_{tot}=\vec{E}+\vec{E}''
\\ \\ \\


\vec{H}_{tot}=\vec{H}+\vec{H}''
$$

**Campi totali nel secondo mezzo:**
$$
\vec{E}_{tot}'=\vec{E}'

\\ \\ \\
\vec{H}_{tot}'=\vec{H}'

$$

**Quando hai un esercizio di incidenza su una superficie:**

1. Calcola $(\omega,\beta_1,\beta_2,\eta_1,\eta_2)$.
    
2. Individua l'angolo \($\theta$\) dalla polarizzazione o dai dati.
    
3. Calcola \($\theta'$\) con Snell.
    
4. Controlla se si verifica l'angolo di Brewster.
    
5. Calcola $(q_{Eh},q_{Ev},t_{Eh},t_{Ev})$.
    
6. Costruisci i campi incidente, riflesso e rifratto.
    
7. Somma i campi quando viene richiesto il campo totale.

## 1.8 Antenne 

**Direttività:**
$$
D(\theta,\phi)=
\frac{P(\theta,\phi)}{W_T/(4\pi)}
$$

**Direttività massima:**
$$
D_{\max}=\max_{\theta,\phi}|D(\theta,\phi)|
$$

**Area efficace:**
$$
A_{ep}(\theta,\phi)=
\frac{W_{rp}(\theta,\phi)}{P}
$$

**Area efficace e area geometrica:**
$$
A_e=M_A A_g \\ \\ \\



0.5\leq M_A\leq 0.8
$$



**Relazione tra area efficace e direttività:**
$$
A_e=\frac{\lambda^2}{4\pi}D(\theta,\phi)
$$

**Area geometrica antenna quadrata:**
$$
A_g=l^2
$$

**Area geometrica antenna circolare:**
$$
A_g=\pi a^2
$$

**Densità di potenza ricevuta:**
$$
P_1=
\frac{D_1 W_1}{4\pi R^2}
e^{-2\int_0^R k_i(\lambda,s)\,ds}
$$

**Coefficiente di trasmissione tra antenne:**
$$
T_{12}=\frac{W_2}{W_1}
$$

$$
T_{12}=
\frac{D_1 A_{e2}}{4\pi R^2}
e^{-2\int_0^R k_i(\lambda,s)\,ds}
$$

$$
T_{12}=
M_{A1}M_{A2}
\frac{A_{g1}A_{g2}}{(\lambda R)^2}
e^{-2\int_0^R k_i(\lambda,s)\,ds}
$$

### **Polarizzazione del campo:**

**Circolare**:
$$
\vec A=A(\hat x_0+j\hat y_0)
$$

**Lineare**:
$$
\vec A=A\hat x_0
$$

**Ellittica**:
$$
\vec A=B\hat x_0+Cj\hat y_0
$$

**Impedenza del vuoto:**
$$
\eta_0=377\ \Omega
$$


### 1.8.1 - Potenza ricevuta dalle antenne
**Antenna ricevente quadrata:**

$$
W_r=
\frac{
\left|
\iint_{A_{gq}}
\vec E_{Tq}\cdot\vec E_{iq}\,dS
\right|^2
}{
4\eta_0^2 W_{Tq}
}
$$

$$
W_{Tq}=
\frac{1}{2\eta_0}
\iint_{A_{gq}}|\vec E_{Tq}|^2\,dS
$$

$$
W_{Tq}=
\frac{1}{2\eta_0}
|\vec E_{Tq}|^2 A_{gq}
$$

**Antenna ricevente circolare:**

$$
W_r=
\frac{
\left|
\iint_{A_{gc}}
\vec E_{Tc}\cdot\vec E_{ic}\,dS
\right|^2
}{
4\eta_0^2 W_{Tc}
}
$$

$$
W_{Tc}=
\frac{1}{2\eta_0}
\iint_{A_{gc}}|\vec E_{Tc}|^2\,dS
$$

$$
W_{Tc}=
\frac{1}{2\eta_0}
|\vec E_{Tc}|^2 A_{gc}
$$

**Coefficiente di trasmissione:**

$$
W_{12}=\frac{W_r}{W_{Tc}}
\qquad \text{oppure}\qquad
W_{12}=\frac{W_r}{W_{Tq}}
$$

Dove:

- $(\vec E_T)$: campo elettrico virtualmente trasmesso sul piano di apertura dell'antenna ricevente.
    
- $(\vec E_i)$: campo elettrico incidente.
    
- $(A_g)$: area geometrica dell'antenna.
    
- $(W_T)$: potenza trasmessa.
    
- $(W_r)$: potenza ricevuta.
    
- $(R)$: distanza tra le antenne.

# 1.8 - Fibra Ottica 

$\lambda_{o, c}^{(m, n)} = \frac{\pi a n_M}{m+n+1}$  modo dominante: (m, n) = (0, 0), secondo modo: (m, n) = (1, 0)

$$\lambda \in (\lambda_{oc}^{(1, 0)}, \lambda_oc^{(0, 0)})$$
Lunghezza d'onda di operazione monomodale: $$\frac{\lambda_0 = \lambda_{oc}^{(1, 0)}+\lambda_{oc}^{(0, 0)}}{2}$$
Velocità di fase: $$u = \frac{c_0}{n_M \sqrt{1-\frac{\lambda_0}{\lambda_{oc}^{(m, n)}}}}$$
Condizione affinché ci sia dispersione monomodale: 

$$
\frac{\partial^2\phi(z,\omega)}
{\partial\omega^2}
=
\frac{d^2k_z}{d\omega^2}
\neq 0
$$
Il **trasporto di potenza avviene sempre lungo la direzione di propagazione z**. 

# 1.9 - Lamina dielettrica
$$\lambda_{oc}^{(m)}= \frac{2\pi a n_M}{\delta_m}  \ \ \ \ \ con \ \ \delta_m=2(m+\frac{1}{2})$$
Il modo dominante è $(m) = (0)$, il successivo è $(m) = (1)$ 
La propagazione monomodale avviene nell'intervallo $\lambda \in (\lambda_{oc}^{(1)}, \lambda_oc^{(0)})$
La lunghezza d'onda di operazione monomodale è definita come $$\lambda_0 = \frac{ (\lambda_{oc}^{(1)} + \lambda_oc^{(0)})}{2}$$
La velocità di fase è definita come: 
$$u = \frac{c_0}{n_M \sqrt{1-\frac{\lambda_0}{\lambda_{oc}^{(0)}}}}$$
La condizione affinché ci sia dispersione monomodale è la stessa del punto **1.9 - Fibra Ottica**


# 2.0 - Scattering


**Campo elettrico incidente:**
$$
E_0^{(i)}
=
2j\beta
\frac{e^{-j\beta R}}{4\pi R}
A E_{0T} $$

Forma equivalente:
$$

E_0^{(i)}
=
j\frac{f}{c}
\frac{e^{-j\beta R}}{R}
A E_{0T}
$$

**Campo elettrico scatterato:**
$$

\begin{pmatrix}
E_{0x}^{(s)}\\
E_{0y}^{(s)}
\end{pmatrix}
=
\frac{e^{-j\beta R}}{R}
\begin{pmatrix}
S_{11} & S_{12}\\
S_{21} & S_{22}
\end{pmatrix}
\begin{pmatrix}
E_{0v}^{(i)}\\
E_{0h}^{(i)}
\end{pmatrix}
$$

**Componenti del campo incidente:**

$$
E_{0v}^{(i)}=\operatorname{Im}(E_0^{(i)})
$$

$$
E_{0h}^{(i)}=\operatorname{Re}(E_0^{(i)})
$$

**Potenza ricevuta:**

$$
W_r=
\frac{
\left|
\displaystyle\iint_{A_S}
\vec E_{0T}\cdot\vec E_{0S}\,ds
\right|^2
}{
4\eta_0^2 W_T
}
$$

**Potenza trasmessa:**

$$
W_T=
\frac{1}{2\eta_0}
\iint_S
\vec E_{0T}\cdot\vec E_{0T}^{\,*}\,ds
$$

**Prodotto matrice-vettore:**

$$
\begin{pmatrix}
A & B\\
C & D
\end{pmatrix}
\begin{pmatrix}
E\\
F
\end{pmatrix}
=
\begin{pmatrix}
AE+BF\\
CE+DF
\end{pmatrix}
$$
## **Significato dei simboli**

| Simbolo    | Significato                    |
| ---------- | ------------------------------ |
| $(R)$      | Distanza di propagazione       |
| $(\beta)$  | Numero d'onda                  |
| $(f)$      | Frequenza                      |
| $(c)$      | Velocità di propagazione       |
| $(A)$      | Area dell'antenna              |
| $(S)$      | Matrice di scattering          |
| $(W_r)$    | Potenza ricevuta               |
| $(W_T)$    | Potenza trasmessa              |
| $(\eta_0)$ | Impedenza intrinseca del vuoto |

**Attenzione:** nella formula della potenza ricevuta ho mantenuto la notazione della scansione; il simbolo del campo scatterato è $(E_{0S})$.

