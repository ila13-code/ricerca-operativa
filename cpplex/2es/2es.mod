/*********************************************
 * OPL 22.1.0.0 Model
 * Author: Ilaria
 * Creation Date: 8 nov 2022 at 17:23:52
 *********************************************/
 //ES 1.24
 
 //Vettore di stringhe..
{string} sedi={"RS", "CS", "CZ", "VV"};

//VARIABILI DECISIONALI..
dvar int+ x[sedi][sedi]; //Imposto dimensione.. 
dvar float v; //niente + perchè potrebbe avere valore negativo (nel modello non è specificato)..

//VETTORE COSTI..
int c[sedi][sedi]=[[0, 150, 400, 300], 
				   [150, 0, 250, 200], 
				   [400, 250, 0, 200], 
				   [300, 200, 200, 0]]; //ho un costo per ogni coppia di sedi..
				 

int budget=10000;
				  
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