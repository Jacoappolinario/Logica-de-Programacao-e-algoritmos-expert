Algoritmo "desafio_concurso"
// Autor: Jacó Apolinário
// Data: 14/08/2026
// Descrição: Sistema para cadastro de participantes de um concurso,
// armazenando nome e notas das duas etapas, calculando médias e
// gerando relatório com pessoas aprovadas, porcentagem de aprovação,
// maior média e nota média dos aprovados, informando quando não houver
// candidatos aprovados.

Const
   MAX_PESSOAS = 10
   
Var
   // Controle de entrada / laço
   qtdPessoas, i: inteiro
   
   // Dados dos alunos
   nomesAlunos: vetor [1..MAX_PESSOAS] de caractere
   notasEtapa1: vetor [1..MAX_PESSOAS] de real
   notasEtapa2: vetor [1..MAX_PESSOAS] de real
   medias: vetor [1..MAX_PESSOAS] de real
   
   // Estatísticas / resultados calculados
   qtdAprovados: inteiro
   somaMediasAprovados: real
   indicesAprovados: vetor [1..MAX_PESSOAS] de inteiro
   mediaAprovados: real
   porcentagemAprovados: real
   nomeMaiorMedia: caractere
   maiorMedia: real

Inicio
   escreva("Qual a quantidade de pessoas? ")
   leia(qtdPessoas)
   
   enquanto (qtdPessoas <= 0) ou (qtdPessoas > MAX_PESSOAS) faca
      escreva("Erro: A quantidade de pessoas deve estar entre 1 e ", MAX_PESSOAS, ". Digite novamente: ")
      leia(qtdPessoas)
   fimenquanto
   
   qtdAprovados <- 0
   somaMediasAprovados <- 0
   
   para i de 1 ate qtdPessoas faca
      escreval("Digite os dados da ", i, "a pessoa:")
      escreva("Nome: ")
      leia(nomesAlunos[i])
      
      enquanto nomesAlunos[i] = "" faca
         escreva("Erro: O nome do aluno não pode ser vazio. Digite novamente: ")
         leia(nomesAlunos[i])
      fimenquanto
      
      escreva("Nota etapa 1: ")
      leia(notasEtapa1[i])
      
      enquanto (notasEtapa1[i] < 0) ou (notasEtapa1[i] > 100) faca
         escreva("Erro: A nota deve estar  entre 0 e 100. Digite novamente: ")
         leia(notasEtapa1[i])
      fimenquanto
      
      escreva("Nota etapa 2: ")
      leia(notasEtapa2[i])

      enquanto (notasEtapa2[i] < 0) ou (notasEtapa2[i] > 100) faca
         escreva("Erro: A nota deve estar  entre 0 e 100. Digite novamente: ")
         leia(notasEtapa2[i])
      fimenquanto
      
      medias[i] <- (notasEtapa1[i] + notasEtapa2[i]) / 2
      
      se i = 1 entao
         nomeMaiorMedia <- nomesAlunos[i]
         maiorMedia <- medias[i]
      senao
         se medias[i] > maiorMedia entao
            nomeMaiorMedia <- nomesAlunos[i]
            maiorMedia <- medias[i]
         fimse
      fimse
      
      se medias[i] >= 70 entao
         qtdAprovados <- qtdAprovados + 1
         somaMediasAprovados <- somaMediasAprovados + medias[i]
         indicesAprovados[qtdAprovados] <- i
      fimse
   fimpara
   
   escreval
   escreval("TABELA:")
   para i de 1 ate qtdPessoas faca
      escreval(nomesAlunos[i], ", ", notasEtapa1[i]:4:1, ", ", notasEtapa2[i]:4:1, ", MEDIA = ", medias[i]:4:2)
   fimpara
   
   escreval
   escreval("PESSOAS APROVADAS:")
   para i de 1 ate qtdAprovados faca
      escreval(nomesAlunos[indicesAprovados[i]])
   fimpara

   porcentagemAprovados <- (qtdAprovados * 100.0) / qtdPessoas
   
   escreval
   escreval("Porcentagem de aprovação: ", porcentagemAprovados:4:1, " %")
   escreval("Maior média: ", nomeMaiorMedia)

   se qtdAprovados > 0 entao
      mediaAprovados <- somaMediasAprovados / qtdAprovados
      escreval("Nota média dos aprovados: ", mediaAprovados:4:2)
   senao
      escreval("Não há candidatos aprovados")
   fimse
   
Fimalgoritmo