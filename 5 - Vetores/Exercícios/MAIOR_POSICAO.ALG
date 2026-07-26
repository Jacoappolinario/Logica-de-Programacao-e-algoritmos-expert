Algoritmo "maior_posicao"

Var
   qtdNumeros : inteiro
   i : inteiro
   numeros : vetor [0..9] de real
   maiorValor : real
   posicaoMaiorValor : inteiro
   
Inicio
   escreva("Quantos numeros voce vai digitar? ")
   leia(qtdNumeros)
   
   enquanto (qtdNumeros <= 0) ou (qtdNumeros > 10) faca
      escreva("Valor invalido! Digite um valor entre 1 e 10: ")
      leia(qtdNumeros)
   fimenquanto
   
   para i de 0 ate qtdNumeros - 1 faca
      escreva("Digite um numero: ")
      leia(numeros[i])
      
      se i = 0 entao
         maiorValor <- numeros[i]
         posicaoMaiorValor <- i
      senao
         se numeros[i] > maiorValor entao
            maiorValor <- numeros[i]
            posicaoMaiorValor <- i
         fimse
      fimse
   fimpara
   
   escreval
   escreval("MAIOR VALOR = ", maiorValor:4:1)
   escreval("POSICAO DO MAIOR VALOR = ", posicaoMaiorValor)
   
Fimalgoritmo