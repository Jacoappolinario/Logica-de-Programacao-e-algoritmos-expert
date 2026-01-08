Algoritmo "troco_verificado"

Var
   precoUnitario : real
   quantidadeComprada : inteiro
   dinheiroRecebido : real
   resultadoCompra : real
   saldoDevedor : real
   troco: real
Inicio
   escreva("Preço unitário do produto: ")
   leia(precoUnitario)
   escreva("Quantidade comprada: ")
   leia(quantidadeComprada)
   escreva("Dinheiro recebido: ")
   leia(dinheiroRecebido)
   
   resultadoCompra <- dinheiroRecebido - (quantidadeComprada * precoUnitario)
   
   se resultadoCompra < 0 entao
      saldoDevedor <- Abs(resultadoCompra)

      escreva("DINHEIRO INSUFICIENTE. FALTAM ", saldoDevedor:4:2, " REAIS")
   senao
      troco <- resultadoCompra
      escreva("TROCO = ", troco:4:2)
   fimse

Fimalgoritmo