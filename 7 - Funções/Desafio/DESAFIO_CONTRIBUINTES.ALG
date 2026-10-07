Algoritmo "desafio_contribuintes"
// Autor: Jacó Apolinário
// Data: 06/10/2026
// Descrição: Sistema para cálculo do imposto de renda anual,
// considerando diferentes fontes de renda (salários, serviços e
// ganhos de capital), aplicação de alíquotas progressivas,
// cálculo de imposto bruto total e abatimento limitado
// por percentual máximo de dedução.

const
   // Limites de faixa de salário
   LIMITE_ISENCAO = 3000
   LIMITE_FAIXA_1 = 5000

   // Alíquotas sobre salário
   ALIQUOTA_SALARIO_FAIXA_1 = 0.10
   ALIQUOTA_SALARIO_FAIXA_2 = 0.20

   // Alíquotas sobre outras rendas
   ALIQUOTA_SERVICOS = 0.15
   ALIQUOTA_GANHOS_CAPITAL = 0.20

   // Percentual máximo de dedução permitido
   ALIQUOTA_LIMITE_DEDUCAO = 0.30
   
Var
   // Rendimentos anuais
   rendimentoSalarioAnual : real
   rendimentoServicosAnual : real
   rendimentoGanhoCapitalAnual : real
   
   // Despesas dedutíveis
   despesaMedica : real
   despesaEducacional : real
   
   // Imposto por tipo de rendimento
   impostoSalario : real
   impostoServicos : real
   impostoGanhoCapital : real
   
   // Totais
   impostoBruto : real
   abatimentoImposto : real
   impostoDevido : real

// Parametros:
//   rotulo: pergunta exibida na leitura (a função acrescenta ": ")
// Efeito: valor lido, maior ou igual a zero
funcao lerValorNaoNegativo(rotulo: caractere) : real
var
   valor : real
   
inicio
   escreva(rotulo, ": ")
   leia(valor)
   
   enquanto valor < 0 faca
      escreva("Erro: valor inválido! Digite um valor maior ou igual a zero: ")
      leia(valor)
   fimenquanto
   
   retorne valor
fimfuncao

// Parametros:
//   quantia: valor recebido como salário
// Efeito: retorna o imposto a ser pago sobre o salário
funcao impostoSobreSalario(quantia: real) : real
var
   rendimentoSalarioMensal : real
   
inicio
   rendimentoSalarioMensal <- quantia / 12

   se rendimentoSalarioMensal < LIMITE_ISENCAO entao
      retorne 0
   senao
      se rendimentoSalarioMensal < LIMITE_FAIXA_1  entao
         retorne quantia * ALIQUOTA_SALARIO_FAIXA_1
      senao
         retorne quantia * ALIQUOTA_SALARIO_FAIXA_2
      fimse
   fimse
fimfuncao

// Parametros:
//   quantia: valor recebido como prestação de serviços
// Efeito: retorna o imposto a ser pago sobre prestação de serviços
funcao impostoSobreServicos(quantia: real) : real
inicio
   se quantia > 0 entao
      retorne quantia * ALIQUOTA_SERVICOS
   senao
      retorne 0
   fimse
fimfuncao

// Parametros:
//   quantia: valor recebido como ganho de capital
// Efeito: retorna o imposto a ser pago sobre ganhos de capital
funcao impostoSobreGC(quantia: real) : real
inicio
   se quantia > 0 entao
      retorne quantia * ALIQUOTA_GANHOS_CAPITAL
   senao
      retorne 0
   fimse
fimfuncao

// Parametros:
//   salario: valor recebido como salário
//   servicos: valor recebido como prestação de serviços
//   gc: valor recebido como ganho de capital
// Efeito: retorna o imposto bruto total a ser pago
funcao impostoBrutoTotal(salario: real; servicos: real; gc: real) : real
inicio
   retorne impostoSobreSalario(salario) + impostoSobreServicos(servicos) + impostoSobreGC(gc)
fimfuncao

// Parametros:
//   salario: valor recebido como salário
//   servicos: valor recebido como prestação de serviços
//   gc: valor recebido como ganho de capital
//   gastosMedicos: valor gasto com despesas médicas
//   gastosEducacionais: valor gasto com despesas educacionais
// Efeito: retorna o valor que o contribuinte pode abater no seu imposto
funcao abatimento(salario: real; servicos: real; gc: real; gastosMedicos: real; gastosEducacionais: real) : real
var
   totalDespesasDedutiveis : real
   limiteMaximoDeducao: real
   
inicio
   limiteMaximoDeducao <- impostoBrutoTotal(salario, servicos, gc) * ALIQUOTA_LIMITE_DEDUCAO
   totalDespesasDedutiveis <- gastosMedicos + gastosEducacionais
   
   se totalDespesasDedutiveis < limiteMaximoDeducao entao
      retorne totalDespesasDedutiveis
   senao
      retorne limiteMaximoDeducao
   fimse
fimfuncao

// Parametros:
//   valorBruto: soma dos impostos sobre salário, serviços e ganho de capital
//   abatimentoCalculado: valor abatido do imposto bruto
// Efeito: retorna o imposto devido
funcao calcularImpostoDevido(valorBruto: real; abatimentoCalculado: real) : real
inicio
   retorne valorBruto - abatimentoCalculado
fimfuncao

// Parametros:
//   totalSalario: imposto sobre o rendimento de salário
//   totalServicos: imposto sobre o rendimento de prestação de serviços
//   totalGC: imposto sobre o rendimento de ganho de capital
//   totalBruto: soma dos impostos sobre salário, serviços e ganho de capital
//   totalAbatido: valor abatido do imposto bruto
//   totalDevido: imposto bruto menos o abatimento
// Efeito: exibe na tela o relatório com os valores de imposto
procedimento exibirRelatorio(totalSalario: real; totalServicos: real; totalGC: real; totalBruto: real; totalAbatido: real; totalDevido: real)
inicio
   escreval
   escreval("RELATÓRIO:")
   escreval("Imposto sobre salário: ", totalSalario:4:2)
   escreval("Imposto sobre serviços: ", totalServicos:4:2)
   escreval("Imposto sobre ganho de capital: ", totalGC:4:2)
   escreval("Imposto bruto total: ", totalBruto:4:2)
   escreval("Abatimento: ", totalAbatido:4:2)
   escreval("Imposto devido: ", totalDevido:4:2)
fimprocedimento


Inicio
   escreval("Digite os dados do contribuinte:")
   
   rendimentoSalarioAnual <- lerValorNaoNegativo("Renda anual com salário")
   rendimentoServicosAnual <- lerValorNaoNegativo("Renda anual com prestação de serviço")
   rendimentoGanhoCapitalAnual <- lerValorNaoNegativo("Renda anual com ganho de capital")

   despesaMedica <- lerValorNaoNegativo("Gastos médicos")
   despesaEducacional <- lerValorNaoNegativo("Gastos educacionais")
   
   impostoSalario <- impostoSobreSalario(rendimentoSalarioAnual)
   impostoServicos <- impostoSobreServicos(rendimentoServicosAnual)
   impostoGanhoCapital <- impostoSobreGC(rendimentoGanhoCapitalAnual)
   
   impostoBruto <- impostoBrutoTotal(rendimentoSalarioAnual, rendimentoServicosAnual, rendimentoGanhoCapitalAnual)
   abatimentoImposto <- abatimento(rendimentoSalarioAnual, rendimentoServicosAnual, rendimentoGanhoCapitalAnual, despesaMedica, despesaEducacional)
   impostoDevido <- calcularImpostoDevido(impostoBruto, abatimentoImposto)
   
   exibirRelatorio(impostoSalario, impostoServicos, impostoGanhoCapital, impostoBruto, abatimentoImposto, impostoDevido)
Fimalgoritmo