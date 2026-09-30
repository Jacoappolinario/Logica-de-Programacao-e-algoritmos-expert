Algoritmo "tabuada"

Var
   numeroTabuada : inteiro

// Parametros:
//   n: número para o qual se deseja a tabuada
// Efeito: escreve na tela a tabuada de multiplicação de 1 a 10 para o valor n
procedimento mostrarTabuada(n: inteiro)
var i : inteiro
inicio
   para i de 1 ate 10 faca
      escreval(n, " x ", i, " = ", n * i)
   fimpara
fimprocedimento

Inicio
   escreva("Voce quer a tabuada de qual numero? ")
   leia(numeroTabuada)
   
   mostrarTabuada(numeroTabuada)
   
Fimalgoritmo