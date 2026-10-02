Algoritmo "salario_liquido"

Var
   valorSalarioBruto : real
   resultadoSalarioLiquido : real
   
// Parametros:
//   quantia: valor do salário bruto
// Efeito: retorna o imposto a ser pago
funcao imposto(quantia: real) : real
inicio
   se quantia <= 4000 entao
      retorne quantia * 0.20
   senao
      retorne quantia * 0.25
   fimse
fimfuncao

// Parametros:
//   quantia: valor do salário bruto
// Efeito: retorna o desconto de previdência a ser pago
funcao previdencia(quantia: real) : real
inicio
   se quantia <= 1500 entao
      retorne quantia * 0.10
   senao
      retorne quantia * 0.15
   fimse
fimfuncao

// Parametros:
//   quantia: valor do salário bruto
// Efeito: retorna o valor do salário líquido
funcao salarioLiquido(quantia: real) : real
inicio
   retorne quantia - imposto(quantia) - previdencia(quantia)
fimfuncao
   
Inicio
   escreva("Digite o valor do salario bruto: ")
   leia(valorSalarioBruto)
   
   enquanto valorSalarioBruto <= 0 faca
      escreva("Erro: valor de salario bruto invalido! Digite um valor acima de zero: ")
      leia(valorSalarioBruto)
   fimenquanto
   
   resultadoSalarioLiquido <- salarioLiquido(valorSalarioBruto)
   
   escreva("Salario liquido = R$ ", resultadoSalarioLiquido:4:2)
   
Fimalgoritmo