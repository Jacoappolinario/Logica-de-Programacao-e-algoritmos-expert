Algoritmo "media_ponderada"

const
   PESO_1 = 2
   PESO_2 = 3
   PESO_3 = 5
Var
   N : inteiro
   i : inteiro
   nota1 : real
   nota2 : real
   nota3 : real
   media : real
   
Inicio
   escreva("Quantos casos voce vai digitar? ")
   leia(N)
   
   para i de 1 ate N faca
      escreval("Digite tres numeros: ")
      leia(nota1)
      leia(nota2)
      leia(nota3)
      
      media <- (nota1 * PESO_1 + nota2 * PESO_2 + nota3 * PESO_3) / (PESO_1 + PESO_2 + PESO_3)
      
      escreval("MEDIA = ", media:3:1)
   fimpara
   
Fimalgoritmo