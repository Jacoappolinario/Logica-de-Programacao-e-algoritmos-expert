Algoritmo "aumento"

Var
   salario, salarioNovo, aumento : real
   porcentagem : inteiro
Inicio
   escreva("Digite o salario da pessoa: ")
   leia(salario)
   
   se salario <= 1000 entao
      porcentagem <- 20
   senao
      se (salario > 1000) e (salario <= 3000) entao
         porcentagem <- 15
      senao
         se (salario > 3000) e (salario <= 8000) entao
            porcentagem <- 10
         senao
            se (salario > 8000) entao
             porcentagem <- 5
            fimse
         fimse
      fimse
   fimse
   
   aumento <- salario * (porcentagem / 100)
   salarioNovo <- salario + aumento
   
   escreval("Novo salario = R$ ", salarioNovo:4:2)
   escreval("Aumento = R$ ", aumento:4:2)
   escreva("Porcentagem = ", porcentagem, " %")
Fimalgoritmo