Algoritmo "imc"

// Parametros:
//   valor: valor que sera validado
//   mensagemErro: mensagem caso o valor nao seja valido
// Efeito: solicita o valor novamente enquanto nao for maior que zero
procedimento validaValor(var valor: real; mensagemErro: caractere)
inicio
   enquanto valor <= 0 faca
      escreva(mensagemErro)
      leia(valor)
   fimenquanto
fimprocedimento

// Parametros:
//   peso: peso da pessoa
//   altura: altura da pessoa
// Efeito: retorna o valor da IMC da pessoa
funcao imc(peso: real; altura: real) : real
inicio
   retorne peso / (altura * altura)
fimfuncao

Var
   peso, altura : real
   resultado : real
Inicio
   escreva("Digite o peso: ")
   leia(peso)
   
   validaValor(peso, "Peso invalido! Digite um peso maior que zero: ")
   
   escreva("Digite a altura: ")
   leia(altura)
   
   validaValor(altura, "Altura invalida! Digite uma altura maior que zero: ")
   
   resultado <- imc(peso, altura)
   
   escreval("IMC = ", resultado:4:2)
Fimalgoritmo