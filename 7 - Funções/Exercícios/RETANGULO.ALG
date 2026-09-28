Algoritmo "retangulo"

// Parametros:
//   valor: valor a ser validado.
//   mensagemErro: mensagem especifica para o valor verificado.
// Efeito: repete a leitura ate o valor ser positivo (zero e negativos sao rejeitados).
procedimento validarEntrada(var valor: real; mensagemErro: caractere)
inicio
   enquanto valor <= 0 faca
      escreva(mensagemErro)
      leia(valor)
   fimenquanto
fimprocedimento

// Parametros:
//   base: base do retangulo.
//   altura: altura do retangulo.
// Efeito: retorna o valor da diagonal do retangulo.
funcao calcularDiagonal(base: real; altura: real) : real
inicio
   retorne RaizQ(base * base + altura * altura)
fimfuncao

// Parametros:
//   base: base do retangulo.
//   altura: altura do retangulo.
// Efeito: retorna o valor da area do retangulo.
funcao calcularArea(base: real; altura: real) : real
inicio
   retorne base * altura
fimfuncao

// Parametros:
//   base: base do retangulo.
//   altura: altura do retangulo.
// Efeito: retorna o valor de perimetro do retangulo.
funcao calcularPerimetro(base: real; altura: real) : real
inicio
   retorne 2 * (base + altura)
fimfuncao

Var
   baseRetangulo, alturaRetangulo : real
   diagonal, area, perimetro : real

Inicio
   escreva("Digite o valor da base do retangulo: ")
   leia(baseRetangulo)
   
   validarEntrada(baseRetangulo, "Erro: valor de base invalido! Digite um valor acima de zero: ")
   
   escreva("Digite o valor da altura do retangulo: ")
   leia(alturaRetangulo)
   
   validarEntrada(alturaRetangulo, "Erro: valor de altura invalido! Digite um valor acima de zero: ")
   
   diagonal <- calcularDiagonal(baseRetangulo, alturaRetangulo)
   area <- calcularArea(baseRetangulo, alturaRetangulo)
   perimetro <- calcularPerimetro(baseRetangulo, alturaRetangulo)
   
   escreval("Diagonal = ", diagonal:4:2)
   escreval("Area = ", area:4:2)
   escreval("Perimetro = ", perimetro:4:2)
   
Fimalgoritmo
