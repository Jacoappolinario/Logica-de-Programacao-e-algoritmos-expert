Algoritmo "senha_fixa"

const
   SENHA_CORRETA = 2002
Var
   senhaInformada : inteiro
Inicio
   escreva("Digite a senha: ")
   leia(senhaInformada)
   
   enquanto senhaInformada <> SENHA_CORRETA faca
      escreva("Senha Invalida! Tente novamente: ")
      leia(senhaInformada)
   fimenquanto
   
   escreval("Acesso permitido!")
Fimalgoritmo