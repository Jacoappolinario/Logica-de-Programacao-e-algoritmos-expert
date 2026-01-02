Algoritmo "duracao"



Var

   tempoEmSegundos, horas, resto, minutos, segundos : inteiro

Inicio

   escreva("Digite a duracao em segundos: ")
   leia(tempoEmSegundos)
   
   horas <- tempoEmSegundos \ 3600
   resto <- (tempoEmSegundos % 3600)
   
   minutos <-  resto \ 60
   segundos <- resto % 60
   
   escreva(horas, ":", minutos, ":", segundos)

Fimalgoritmo