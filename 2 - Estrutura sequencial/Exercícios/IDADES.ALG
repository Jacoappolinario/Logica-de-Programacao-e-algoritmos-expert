Algoritmo "idades"



Var

   nomePessoaUm, nomePessoaDois : caractere
   idadePessoaUm, idadePessoaDois : inteiro
   idadeMedia : real

Inicio

   escreval("Dados da primeira pessoa: ")
   escreva("Nome: ")
   leia(nomePessoaUm)
   escreva("Idade: ")
   leia(idadePessoaUm)
   
   escreval("Dados da segunda pessoa: ")
   escreva("Nome: ")
   leia(nomePessoaDois)
   escreva("Idade: ")
   leia(idadePessoaDois)
   
   idadeMedia <- (idadePessoaUm + IdadePessoaDois) / 2
   
   escreva("A idade média de ", nomePessoaUm, " e ", nomePessoaDois, " é de ", idadeMedia, " anos")

Fimalgoritmo