Algoritmo "troco_verificado"

Var
   precoUnitario : real
   quantidadeComprada : inteiro
   dinheiroRecebido : real
   troco: real
   resto : real
Inicio
   escreva("Preço unitário do produto: ")
   leia(precoUnitario)
   escreva("Quantidade comprada: ")
   leia(quantidadeComprada)
   escreva("Dinheiro recebido: ")
   leia(dinheiroRecebido)
   
   se dinheiroRecebido >= (quantidadeComprada * precoUnitario) entao
      troco <- dinheiroRecebido - quantidadeComprada * precoUnitario)
      escreval("TROCO = ", troco:4:2)
   senao
      resto <- quantidadeComprada * precoUnitario - dinheiroRecebido
      escreval("DINHEIRO INSUFICIENTE. FALTAM ", resto:4:2, " REAIS")
   fimse

Fimalgoritmo