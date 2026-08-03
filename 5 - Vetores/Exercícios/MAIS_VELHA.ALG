Algoritmo "mais_velha"

Var
   qtdPessoas : inteiro
   i : inteiro
   nomes : vetor [1..10] de caractere
   idades: vetor [1..10] de inteiro
   nomePessoaMaisVelha : caractere
   idadePessoaMaisVelha : inteiro
   
Inicio
   escreva("Quantas pessoas voce vai digitar? ")
   leia(qtdPessoas)
   
   enquanto (qtdPessoas <= 0) ou (qtdPessoas > 10) faca
      escreva("Quantidade invalida! Digite uma quantidade entre 1 e 10: ")
      leia(qtdPessoas)
   fimenquanto
   
   para i de 1 ate qtdPessoas faca
      escreval("Dados da ", i, "a pessoa:")
      escreva("Nome: ")
      leia(nomes[i])
      escreva("Idade: ")
      leia(idades[i])
      
      se i = 1 entao
         nomePessoaMaisVelha <- nomes[i]
         idadePessoaMaisVelha <- idades[i]
      senao
         se idades[i] > idadePessoaMaisVelha entao
            nomePessoaMaisVelha <- nomes[i]
            idadePessoaMaisVelha <- idades[i]
         fimse
      fimse
   fimpara
   
   escreval("PESSOA MAIS VELHA: ", nomePessoaMaisVelha)
   
Fimalgoritmo