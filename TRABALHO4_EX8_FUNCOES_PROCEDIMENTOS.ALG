Algoritmo "Trabalho4_Ex8_Funcoes_Procedimentos"
Var
   // Variável GLOBAL para armazenar o nome do aluno
   nome_aluno: caracter

   // Variáveis LOCAIS do bloco principal
   nota_p1, nota_p2, media_final: real

   // FUNÇÃO: recebe duas notas (variáveis locais), calcula e RETORNA a média real
funcao Media(n1, n2: real): real

var
   // Variável LOCAL da função
   m: real

inicio
   m <- (n1 + n2) / 2
   retorne m
fimfuncao

// PROCEDIMENTO: recebe a média (variável local) e EXIBE a situação (sem retorno)
procedimento ExibirSituacao(media_aluno: real)

var
   // Variável LOCAL do procedimento
   mensagem: caracter

inicio
   se (media_aluno >= 6.0) entao
      mensagem <- "APROVADO"
   senao
      mensagem <- "REPROVADO"
   fimse

   escreval("=== RESULTADO DA AVALIAÇÃO ===")
   escreval("Aluno: ", nome_aluno) // Acessa a variável global nome_aluno
   escreval("Média obtida: ", media_aluno:1:2)
   escreval("Situação final: ", mensagem)
fimprocedimento

Inicio

   escreval("=== SISTEMA DE AVALIAÇÃO DE DESEMPENHO ===")
   escreva("Digite o nome do aluno: ")
   leia(nome_aluno) // Armazena na variável global

   escreva("Digite a primeira nota (P1): ")
   leia(nota_p1)

   escreva("Digite a segunda nota (P2): ")
   leia(nota_p2)

   // Chamada da FUNÇÃO Media (retorna o valor calculado)
   media_final <- Media(nota_p1, nota_p2)

   escreval("")
   // Chamada do PROCEDIMENTO ExibirSituacao (executa a exibição formatada)
   ExibirSituacao(media_final)
fimalgoritmo