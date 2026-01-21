Algoritmo "multiplos"

Var
   a, b, resto, maior, menor : inteiro
Inicio
   escreva("Digite dois numeros inteiros: ")
   leia(a)
   leia(b)
   
   se a > b entao
      maior <- a
      menor <- b
   senao
      maior <- b
      menor <- a
   fimse
   
   resto <- maior % menor
   
   se resto = 0 entao
      escreva("Sao multiplos")
   senao
      escreva("Nao sao multiplos")
   fimse

Fimalgoritmo