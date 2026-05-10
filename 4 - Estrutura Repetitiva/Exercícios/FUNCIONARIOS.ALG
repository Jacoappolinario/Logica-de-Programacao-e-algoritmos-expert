Algoritmo "funcionarios"

Var
   N : inteiro
   i : inteiro
   nome : caractere
   salario : real
   maiorSalario : real
   nomeMaiorSalario : caractere
   totalSalarios : real
   quantidadeFuncionariosFaixa : inteiro
   mediaSalarios : real
   
Inicio
   escreva("Quantos funcionarios serao digitados? ")
   leia(N)
   
   totalSalarios <- 0
   quantidadeFuncionariosFaixa <- 0
   
   para i de 1 ate N faca
      escreval("Digite os dados do ", i, "o funcionario: ")
      escreva("Nome: ")
      leia(nome)
      escreva("Salario: ")
      leia(salario)
      
      
      se i = 1 entao
         maiorSalario <- salario
         nomeMaiorSalario <- nome
      senao
         se salario > maiorSalario entao
            maiorSalario <- salario
            nomeMaiorSalario <- nome
         fimse
      fimse
      
      se (salario >= 5000) e (salario <= 10000) entao
         totalSalarios <- totalSalarios + salario
         quantidadeFuncionariosFaixa <- quantidadeFuncionariosFaixa + 1
      fimse
   fimpara
   
   se quantidadeFuncionariosFaixa = 0 entao
      mediaSalarios <- 0
   senao
      mediaSalarios <- totalSalarios / quantidadeFuncionariosFaixa
   fimse
   
   escreval
   escreval("Funcionario com maior salario: ", nomeMaiorSalario)
   escreval("Salario medio de quem ganha de 5000.00 a 10000.00 = ", mediaSalarios:4:2)

Fimalgoritmo