Algoritmo "desafio_telefone"

Var
   qtdClientes : inteiro
   i, j : inteiro

   nomes: vetor [0..9] de caractere
   telefones: vetor [0..9] de caractere
   tiposAssinatura: vetor [0..9] de inteiro
   minutosConsumidos: vetor [0..9] de inteiro
   valoresConta: vetor [0..9] de real

   valoresAssinatura: vetor [0..3, 0..2] de real
   
Inicio
   escreva("Informe a quantidade de clientes: ")
   leia(qtdClientes)
   
   enquanto (qtdClientes <= 0) ou (qtdClientes > 10) faça
      escreva("Erro: Quantidade de clientes invalida. Digite uma quantidade entre 1 e 10: ")
      leia(qtdClientes)
   fimenquanto
   
   para i de 0 ate qtdClientes - 1 faca
      escreval("Dados do ", i + 1, "o. cliente: ")

      escreva("Nome: ")
      leia(nomes[i])
      
      enquanto nomes[i] = "" faca
         escreva("Erro: O nome do cliente não pode ser vazio. Digite o nome do cliente: ")
         leia(nomes[i])
      fimenquanto
      
      escreva("Telefone: ")
      leia(telefones[i])
      
      enquanto telefones[i] = "" faca
         escreva("Erro: O telefone do cliente não pode ser vazio. Digite o telefone do cliente: ")
         leia(telefones[i])
      fimenquanto
      
      escreva("Tipo: ")
      leia(tiposAssinatura[i])
      
      enquanto (tiposAssinatura[i] <> 0) e (tiposAssinatura[i] <> 1) e (tiposAssinatura[i] <> 2) faca
         escreva("Erro: Tipo de assinatura invalido. Digite novamente: ")
         leia(tiposAssinatura[i])
      fimenquanto
      
      escreva("Minutos: ")
      leia(minutosConsumidos[i])
      
      enquanto minutosConsumidos[i] < 0 faca
         escreva("Erro: Minutos consumidos invalidos. Digite novamente: ")
         leia(minutosConsumidos[i])
      fimenquanto
      
      escreval
   fimpara
   
   escreval("Informe o preco basico e excedente de cada tipo de conta:")
   para i de 0 ate 2 faca
      escreval("Tipo ", i, ":")
      para j de 0 ate 1 faca
         leia(valoresAssinatura[i, j])
         
         enquanto valoresAssinatura[i, j] < 0 faca
            escreva("Erro: Preco invalido. Digite um valor maior que zero: ")
            leia(valoresAssinatura[i, j])
         fimenquanto
      fimpara
   fimpara
   
   para i de 0 ate qtdClientes - 1 faca
      se minutosConsumidos[i] <= 90 entao
         valoresConta[i] <- valoresAssinatura[tiposAssinatura[i], 0]
      senao
         valoresConta[i] <- valoresAssinatura[tiposAssinatura[i], 0] + ((minutosConsumidos[i] - 90) * valoresAssinatura[tiposAssinatura[i], 1])
      fimse
   fimpara
   
   escreval
   escreval("RELATÓRIO DE CLIENTES:")
   escreval
   para i de 0 ate qtdClientes - 1 faca
      escreval(nomes[i], ", ", telefones[i], ", Tipo ", tiposAssinatura[i], ", Minutos: ", minutosConsumidos[i], ", Conta = R$ ", valoresConta[i]:4:2)
   fimpara
   
Fimalgoritmo