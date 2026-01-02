Algoritmo "medidas"



Var

   medidaA, medidaB, medidaC : real
   areaDoQuadrado, areaDoTriangulo, areaDoTrapezio : real

Inicio

   escreva("Digite a medida A: ")
   leia(medidaA)
   escreva("Digite a medida B: ")
   leia(medidaB)
   escreva("Digite a medida C: ")
   leia(medidaC)
   
   areaDoQuadrado <- Exp(medidaA, 2)
   areaDoTriangulo <- medidaA * medidaB / 2
   areaDoTrapezio <- (medidaA + medidaB) * medidaC / 2
   
   escreval("AREA DO QUADRADO = ", areaDoQuadrado:6:4)
   escreval("AREA DO TRIANGULO = ", areaDoTriangulo:6:4)
   escreva("AREA DO TRAPEZIO = ", areaDoTrapezio:6:4)

Fimalgoritmo