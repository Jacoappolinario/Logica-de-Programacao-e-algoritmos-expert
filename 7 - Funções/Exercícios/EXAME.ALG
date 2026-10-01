Algoritmo "exame"

Var
   medidaGlicose, medidaTriglicerideos, medidaColesterol : real

// Parametros:
//   valor: valor a ser validado
//   mensagemErro: mensagem especifica para o valor verificado
// Efeito: repete a leitura ate o valor ser acima de zero
procedimento validarEntrada(var valor: real; mensagemErro: caractere)
inicio
   enquanto valor <= 0 faca
      escreva(mensagemErro)
      leia(valor)
   fimenquanto
fimprocedimento

// Parametros:
//   medida: quantidade de glicose no sangue (mg/dl)
// Efeito: escreve na tela a classificação da glicose
procedimento mostrarGlicose(medida: real)
var classificacao : caractere
inicio
   se medida <= 100 entao
      classificacao <- "Normal"
   senao
      se medida <= 140 entao
         classificacao <- "Elevado"
      senao
         classificacao <- "Diabetes"
      fimse
   fimse
   
   escreval("Classificação: ", classificacao)
fimprocedimento

// Parametros:
//   medida: quantidade de triglicerídeos no sangue (mg/dl)
// Efeito: escreve na tela a classificação de triglicerídeos
procedimento mostrarTriglicerideos(medida: real)
var classificacao : caractere
inicio
   se medida <= 200 entao
      classificacao <- "Desejável"
   senao
      classificacao <- "Aumentado"
   fimse
   
   escreval("Classificação: ", classificacao)
fimprocedimento

// Parametros:
//   medida: quantidade de colesterol no sangue (mg/dl)
// Efeito: escreve na tela a classificação de colesterol
procedimento mostrarColesterol(medida: real)
var classificacao : caractere
inicio
   se medida <= 200 entao
      classificacao <- "Desejável"
   senao
      se medida <= 240 entao
         classificacao <- "Limiar"
      senao
         classificacao <- "Elevado"
      fimse
   fimse

   escreval("Classificação: ", classificacao)
fimprocedimento
   
Inicio
   escreva("Medida de glicose: ")
   leia(medidaGlicose)
   
   validarEntrada(medidaGlicose, "Erro: medida de glicose inválida! Digite novamente: ")

   mostrarGlicose(medidaGlicose)
   
   escreva("Medida de triglicerídeos: ")
   leia(medidaTriglicerideos)
   
   validarEntrada(medidaTriglicerideos, "Erro: medida de triglicerídeos inválida! Digite novamente: ")
   
   mostrarTriglicerideos(medidaTriglicerideos)
   
   escreva("Medida de colesterol: ")
   leia(medidaColesterol)
   
   validarEntrada(medidaColesterol, "Erro: medida de colesterol inválida! Digite novamente: ")
   
   mostrarColesterol(medidaColesterol)
   
Fimalgoritmo