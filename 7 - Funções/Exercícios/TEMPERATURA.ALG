Algoritmo "temperatura"

// Parametros
//   f: temperatura em Fahrenheit
// Efeito: retorna a temperatura equivalente em Celsius
funcao fahrenheitParaCelsius(f: real) : real
inicio
   retorne 5.0 / 9.0 * (f - 32)
fimfuncao

Var
   temperaturaFahrenheit, temperaturaCelsius : real
   
Inicio
   escreva("Digite a temperatura em Fahrenheit: ")
   leia(temperaturaFahrenheit)
   
   temperaturaCelsius <- fahrenheitParaCelsius(temperaturaFahrenheit)
   
   escreval("Temperatura em Celsius = ", temperaturaCelsius:4:2)
Fimalgoritmo