/*********************************************
 * OPL 22.1.0.0 Model
 * Author: Ilaria
 * Creation Date: 8 nov 2022 at 18:20:24
 *********************************************/
 //Vettore di stringhe..
{string} sedi=...;

//VARIABILI DECISIONALI..
dvar int+ x[sedi][sedi]; //Imposto dimensione.. 
dvar float v; //niente + perchè potrebbe avere valore negativo (nel modello non è specificato)..

//VETTORE COSTI TRASFERIMENTO..
int c[sedi][sedi]= ...;
				 

int budget=...;
				  
//FUNZIONE OBIETTIVO..
maximize v;

//VINCOLI..
subject to{
  forall(j in sedi)//for
  	v<=sum(i in sedi:i!=j) x[i][j]; //x["CS"]["VV"]=valore int+ per accedere alla matrice..
  
  sum(i in sedi)
    sum(j in sedi: i != j)
      c[i][j]*x[i][j]<=budget;
   
  forall(i in sedi)
    sum(j in sedi: i!=j)
      x[i][j]>=5;
  
}