Algoritmo "aprovados"

Var
   qtdAlunos: inteiro
   i: inteiro
   nomes: vetor [0..9] de caractere
   primeirasNotas: vetor [0..9] de real
   segundasNotas: vetor [0..9] de real
   mediaNotas: real
   
Inicio
   escreva("Quantos alunos serao digitados? ")
   leia(qtdAlunos)
   
   enquanto (qtdAlunos <= 0) ou (qtdAlunos > 10) faca
      escreva("Quantidade invalida! Digite um valor entre 1 e 10: ")
      leia(qtdAlunos)
   fimenquanto
   
   para i de 0 ate qtdAlunos - 1 faca
      escreval("Digite nome, primeira e segunda nota do ", i + 1, "o aluno: ")
      leia(nomes[i])
      leia(primeirasNotas[i])
      leia(segundasNotas[i])
      
      enquanto nomes[i] = "" faca
         escreva("Nome não pode ficar vazio. Informe um nome: ")
         leia(nomes[i])
      fimenquanto
      
      enquanto (primeirasNotas[i] < 0) ou (primeirasNotas[i] > 10) faca
         escreva("Primeira nota invalida. Informe a primeira nota: ")
         leia(primeirasNotas[i])
      fimenquanto
      
      enquanto (segundasNotas[i] < 0) ou (segundasNotas[i] > 10) faca
         escreva("Segunda nota invalida. Informe a segunda nota: ")
         leia(segundasNotas[i])
      fimenquanto
   fimpara
   
   escreval("Alunos aprovados: ")
   para i de 0 ate qtdAlunos - 1 faca
      mediaNotas <- (primeirasNotas[i] + segundasNotas[i]) / 2
      
      se mediaNotas >= 6 entao
         escreval(nomes[i])
      fimse
   fimpara
   
Fimalgoritmo