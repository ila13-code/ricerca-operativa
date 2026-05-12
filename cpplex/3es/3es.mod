/*********************************************
 * OPL 22.1.0.0 Model
 * Author: Ilaria
 * Creation Date: 8 nov 2022 at 18:36:53
 *********************************************/
//Esercizio 1.38

//DATI..
int numMacchine=...;
range macchine=1..numMacchine;

int numComponenti=...;
range componenti=1..numComponenti;

int t[macchine][componenti]=...;

//VARIABILI DECISIONALI..
dvar int+ x[macchine][componenti]; 
dvar float v;

//MODELLO..
minimize v;

subject to{
  forall(i in macchine)
    v>=sum(j in componenti) 
    	t[i][j]*x[i][j];
  
  forall(j in componenti)
    sum(i in macchine)
      x[i][j]>=20;    
}