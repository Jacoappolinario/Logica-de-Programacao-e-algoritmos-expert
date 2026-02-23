Algoritmo "lanchonete"

Var
   codigoDoProduto, quantidadeComprada : inteiro
   totalCompra : real
Inicio
   escreva("Codigo do produto comprado: ")
   leia(codigoDoProduto)
   escreva("Quantidade comprada: ")
   leia(quantidadeComprada)
   
   escolha codigoDoProduto
   caso 1
      totalCompra <- quantidadeComprada * 5.00
   caso 2
      totalCompra <- quantidadeComprada * 3.50
   caso 3
      totalCompra <- quantidadeComprada * 4.80
   caso 4
      totalCompra <- quantidadeComprada * 8.90
   caso 5
      totalCompra <- quantidadeComprada * 7.32
   fimescolha
   
   escreval("Valor a pagar: R$ ", totalCompra:4:2)
   
Fimalgoritmo