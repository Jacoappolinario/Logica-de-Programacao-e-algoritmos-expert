Algoritmo "glicose"

Var
   quantidadeGlicose : real
Inicio
   escreva("Digite a medida da glicose: ")
   leia(quantidadeGlicose)
   
   se quantidadeGlicose <= 100 entao
      escreval("Classificacao: normal")
   senao
      se quantidadeGlicose <= 140 entao
         escreval("Classificacao: elevado")
      senao
         escreval("Classificacao: diabetes")
      fimse
   fimse

Fimalgoritmo