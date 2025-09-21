programa {
  inclua biblioteca Util --> u
  funcao inicio() {
    inteiro numLivros, i, codigo, quantidadeComprados
    cadeia choice
    real totalCompra, maisCaro, maisBarato

     // Guilherme Zermiani - Senai SC

     // Cadastro de livros
    faca {
      escreva("Informe quantos livros deseja cadastrar (máx 10): ")
      leia(numLivros)
      se (numLivros > 10 ou numLivros <= 0) {
        escreva("ERRO! Informe entre 1 e 10 livros.\n")
      }
    } enquanto (numLivros > 10 ou numLivros <= 0)

    cadeia cadastroLivro[numLivros]
    real valorLivro[numLivros]

    para (i = 0; i < numLivros; i++) {
      escreva("\nInforme o nome do ", i+1, "° livro: ")
      leia(cadastroLivro[i])
      escreva("Informe o valor do ", i+1, "° livro: ")
      leia(valorLivro[i])
    }

    // catalogo de livros que ja foram cadastrados
    limpa()
    escreva("======= TABELA DE LIVROS CADASTRADOS =======\n")
    escreva("ID | NOME | PREÇO\n")
    para (i = 0; i < numLivros; i++) {
      escreva(" ", i, " | ", cadastroLivro[i], " | Valor: R$ ", valorLivro[i], "\n")
    }

    // caixa registradora
    escreva("\nVocê deseja comprar algum livro? (S/N): ")
    leia(choice)

    se (choice == "n" ou choice == "N") {
      escreva("\nNenhuma compra foi realizada. Encerrando o programa...\n")
      retorne
    }

    totalCompra = 0
    quantidadeComprados = 0
    maisCaro = -1
    maisBarato = 999

    enquanto (choice == "s" ou choice == "S") {
      escreva("\nInforme o ID do livro que deseja comprar: ")
      leia(codigo)

    
      se (codigo < 0 ou codigo >= numLivros) {
        escreva("Código inválido, tente novamente.\n")
      }
      senao {
        escreva("Livro selecionado: ", cadastroLivro[codigo], " | R$ ", valorLivro[codigo], "\n")
        totalCompra = totalCompra + valorLivro[codigo]
        quantidadeComprados = quantidadeComprados + 1

        
        se (valorLivro[codigo] > maisCaro) {
          maisCaro = valorLivro[codigo]
        }
        se (valorLivro[codigo] < maisBarato) {
          maisBarato = valorLivro[codigo]
        }
      }

      escreva("\nDeseja adicionar outro livro? (S/N): ")
      leia(choice)
    }

    // resumo da compra
    limpa()
    escreva("\n======= RESUMO DA COMPRA =======\n")
    u.aguarde(1000)
    escreva("Quantidade de livros comprados: ", quantidadeComprados, "\n")
    u.aguarde(1000)
    escreva("Valor total da compra: R$ ", totalCompra, "\n")
    u.aguarde(1000)
    escreva("Livro mais caro: R$ ", maisCaro, "\n")
    u.aguarde(1000)
    escreva("Livro mais barato: R$ ", maisBarato, "\n")
    u.aguarde(1000)
    escreva("================================\n")
  }
}
