/*********************************************
 * OPL 22.1.0.0 Model
 * Author: Ilaria
 * Creation Date: 15 nov 2022 at 16:51:10
 *********************************************/
//DATI..
int NumModalita=...;
range modalita=1..NumModalita;

int NumLunghezze=...;
range lung=1..NumLunghezze;
int h[modalita][lung]=...;

int mioV[lung]=...;

//VARIABILI DECISIONALI..
dvar int+ x[modalita];

//MODELLO..
minimize sum(j in modalita) 
			x[j];

subject to
{
  forall(l in lung)
  	sum(i in modalita) 
  		h[l][i]*x[i]>=mioV[l];
}
