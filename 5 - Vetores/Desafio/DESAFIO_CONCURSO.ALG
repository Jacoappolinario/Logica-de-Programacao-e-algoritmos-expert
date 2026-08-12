Algoritmo "desafio_concurso"

Var
   qtdPessoas: inteiro
   i: inteiro
   nomesAlunos: vetor [1..10] de caractere
   notas1: vetor [1..10] de real
   notas2: vetor [1..10] de real
   medias: vetor [1..10] de real
   qtdAprovados: inteiro
   somaMediasAprovados: real
   nomeMaiorMedia: caractere
   maiorMedia: real
   porcentagemAprovados: real
   mediaAprovados: real
   
Inicio
   escreva("Qual a quantidade de pessoas? ")
   leia(qtdPessoas)
   
   enquanto (qtdPessoas <= 0) ou (qtdPessoas > 10) faca
      escreva("Erro: A quantidade de pessoas deve estar entre 1 e 10. Digite novamente: ")
      leia(qtdPessoas)
   fimenquanto
   
   qtdAprovados <- 0
   somaMediasAprovados <- 0
   
   para i de 1 ate qtdPessoas faca
      escreval("Digite os dados da ", i, "a pessoa:")
      escreva("Nome: ")
      leia(nomesAlunos[i])
      
      enquanto nomesAlunos[i] = "" faca
         escreva("Erro: O nome do aluno nao pode ser vazio. Digite novamente: ")
         leia(nomesAlunos[i])
      fimenquanto
      
      escreva("Nota etapa 1: ")
      leia(notas1[i])
      
      enquanto (notas1[i] < 0) ou (notas1[i] > 100) faca
         escreva("Erro: A nota deve estar  entre 0 e 100. Digite novamente: ")
         leia(notas1[i])
      fimenquanto
      
      escreva("Nota etapa 2: ")
      leia(notas2[i])

      enquanto (notas2[i] < 0) ou (notas2[i] > 100) faca
         escreva("Erro: A nota deve estar  entre 0 e 100. Digite novamente: ")
         leia(notas2[i])
      fimenquanto
      
      medias[i] <- (notas1[i] + notas2[i]) / 2
      
      se i = 1 entao
         nomeMaiorMedia <- nomesAlunos[i]
         maiorMedia <- medias[i]
      senao
         se medias[i] > maiorMedia entao
            nomeMaiorMedia <- nomesAlunos[i]
            maiorMedia <- medias[i]
         fimse
      fimse
   fimpara
   
   escreval
   escreval("TABELA:")
   para i de 1 ate qtdPessoas faca
      escreval(nomesAlunos[i], ", ", notas1[i]:4:1, ", ", notas2[i]:4:1, ", MEDIA = ", medias[i]:4:2)
   fimpara
   
   escreval
   escreval("PESSOAS APROVADAS:")
   para i de 1 ate qtdPessoas faca
      se medias[i] >= 70 entao
         escreval(nomesAlunos[i])
         
         qtdAprovados <- qtdAprovados + 1
         somaMediasAprovados <- somaMediasAprovados + medias[i]
      fimse
   fimpara

   porcentagemAprovados <- (qtdAprovados / qtdPessoas) * 100
   
   escreval
   escreval("Porcentagem de aprovaçao: ", porcentagemAprovados:4:1, " %")
   escreval("Maior media: ", nomeMaiorMedia)

   se qtdAprovados > 0 entao
      mediaAprovados <- somaMediasAprovados / qtdAprovados
      escreval("Nota média dos aprovados: ", mediaAprovados:4:2)
   senao
      escreval("Não há candidatos aprovados")
   fimse
   
Fimalgoritmo