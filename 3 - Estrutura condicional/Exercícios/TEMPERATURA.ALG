Algoritmo "temperatura"

Var
   escalaTemperatura : caractere
   temperaturaEmFahrenheit, temperaturaEmCelsius : real

Inicio
   escreva("Voce vai digitar a temperatura em qual escala (C/F)? ")
   leia(escalaTemperatura)
   
   se escalaTemperatura = "C" entao
      escreva("Digite a temperatura em Celsius: ")
      leia(temperaturaEmCelsius)

      temperaturaEmFahrenheit <- (temperaturaEmCelsius * 9 / 5) + 32
      escreval("Temperatura equivalente em Fahrenheit: ", temperaturaEmFahrenheit:4:2)
   senao
      se escalaTemperatura = "F" entao
         escreva("Digite a temperatura em Fahrenheit: ")
         leia(temperaturaEmFahrenheit)
         
         temperaturaEmCelsius <- 5 / 9 * (temperaturaEmFahrenheit - 32)
         escreval("Temperatura equivalente em Celsius: ", temperaturaEmCelsius:4:2)
      senao
         escreval("Por favor, informe a escala desejada (use letra maiúscula).")
      fimse
   fimse


Fimalgoritmo