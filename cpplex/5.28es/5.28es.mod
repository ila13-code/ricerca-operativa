/*********************************************
 * OPL 22.1.0.0 Model
 * Author: Ilaria
 * Creation Date: 29 nov 2022 at 17:24:44
 *********************************************/
int numNodi = ...;
range nodi = 1..numNodi;
tuple Arco{
  int i; //partenza
  int j; //arrivo
}

{Arco} archi = ...; //oppure setof(Arco) archi=...;

int C[archi] = ...; //C è grande quanto il numero di archi..
int U[archi] = ...;
int L[archi] = ...;
int D[nodi] = ...; //divergenze pari al numero dei nodi..

dvar float F[archi];

//controllo che la somma delle divergenze sia pari a 0 (condizione necessaria affinchè il problema sia ammissibile)..
assert sum(i in nodi) D[i]==0; //NON E' UN VINCOLO, è un controllo..

//funzione obiettivo
minimize sum(<i, j> in archi) F[<i, j>]*C[<i, j>];


subject to{
  
	//vincoli sulle divergenze..
	forall(i in nodi)
		sum(<i, j> in archi) F[<i, j>] -  sum(<j, i> in archi) F[<j, i>] == D[i]; //flussi uscenti-flussi entranti= D

	//vincolo sulle capacità minime e massime..
	forall(<i, j> in archi) L[<i, j>] <=F[<i, j>]<= U[<i, j>]; //il flusso deve essere compreso tra la capacità minima e quella massima
}	
