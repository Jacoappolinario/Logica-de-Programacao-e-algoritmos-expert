Algoritmo "pagamento"



Var

   nomeFuncionario : caractere
   valorHora, pagamento : real
   horasTrabalhadas : inteiro

Inicio

   escreva("Nome: ")
   leia(nomeFuncionario)
   
   escreva("Valor por hora: ")
   leia(valorHora)
   
   escreva("Horas trabalhadas: ")
   leia(horasTrabalhadas)
   
   pagamento <- horasTrabalhadas * valorHora
   
   escreva("O pagamento para ", nomeFuncionario, " deve ser ", pagamento:5:2)
   

Fimalgoritmo