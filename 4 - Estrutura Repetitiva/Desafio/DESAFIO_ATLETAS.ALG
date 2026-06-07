Algoritmo "desafio_atletas"
// Autor: Jacó Apolinário
// Data: 18/02/2026
// Descrição: Sistema para cadastro de atletas, com validação
// de sexo, altura e peso, gerando relatório com peso médio,
// atleta mais alto, porcentagem de homens e altura média das
// mulheres.

Var
   // Controle
   quantidadeAtletas, i : inteiro
   
   // Dados do Atleta
   nomeAtleta : caractere
   sexoAtleta : caractere
   alturaAtleta : real
   pesoAtleta : real

   // Contadores
   totalHomens : inteiro
   totalMulheres : inteiro
   
   // Acumuladores
   somaAlturasMulheres : real
   somaPesos : real
   
   // Maior Altura
   nomeMaiorAtleta : caractere
   alturaMaiorAtleta : real
   
   // Resultados Calculados
   pesoMedioAtletas : real
   alturaMediaMulheres : real
   porcentagemHomens : real
   
Inicio
   escreva("Qual a quantidade de atletas? ")
   leia(quantidadeAtletas)
   
   enquanto (quantidadeAtletas <= 0) faca
      escreva("Valor invalido! Favor digitar um valor positivo: ")
      leia(quantidadeAtletas)
   fimenquanto
   
   somaPesos <- 0
   totalHomens <- 0
   totalMulheres <- 0
   somaAlturasMulheres <- 0
   
   para i de 1 ate quantidadeAtletas faca
      escreval("Digite os dados do atleta numero ", i, ": ")
      escreva("Nome: ")
      leia(nomeAtleta)
      
      escreva("Sexo: ")
      leia(sexoAtleta)
      
      enquanto (sexoAtleta <> "F") e (sexoAtleta <> "M") faca
         escreva("Valor invalido! Favor digitar F ou M: ")
         leia(sexoAtleta)
      fimenquanto
      
      escreva("Altura: ")
      leia(alturaAtleta)
      
      enquanto alturaAtleta <= 0 faca
         escreva("Valor invalido! Favor digitar um valor positivo: ")
         leia(alturaAtleta)
      fimenquanto
      
      escreva("Peso: ")
      leia(pesoAtleta)
      
      enquanto pesoAtleta <= 0 faca
         escreva("Valor invalido! Favor digitar um valor positivo: ")
         leia(pesoAtleta)
      fimenquanto
      
      somaPesos <- somaPesos + pesoAtleta
      
      se i = 1 entao
         nomeMaiorAtleta <- nomeAtleta
         alturaMaiorAtleta <- alturaAtleta
      senao
         se alturaAtleta > alturaMaiorAtleta entao
            nomeMaiorAtleta <- nomeAtleta
            alturaMaiorAtleta <- alturaAtleta
         fimse
      fimse
      
      se sexoAtleta = "M" entao
         totalHomens <- totalHomens + 1
      senao
         totalMulheres <- totalMulheres + 1
         somaAlturasMulheres <- somaAlturasMulheres + alturaAtleta
      fimse
   fimpara
   
   pesoMedioAtletas <- somaPesos / quantidadeAtletas
   
   escreval
   escreval("RELATÓRIO:")
   escreval("Peso médio dos atletas: ", pesoMedioAtletas:5:2)
   escreval("Atleta mais alto: ", nomeMaiorAtleta)

   se totalHomens > 0 entao
      porcentagemHomens <- (totalHomens / quantidadeAtletas) * 100
      escreval("Porcentagem de homens: ", porcentagemHomens:5:1, "%")
   senao
      escreval("Não há homens cadastrados")
   fimse
   
   se totalMulheres > 0 entao
      alturaMediaMulheres <- somaAlturasMulheres / totalMulheres
      escreval("Altura média das mulheres: ", alturaMediaMulheres:0:2)
   senao
      escreval("Não há mulheres cadastradas")
   fimse

Fimalgoritmo