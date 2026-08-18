Algoritmo "mais_velho"

Var
   qtdPessoas : inteiro
   i : inteiro
   nomes : vetor [0..9] de caractere
   idades: vetor [0..9] de inteiro
   nomePessoaMaisVelha : caractere
   idadePessoaMaisVelha : inteiro
   
Inicio
   escreva("Quantas pessoas voce vai digitar? ")
   leia(qtdPessoas)
   
   enquanto (qtdPessoas <= 0) ou (qtdPessoas > 10) faca
      escreva("Quantidade invalida! Digite uma quantidade entre 1 e 10: ")
      leia(qtdPessoas)
   fimenquanto
   
   para i de 0 ate qtdPessoas - 1 faca
      escreval("Dados da ", i + 1, "a pessoa:")
      escreva("Nome: ")
      leia(nomes[i])
      escreva("Idade: ")
      leia(idades[i])
      
      se i = 0 entao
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