Algoritmo "media_idades"

Var
   idade : inteiro
   soma  : inteiro
   contador : inteiro
   media : real
Inicio
   escreval("Digite as idades: ")
   leia(idade)

   soma <- 0
   contador <- 0
   
   se idade < 0 entao
      escreval("IMPOSSIVEL CALCULAR")
   senao
      enquanto idade >= 0 faca
         soma <- soma + idade
         contador <- contador + 1
         leia(idade)
      fimenquanto
      
      media <- soma / contador

      escreval("MEDIA = ", media:4:2)
   fimse
Fimalgoritmo