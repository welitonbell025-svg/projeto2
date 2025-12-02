programa
{
    inclua biblioteca Util
    inclua biblioteca Texto

    // ------------------------------------------------------
    // SISTEMA DE LOCADORA DE FILMES
    // ------------------------------------------------------

    // Limites
    const inteiro MAX_FILMES = 50
    const inteiro MAX_CLIENTES = 50

    // Dados dos filmes
    cadeia titulos[MAX_FILMES]
    inteiro anos[MAX_FILMES]
    logico disponivel[MAX_FILMES]
    logico idisponivel[MAX_FILMES]
    inteiro qtd_filmes = 0

    // Dados dos clientes
    cadeia clientes[MAX_CLIENTES]
    inteiro qtd_clientes = 0

    // Histórico de aluguéis
    inteiro alugado_por[MAX_FILMES] // guarda ID do cliente que alugou

    // ------------------------------------------------------
    // Funções auxiliares
    // ------------------------------------------------------

    funcao pausa()
    {
        escreva("\nPressione ENTER para continuar...")

        limpa()
    }

    // ------------------------------------------------------
    // Registrar Filme
    // ------------------------------------------------------
    funcao registrar_filme()
    {
        se (qtd_filmes >= MAX_FILMES) {
            escreva("Limite de filmes atingido!\n")
            pausa()
            retorne
        }

        escreva("Digite o título do filme: ")
        leia(titulos[qtd_filmes])

        escreva("Digite o ano de lançamento: ")
        leia(anos[qtd_filmes])

        disponivel[qtd_filmes] = verdadeiro
        alugado_por[qtd_filmes] = -1

        qtd_filmes++

        escreva("\nFilme registado com sucesso!\n")
        pausa()
    }

    // ------------------------------------------------------
    // Listar Filmes
    // ------------------------------------------------------
    funcao listar_filmes()
    {
        se(qtd_filmes == 0){
            escreva("Nenhum filme registado!\n")
        } senao {
            escreva("-------------------------------------------\n")
            escreva("          LISTA DE FILMES\n")
            escreva("-------------------------------------------\n")

            para(inteiro i = 0; i < qtd_filmes; i++){
                escreva("ID: ", i, " - ", titulos[i], " (", anos[i], ") - ")

                se(disponivel[i])
                    escreva("Disponível\n")
                senao
                    escreva("Alugado por cliente ID ", alugado_por[i], "\n")
            }
        }

        pausa()
    }

    // ------------------------------------------------------
    // Registrar Cliente
    // ------------------------------------------------------
    funcao registrar_cliente()
    {
        se(qtd_clientes >= MAX_CLIENTES){
            escreva("Limite de clientes atingido!\n")
            pausa()
            retorne
        }

        escreva("Digite o nome do cliente: ")
        leia(clientes[qtd_clientes])

        escreva("\nCliente registado com ID ", qtd_clientes, "!\n")

        qtd_clientes++

        pausa()
    }

    // ------------------------------------------------------
    // Listar Clientes
    // ------------------------------------------------------
    funcao listar_clientes()
    {
        se(qtd_clientes == 0){
            escreva("Nenhum cliente registado!\n")
        } senao {
            escreva("----------- CLIENTES -------------\n")
            para(inteiro i = 0; i < qtd_clientes; i++){
                escreva("ID: ", i, " - Nome: ", clientes[i], "\n")
            }
        }

        pausa()
    }

    // ------------------------------------------------------
    // Alugar Filme
    // ------------------------------------------------------
    funcao alugar_filme()
    {
        se(qtd_filmes == 0){
            escreva("Nenhum filme registado!\n")
            pausa()
            retorne
        }

        se(qtd_clientes == 0){
            escreva("Nenhum cliente registado!\n")
            pausa()
            retorne
        }

        inteiro idFilme
        inteiro idCliente

        escreva("Digite o ID do filme para alugar: ")
        leia(idFilme)

        se(idFilme < 0 ou idFilme >= qtd_filmes){
            escreva("ID de filme inválido!\n")
            pausa()
            retorne
        }

        se(idisponivel[idFilme]){
            escreva("Este filme já está alugado!\n")
            pausa()
            retorne
        }

        escreva("Digite o ID do cliente: ")
        leia(idCliente)

        se(idCliente < 0 ou idCliente >= qtd_clientes){
            escreva("ID de cliente inválido!\n")
            pausa()
            retorne
        }

        disponivel[idFilme] = falso
        alugado_por[idFilme] = idCliente

        escreva("\nFilme alugado com sucesso!\n")
        pausa()
    }

    // ------------------------------------------------------
    // Devolver Filme
    // ------------------------------------------------------
    funcao devolver_filme()
    {
        inteiro id

        escreva("Digite o ID do filme a devolver: ")
        leia(id)

        se(id < 0 ou id >= qtd_filmes){
            escreva("ID inválido!\n")
            pausa()
            retorne
        }

        se(disponivel[id]){
            escreva("Este filme já está disponível!\n")
            pausa()
            retorne
        }

        disponivel[id] = verdadeiro
        alugado_por[id] = -1

        escreva("\nFilme devolvido com sucesso!\n")
        pausa()
    }

    // ------------------------------------------------------
    // MENU PRINCIPAL
    // ------------------------------------------------------
    funcao inicio()
    {
        inteiro opcao = 0

        enquanto(opcao != 7){
            escreva("\n========= LOCADORA DE FILMES =========\n")
            escreva("1. Registrar Filme\n")
            escreva("2. Listar Filmes\n")
            escreva("3. Registrar Cliente\n")
            escreva("4. Listar Clientes\n")
            escreva("5. Alugar Filme\n")
            escreva("6. Devolver Filme\n")
            escreva("7. Sair\n")
            escreva("Escolha uma opção: ")

            leia(opcao)
            limpa()

            escolha(opcao){
                caso 1:
                    registrar_filme()
                caso 2:
                    listar_filmes()
                caso 3:
                    registrar_cliente()
                caso 4:
                    listar_clientes()
                caso 5:
                    alugar_filme()
                caso 6:
                    devolver_filme()
                caso 7:
                    escreva("Encerrando...\n")
                caso 8:
                    escreva("Opção inválida!\n")
                    pausa()
            }
        }
    }
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 455; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */