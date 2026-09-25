Algoritmo "financiamento"

Var
   valorTotalImovel : real
   valorEntradaImovel : real
   qtdMeses : inteiro
   valorPrestacao : real

// Parametros:
//   total: valor total do imóvel
//   entrada: valor pago na entrada do financiamento
//   meses: quantidades de meses em que o restante será financiado
// Efeito: retorna o valor da prestação do financiamento sem juros
funcao prestacao(total: real; entrada: real; meses: inteiro) : real
inicio
   retorne (total - entrada) / meses
fimfuncao
   
Inicio
   escreva("Valor total do imovel: ")
   leia(valorTotalImovel)
   
   enquanto valorTotalImovel <= 0 faca
      escreva("Valor total invalido! Digite um valor maior que zero: ")
      leia(valorTotalImovel)
   fimenquanto
   
   escreva("Valor pago na entrada: ")
   leia(valorEntradaImovel)
   
   enquanto valorEntradaImovel <= 0 faca
      escreva("Valor de entrada invalido! Digite um valor maior que zero: ")
      leia(valorEntradaImovel)
   fimenquanto
   
   enquanto valorEntradaImovel >= valorTotalImovel faca
      escreva("Entrada não pode ser maior ou igual ao valor do imovel! Digite novamente: ")
      leia(valorEntradaImovel)
   fimenquanto
   
   escreva("Sera financiado em quantos meses? ")
   leia(qtdMeses)
   
   enquanto qtdMeses < 1 faca
      escreva("Numero meses invalido! Digite um valor maior igual ou maior que um: ")
      leia(qtdMeses)
   fimenquanto

   valorPrestacao <- prestacao(valorTotalImovel, valorEntradaImovel, qtdMeses)

   escreva("Valor de cada prestacao: ", valorPrestacao:4:2)
   
Fimalgoritmo