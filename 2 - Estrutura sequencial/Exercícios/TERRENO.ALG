Algoritmo "terreno"


Var

   largura, comprimento, valorMetroQuadrado : real
   valorAreaTerreno, precoTerreno : real

Inicio

   escreva("Digite a largura do terreno: ")
   leia(largura)
   
   escreva("Digite o comprimento do terreno: ")
   leia(comprimento)
   
   escreva("Digite o valor do metro quadrado: ")
   leia(valorMetroQuadrado)
   
   valorAreaTerreno <- comprimento * largura
   precoTerreno <- valorAreaTerreno * valorMetroQuadrado
   
   escreval("Area do terreno = ", valorAreaTerreno:8:2)
   escreva("Preco do terreno = ", precoTerreno:8:2)

Fimalgoritmo