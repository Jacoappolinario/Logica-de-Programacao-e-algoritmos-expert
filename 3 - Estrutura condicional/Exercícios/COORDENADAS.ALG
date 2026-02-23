Algoritmo "coordenadas"

Var
   X, Y : real
   quadrante : caractere
Inicio
   escreva("Valor de X: ")
   leia(X)
   escreva("Valor de Y: ")
   leia(Y)
   
   se (Y > 0) e (X > 0) entao
      quadrante <- "Q1"
   senao
      se (Y > 0) e (X < 0) entao
         quadrante <- "Q2"
      senao
         se (Y < 0) e (X < 0) entao
            quadrante <- "Q3"
         senao
            se (Y < 0) e (X > 0) entao
               quadrante <- "Q4"
            senao
               se (X = 0) e (Y = 0) entao
                  quadrante <- "Origem"
               senao
                  se (Y > 0) e (X = 0) entao
                     quadrante <- "Eixo Y"
                  senao
                     se (Y = 0) e (X > 0) entao
                        quadrante <- "Eixo X"
                     fimse
                  fimse
               fimse
            fimse
         fimse
      fimse
   fimse
   
   escreval(quadrante)
Fimalgoritmo