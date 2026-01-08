Algoritmo "operadora"

Var
   minutos : inteiro
   valorFranquia : real
   minutosFranquia : inteiro
   taxaMinutosExcedidos : real
   minutosExcedidos: inteiro
   custoMinutosExcedidos : real
Inicio
   valorFranquia <- 50.00
   minutosFranquia <- 100
   taxaMinutosExcedidos <- 2.00
   
   escreva("Digite a quantidade de minutos: ")
   leia(minutos)
   
   se minutos > minutosFranquia entao
      minutosExcedidos <- minutos - minutosFranquia
      custoMinutosExcedidos <- minutosExcedidos * taxaMinutosExcedidos
      valorFranquia <- valorFranquia + custoMinutosExcedidos
      
      escreva("Valor a pagar: R$ ", valorFranquia:4:2)
   senao
      escreva("Valor a pagar: R$ ", valorFranquia:4:2)
   fimse
   
Fimalgoritmo