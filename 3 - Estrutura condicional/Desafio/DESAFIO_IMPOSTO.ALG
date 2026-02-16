Algoritmo "desafio_imposto"

Var
   rendaAnualSalario, rendaAnualPrestacaoDeServico, rendaAnualGanhoDeCapital : real
   gastosMedicos, gastosEducacionais, rendaMensal : real
   impostoSalario, impostoServicos, impostoGanhoDeCapital : real
   maximoDedutivel, gastosDedutiveis, impostoBrutoTotal, abatimento, impostoDevido: real
Inicio
   escreva("Renda anual com salário: ")
   leia(rendaAnualSalario)
   escreva("Renda anual com prestação de serviço: ")
   leia(rendaAnualPrestacaoDeServico)
   escreva("Renda anual com ganho de capital: ")
   leia(rendaAnualGanhoDeCapital)
   escreva("Gastos médicos: ")
   leia(gastosMedicos)
   escreva("Gastos educacionais: ")
   leia(gastosEducacionais)
   
   rendaMensal <- rendaAnualSalario / 12
   
   se rendaMensal < 3000 entao
      impostoSalario <- 0.00
   senao
      se (rendaMensal >= 3000) e (rendaMensal < 5000) entao
         impostoSalario <- rendaAnualSalario * 10 / 100
      senao
         impostoSalario <- rendaAnualSalario * 20 / 100
      fimse
   fimse
   
   se rendaAnualPrestacaoDeServico > 0 entao
      impostoServicos <- rendaAnualPrestacaoDeServico * 15 / 100
   senao
      impostoServicos <- 0.00
   fimse
   
   se rendaAnualGanhoDeCapital > 0 entao
      impostoGanhoDeCapital <- rendaAnualGanhoDeCapital * 20 / 100
   senao
      impostoGanhoDeCapital <- 0.00
   fimse
   
   maximoDedutivel <- (impostoSalario + impostoServicos + impostoGanhoDeCapital) * (30 / 100)
   gastosDedutiveis <- gastosMedicos + gastosEducacionais
   
   impostoBrutoTotal <- impostoSalario + impostoServicos + impostoGanhoDeCapital
   
   se gastosDedutiveis < maximoDedutivel entao
      abatimento <- gastosDedutiveis
   senao
      abatimento <- maximoDedutivel
   fimse
   
   impostoDevido <- impostoBrutoTotal - abatimento
   
   escreval
   escreval("RELATÓRIO DE IMPOSTO DE RENDA")
   escreval
   escreval("CONSOLIDADO DE RENDA:")
   escreval("Imposto sobre salário: ", impostoSalario:4:2)
   escreval("Imposto sobre serviços: ", impostoServicos:4:2)
   escreval("Imposto sobre ganho de capital: ", impostoGanhoDeCapital:4:2)
   escreval
   escreval("DEDUÇÕES:")
   escreval("Máximo dedutível: ", maximoDedutivel:4:2)
   escreval("Gastos dedutíveis: ", gastosDedutiveis:4:2)
   escreval
   escreval("RESUMO:")
   escreval("Imposto bruto total: ", impostoBrutoTotal:4:2)
   escreval("Abatimento: ", abatimento:4:2)
   escreva("Imposto devido: ", impostoDevido:4:2)
Fimalgoritmo