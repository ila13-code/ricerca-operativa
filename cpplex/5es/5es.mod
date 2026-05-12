/*********************************************
 * OPL 22.1.0.0 Model
 * Author: Ilaria
 * Creation Date: 15 nov 2022 at 17:52:40
 *********************************************/
//DATI.. (1.19)
{string} stabilimenti1=...;
{string} stabilimenti2=...; //insiemi..
{string} stabilimenti= stabilimenti1 union stabilimenti2; //unione dei due insiemi..

{string} modelli1=...;
{string} modelli2=...;
{string} modelli= modelli1 union modelli2;

//VARIABILI DECISIONALI..
dvar int+ x[stabilimenti][modelli]; 
dvar boolean y[stabilimenti];

int capacita[stabilimenti]=...;
int cAttivazione[stabilimenti]=...;
int cUnitario[modelli]=...;
int pVendita[modelli]=...;

int BUDGET=...;
int RICHIESTAmin=...;

//MODELLO..
//maximize (pVendita["berlina3"]-cUnitario["berlina3"])*(x["A"]["berlina3"]+x["B"]["berlina3"])+
//		 (pVendita["berlina3"]-cUnitario["berlina3"])*(x["A"]["berlina3"]+x["B"]["berlina3"])... etc
//OPPURE
maximize 1000*(sum(m in modelli1, s in stabilimenti1) 
			(pVendita[m]-cUnitario[m])*(x[s][m])+
			sum(m in modelli2, s in stabilimenti2) 
			(pVendita[m]-cUnitario[m])*(x[s][m]));
		 	  
//OPPURE sum(m in modelli, s in stabilimenti) (pVendita[m]-cUnitario[m])*(x[s][m]);
subject to
{
  sum(s in stabilimenti1) y[s]==1;
  sum(s in stabilimenti2) y[s]==1;
  sum(s in stabilimenti) cAttivazione[s]*y[s]<=BUDGET;
  forall(i in stabilimenti1)
    sum(j in modelli1) x[i][j]<=capacita[i]*y[i];
  forall(i in stabilimenti2)
    sum(j in modelli2) x[i][j]<=capacita[i]*y[i];
  forall(j in modelli1)
    sum(i in stabilimenti1) x[i][j]>=RICHIESTAmin;
  forall(j in modelli2)
    sum(i in stabilimenti2) x[i][j]>=RICHIESTAmin;
}