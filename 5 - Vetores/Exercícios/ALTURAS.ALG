Algoritmo "alturas"

Var
   qtdPessoas : inteiro
   i : inteiro
   nomes : vetor [0..9] de caractere
   idades : vetor [0..9] de inteiro
   alturas : vetor [0..9] de real
   somaAlturas : real
   menores16 : inteiro
   alturaMedia : real
   porcentagemMenores16 : real
   
Inicio
   escreva("Quantas pessoas serao digitadas? ")
   leia(qtdPessoas)
   
   enquanto (qtdPessoas <= 0) ou (qtdPessoas > 10) faca
      escreva("Valor inválido! Digite um valor maior que 0 e menor ou igual a 10: ")
      leia(qtdPessoas)
   fimenquanto
   
   somaAlturas <- 0
   menores16 <- 0
   
   para i de 0 ate qtdPessoas - 1 faca
      escreval("Dados da ", i + 1, "a pessoa:")
      escreva("Nome: ")
      leia(nomes[i])
      
      enquanto nomes[i] = "" faca
         escreva("Nome não pode ficar vazio. Digite novamente: ")
         leia(nomes[i])
      fimenquanto
      
      escreva("Idade: ")
      leia(idades[i])
      
      enquanto idades[i] <= 0 faca
         escreva("Idade inválida! Digite uma idade maior que zero: ")
         leia(idades[i])
      fimenquanto
      
      escreva("Altura: ")
      leia(alturas[i])
      
      enquanto alturas[i] <= 0 faca
         escreva("Altura inválida! Digite uma altura maior que zero: ")
         leia(alturas[i])
      fimenquanto
      
      somaAlturas <- somaAlturas + alturas[i]
      
      se idades[i] < 16 entao
         menores16 <- menores16 + 1
      fimse
   fimpara

   alturaMedia <- somaAlturas / qtdPessoas
   escreval
   escreval("Altura média: ", alturaMedia:4:2)
   
   porcentagemMenores16 <- (menores16 * 100.0) / qtdPessoas
   escreval("Pessoas com menos de 16 anos: ", porcentagemMenores16:4:1, "%")
   
   para i de 0 ate qtdPessoas - 1 faca
      se idades[i] < 16 entao
         escreval(nomes[i])
      fimse
   fimpara

Fimalgoritmo