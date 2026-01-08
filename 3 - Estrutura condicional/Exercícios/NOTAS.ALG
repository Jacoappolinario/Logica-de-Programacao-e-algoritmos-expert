Algoritmo "notas"

Var
   primeiraNota, segundaNota, notaFinal : real

Inicio
   escreva("Digite a primeira nota: ")
   leia(primeiraNota)
   escreva("Digite a segunda nota: ")
   leia(segundaNota)
   
   notaFinal <- primeiraNota + segundaNota
   
   se notaFinal >= 60 entao
      escreva("NOTA FINAL", notaFinal)
   senao
      escreval("NOTA FINAL = ", notaFinal:1:1)
      escreva("REPROVADO")
   fimse

Fimalgoritmo