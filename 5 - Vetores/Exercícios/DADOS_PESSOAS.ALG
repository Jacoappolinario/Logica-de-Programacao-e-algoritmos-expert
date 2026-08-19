Algoritmo "dados_pessoas"

Var
   qtdPessoas: inteiro
   qtdMulheres: inteiro
   qtdHomens: inteiro
   somaAlturasMulheres: real
   i: inteiro
   alturas: vetor [0..9] de real
   generos: vetor [0..9] de caractere
   menorAltura: real
   maiorAltura: real
   mediaAlturasMulheres: real
   
Inicio
   escreva("Quantas pessoas serao digitadas? ")
   leia(qtdPessoas)
   
   enquanto (qtdPessoas <= 0) ou (qtdPessoas > 10) faca
      escreva("Quantidade invalida! Digite um valor entre 1 e 10: ")
      leia(qtdPessoas)
   fimenquanto
   
   qtdMulheres <- 0
   qtdHomens <- 0
   somaAlturasMulheres <- 0
   
   para i de 0 ate qtdPessoas - 1 faca
      escreva("Altura da ", i + 1, "a pessoa: ")
      leia(alturas[i])
      
      enquanto alturas[i] <= 0 faca
         escreva("Altura invalida! Digite novamente: ")
         leia(alturas[i])
      fimenquanto
      
      escreva("Genero da ", i + 1, "a pessoa: ")
      leia(generos[i])
      
      enquanto (generos[i] <> "M") e (generos[i] <> "F") faca
         escreva("Genero invalido! Digite novamente: ")
         leia(generos[i])
      fimenquanto
      
      se i = 0 entao
         menorAltura <- alturas[i]
         maiorAltura <- alturas[i]
      senao
         se alturas[i] < menorAltura entao
            menorAltura <- alturas[i]
         fimse
         
         se alturas[i] > maiorAltura entao
            maiorAltura <- alturas[i]
         fimse
      fimse
      
      se generos[i] = "F" entao
         somaAlturasMulheres <- somaAlturasMulheres + alturas[i]
         qtdMulheres <- qtdMulheres + 1
      senao
         qtdHomens <- qtdHomens + 1
      fimse
   fimpara
   
   escreval("Menor altura = ", menorAltura:4:2)
   escreval("Maior Altura = ", maiorAltura:4:2)
   
   se qtdMulheres > 0 entao
      mediaAlturasMulheres <- somaAlturasMulheres / qtdMulheres
      escreval("Media das alturas das mulheres = ", mediaAlturasMulheres:4:2)
   senao
      escreval("Nao ha mulheres cadastradas.")
   fimse
   
   escreval("Numero de homens = ", qtdHomens)
   
Fimalgoritmo