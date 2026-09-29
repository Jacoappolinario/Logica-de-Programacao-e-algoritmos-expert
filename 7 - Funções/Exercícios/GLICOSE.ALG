Algoritmo "glicose"

Var
   valorGlicose : real

// Parametros:
//   medida: quantidade de glicose no sangue (mg/dl)
// Efeito: escreve na tela a classificação da glicose
procedimento mostrarGlicose(medida: real)
inicio
   se medida <= 100 entao
      escreval("Classificacao: Normal")
   senao
      se medida <= 140 entao
         escreval("Classificacao: Elevado")
      senao
         escreval("Classificacao: Diabetes")
      fimse
   fimse
fimprocedimento
   
Inicio
   escreva("Digite o valor da glicose: ")
   leia(valorGlicose)
   
   enquanto valorGlicose <= 0 faca
      escreva("Erro: valor de glicose invalido! Digite novamente: ")
      leia(valorGlicose)
   fimenquanto
   
   mostrarGlicose(valorGlicose)
   
Fimalgoritmo