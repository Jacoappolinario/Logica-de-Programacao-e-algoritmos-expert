Algoritmo "desafio_telefone"
// Autor: Jacó Apolinário
// Data: 16/09/2026
// Descrição: cadastra clientes de telefonia (nome, telefone, tipo
// 0/1/2 e minutos) e calcula a conta de cada um, cobrando por
// minuto que passar do limite da assinatura.

Const
   MAX_PESSOAS = 9
   
   QTD_LINHAS_VALORES_ASSINATURA = 2
   QTD_COLUNAS_VALORES_ASSINATURA = 1
   
   MAX_MINUTOS_CONSUMIDOS = 90
   
   COLUNA_PRECO_BASICO = 0
   COLUNA_PRECO_MINUTOS_EXCEDENTE = 1
   
Var
   qtdClientes : inteiro
   i, j : inteiro

   nomes: vetor [0..MAX_PESSOAS] de caractere
   telefones: vetor [0..MAX_PESSOAS] de caractere
   tiposAssinatura: vetor [0..MAX_PESSOAS] de inteiro
   minutosConsumidos: vetor [0..MAX_PESSOAS] de inteiro
   
   valoresConta: vetor [0..MAX_PESSOAS] de real

   precosAssinatura: vetor [0..QTD_LINHAS_VALORES_ASSINATURA, 0..QTD_COLUNAS_VALORES_ASSINATURA] de real
   
Inicio
   escreva("Informe a quantidade de clientes: ")
   leia(qtdClientes)
   
   enquanto (qtdClientes <= 0) ou (qtdClientes > MAX_PESSOAS) faça
      escreva("Erro: Quantidade de clientes invalida. Digite uma quantidade entre 1 e", MAX_PESSOAS + 1, ": ")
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
      
      enquanto (tiposAssinatura[i] < 0) ou (tiposAssinatura[i] > 2) faca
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
   para i de 0 ate QTD_LINHAS_VALORES_ASSINATURA faca
      escreval("Tipo ", i, ":")
      para j de 0 ate QTD_COLUNAS_VALORES_ASSINATURA faca
         leia(precosAssinatura[i, j])
         
         enquanto precosAssinatura[i, j] < 0 faca
            escreva("Erro: Preco invalido. Digite um valor maior ou igual a zero: ")
            leia(precosAssinatura[i, j])
         fimenquanto
      fimpara
   fimpara
   
   para i de 0 ate qtdClientes - 1 faca
      se minutosConsumidos[i] <= MAX_MINUTOS_CONSUMIDOS entao
         valoresConta[i] <- precosAssinatura[tiposAssinatura[i], COLUNA_PRECO_BASICO]
      senao
         valoresConta[i] <- precosAssinatura[tiposAssinatura[i], COLUNA_PRECO_BASICO] + ((minutosConsumidos[i] - MAX_MINUTOS_CONSUMIDOS) * precosAssinatura[tiposAssinatura[i], COLUNA_PRECO_MINUTOS_EXCEDENTE])
      fimse
   fimpara
   
   escreval
   escreval("RELATÓRIO DE CLIENTES:")
   escreval
   para i de 0 ate qtdClientes - 1 faca
      escreval(nomes[i], ", ", telefones[i], ", Tipo ", tiposAssinatura[i], ", Minutos: ", minutosConsumidos[i], ", Conta = R$ ", valoresConta[i]:4:2)
   fimpara
   
Fimalgoritmo