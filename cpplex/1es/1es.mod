/*********************************************
 * OPL 22.1.0.0 Model
 * Author: Ilaria
 * Creation Date: 8 nov 2022 at 17:06:16
 *********************************************/
 
 //variabili decisionali..
dvar float+ x1;
dvar float+ x2;

//funzione obiettivo..
minimize -2*x1-2*x2;

//vincoli..
// posso fare: subject to {} oppure constraints {}
constraints{
  vinc_1: x1+3*x2<=14;
  vinc_2: x1<=5;
  vinc_3: x2<=4;
  vinc_4: x1-x2<=4;
}