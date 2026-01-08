Algoritmo "glicose"

Var
   quantidadeGlicose : real
Inicio
   escreva("Digite a medida da glicose: ")
   leia(quantidadeGlicose)
   
   se quantidadeGlicose <= 100 entao
      escreva("Classificacao: normal")
   senao
      se (quantidadeGlicose > 100) e (quantidadeGlicose) <= 140 entao
         escreva("Classificacao: elevado")
      senao
         escreva("Classificacao: diabetes")
      fimse
   fimse

Fimalgoritmo