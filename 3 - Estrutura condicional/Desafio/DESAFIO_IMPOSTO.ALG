Algoritmo "desafio_imposto"
// Autor: Jacó Apolinário
// Data: 18/02/2026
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
   ALIQUOTA_ISENCAO = 0.00
   ALIQUOTA_SALARIO_FAIXA_1 = 0.10
   ALIQUOTA_SALARIO_FAIXA_2 = 0.20

   // Alíquotas sobre outras rendas
   ALIQUOTA_SERVICOS = 0.15
   ALIQUOTA_GANHOS_CAPITAL = 0.20

   // Percentual máximo de dedução permitido
   ALIQUOTA_LIMITE_DEDUCAO = 0.30
Var
   // Rendas
   rendaAnualSalarios : real 
   rendaAnualServicos : real 
   rendaAnualGanhosCapital : real
   rendaMensalBruta : real
   
   // Despesas
   despesasMedicas : real
   despesasEducacionais : real
   totalDespesasDedutiveis : real
   
   // Impostos
   valorImpostoSalarios : real
   valorImpostoServicos : real
   valorImpostoGanhosCapital : real
   valorImpostoBrutoTotal : real 
   valorImpostoTotalDevido: real

   // Limites e deduções
   limiteMaximoDeducao : real 
   valorDeducaoAplicada : real 
Inicio
   escreva("Renda anual com salário: ")
   leia(rendaAnualSalarios)
   escreva("Renda anual com prestação de serviço: ")
   leia(rendaAnualServicos)
   escreva("Renda anual com ganho de capital: ")
   leia(rendaAnualGanhosCapital)
   escreva("Gastos médicos: ")
   leia(despesasMedicas)
   escreva("Gastos educacionais: ")
   leia(despesasEducacionais)
   
   rendaMensalBruta <- rendaAnualSalarios / 12
   
   se rendaMensalBruta < LIMITE_ISENCAO entao
      valorImpostoSalarios <- 0
   senao
      se (rendaMensalBruta >= LIMITE_ISENCAO) e (rendaMensalBruta < LIMITE_FAIXA_1) entao
         valorImpostoSalarios <- rendaAnualSalarios * ALIQUOTA_SALARIO_FAIXA_1
      senao
         valorImpostoSalarios <- rendaAnualSalarios * ALIQUOTA_SALARIO_FAIXA_2
      fimse
   fimse
   
   se rendaAnualServicos > 0 entao
      valorImpostoServicos <- rendaAnualServicos * ALIQUOTA_SERVICOS
   senao
      valorImpostoServicos <- 0
   fimse
   
   se rendaAnualGanhosCapital > 0 entao
      valorImpostoGanhosCapital <- rendaAnualGanhosCapital * ALIQUOTA_GANHOS_CAPITAL
   senao
      valorImpostoGanhosCapital <- 0
   fimse

   valorImpostoBrutoTotal <- valorImpostoSalarios + valorImpostoServicos + valorImpostoGanhosCapital
   limiteMaximoDeducao <- valorImpostoBrutoTotal * ALIQUOTA_LIMITE_DEDUCAO
   totalDespesasDedutiveis <- despesasMedicas + despesasEducacionais
   
   se totalDespesasDedutiveis < limiteMaximoDeducao entao
      valorDeducaoAplicada <- totalDespesasDedutiveis
   senao
      valorDeducaoAplicada <- limiteMaximoDeducao
   fimse
   
   valorImpostoTotalDevido <- valorImpostoBrutoTotal - valorDeducaoAplicada
   
   escreval
   escreval("RELATÓRIO DE IMPOSTO DE RENDA")
   escreval
   escreval("CONSOLIDADO DE RENDA:")
   escreval("Imposto sobre salário: ", valorImpostoSalarios:4:2)
   escreval("Imposto sobre serviços: ", valorImpostoServicos:4:2)
   escreval("Imposto sobre ganho de capital: ", valorImpostoGanhosCapital:4:2)
   escreval
   escreval("DEDUÇÕES:")
   escreval("Máximo dedutível: ", limiteMaximoDeducao:4:2)
   escreval("Gastos dedutíveis: ", totalDespesasDedutiveis:4:2)
   escreval
   escreval("RESUMO:")
   escreval("Imposto bruto total: ", valorImpostoBrutoTotal:4:2)
   escreval("Abatimento: ", valorDeducaoAplicada:4:2)
   escreva("Imposto devido: ", valorImpostoTotalDevido:4:2)
Fimalgoritmo