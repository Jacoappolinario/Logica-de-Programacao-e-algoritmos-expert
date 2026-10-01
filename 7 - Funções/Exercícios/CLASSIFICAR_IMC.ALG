Algoritmo "classificar_imc"

Var
   pesoPessoa : real
   alturaPessoa: real

// Parametros:
//   mensagemPedido: mensagem para pedir o valor
//   mensagemErro: mensagem exibida quando o valor for invalido
// Efeito: repete a leitura ate o valor ser acima de zero e retorna o valor lido
funcao lerValorPositivo(mensagemPedido: caractere; mensagemErro: caractere) : real
var valor : real
inicio
   escreva(mensagemPedido)
   leia(valor)

   enquanto valor <= 0 faca
      escreva(mensagemErro)
      leia(valor)
   fimenquanto
   
   retorne valor
fimfuncao

// Parametros:
//   peso: peso da pessoa
//   altura: altura da pessoa
// Efeito: retorna o resultado do calculo de IMC
funcao calcularImc(peso: real; altura: real) : real
inicio
   retorne peso / (altura * altura)
fimfuncao

// Parametros:
//   imc: valor de IMC
// Efeito: retorna a classificação de IMC
funcao classificarImc(imc: real) : caractere
var classificacao : caractere
inicio
   se imc < 20 entao
      classificacao <- "abaixo do peso"
   senao
      se imc < 25 entao
         classificacao <- "peso normal"
      senao
         se imc < 30 entao
            classificacao <- "sobre peso"
         senao
            classificacao <- "obeso"
         fimse
      fimse
   fimse
   
   retorne classificacao
fimfuncao
   
Inicio
   pesoPessoa <- lerValorPositivo("Digite o peso: ", "Erro: peso inválido! Digite novamente: ")
   
   alturaPessoa <- lerValorPositivo("Digite a altura: ", "Erro: altura inválida! Digite novamente: ")
   
   escreva("Resultado do IMC: ", classificarImc(calcularImc(pesoPessoa, alturaPessoa)))
   
Fimalgoritmo