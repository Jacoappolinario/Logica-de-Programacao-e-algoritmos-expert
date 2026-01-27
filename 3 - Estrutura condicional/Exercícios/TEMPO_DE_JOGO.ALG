Algoritmo "tempo_de_jogo"

Var
   horaInicial, horaFinal, totalMinutosHoraInicial, totalMinutosHoraFinal, duracao : Inteiro
Inicio
   escreva("Hora inicial: ")
   leia(horaInicial)
   escreva("Hora final: ")
   leia(horaFinal)
   
   totalMinutosHoraInicial <- horaInicial * 60
   totalMinutosHoraFinal <- horaFinal * 60
   
   se totalMinutosHoraFinal < totalMinutosHoraInicial entao
      totalMinutosHoraFinal <- totalMinutosHoraFinal + 1440
   fimse
   
   duracao <- (totalMinutosHoraFinal - totalMinutosHoraInicial) \ 60
   
   escreva("O JOGO DUROU ", duracao, " HORAS (S)")
Fimalgoritmo