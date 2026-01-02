Algoritmo "troco"



Var

   precoUnitarioProduto : real
   quantidadeUnidadesCompradas : inteiro
   valorDinheiroCliente: Real
   valorTotalCompra: real
   TrocoCompra: real

Inicio

   escreva("Preço unitário do produto: ")
   leia(precoUnitarioProduto)
   escreva("Quantidade comprada: ")
   leia(quantidadeUnidadesCompradas)
   escreva("Dinheiro recebido: ")
   leia(valorDinheiroCliente)
   
   valorTotalCompra <- quantidadeUnidadesCompradas * precoUnitarioProduto
   trocoCompra <- valorDinheiroCliente - valorTotalCompra
   
   escreva("TROCO = ", trocoCompra:4:2)
   
   

Fimalgoritmo