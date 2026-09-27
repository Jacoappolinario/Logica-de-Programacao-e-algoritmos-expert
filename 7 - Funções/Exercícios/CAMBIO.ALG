Algoritmo "cambio"

// Parametros:
//   valor: valor a ser validado
//   mensagemErro: mensagem especifica para o valor verificado
// Efeito: caso o valor seja invalido, informa erro e pede para ler o valor de novo
procedimento validaEntrada(var valor: real; mensagemErro: caractere)
inicio
   enquanto valor <= 0 faca
      escreva(mensagemErro)
      leia(valor)
   fimenquanto
fimprocedimento

// Parametros:
//   quantia: valor em reais
//   cotacao: valor da cotacao do dólar
// Efeito: retorna o valor equivalente em dolares
funcao realParaDolar(quantia: real; cotacao: real) : real
inicio
   retorne quantia / cotacao
fimfuncao

Var
   cotacaoDolar, quantiaReais, valorDolar : real
   
Inicio
   escreva("Digite a cotacao do dolar: ")
   leia(cotacaoDolar)
   
   validaEntrada(cotacaoDolar, "Erro: valor de cotacao invalido! Digite um valor acima de zero: ")

   escreva("Digite a quantia em reais: ")
   leia(quantiaReais)
   
   validaEntrada(quantiaReais, "Erro: quantia em reais invalida! Digite um valor acima de zero: ")
   
   valorDolar <- realParaDolar(quantiaReais, cotacaoDolar)
   
   escreva("Voce pode comprar ", valorDolar:4:2, " dolares com esta quantia")
   
Fimalgoritmo