# Projeto Robot Framework: Automação de Testes para o Organo

## Descrição do Projeto

Este repositório contém um projeto de automação de testes de interface (UI) desenvolvido utilizando o **Robot Framework** e a biblioteca **SeleniumLibrary**. O objetivo principal é automatizar a validação do formulário de cadastro de colaboradores da aplicação web **Organo**, garantindo a correta inserção de dados e a criação de cards nos times correspondentes.

O projeto demonstra a aplicação de boas práticas de automação, como a separação de responsabilidades (Keywords, Resources e Test Cases) e o uso de dados dinâmicos gerados pela **FakerLibrary** para simular cenários realistas.

## Tecnologias Utilizadas

*   **Robot Framework**: Framework de automação de testes.
*   **SeleniumLibrary**: Biblioteca para interação com o navegador web.
*   **FakerLibrary**: Biblioteca para geração de dados de teste dinâmicos.
*   **React**: Biblioteca JavaScript para construção da interface do Organo.
*   **Node.js**: Ambiente de execução para rodar a aplicação Organo.

## Estrutura do Repositório

O repositório está dividido em duas partes principais:

```
.
├── Organo/                           # Código fonte da aplicação web (React)
└── Projeto_robot_organo/             # Projeto de automação de testes (Robot Framework)
    ├── testes/                       # Casos de teste (.robot)
    ├── resources/                    # Keywords e Page Objects
    └── ...
```

## Como Rodar a Aplicação Organo

Antes de executar os testes, você precisa subir o site localmente.

### Pré-requisitos (Aplicação)
*   **Node.js** instalado (versão 14 ou superior recomendada).
*   **npm** ou **yarn** instalado.

### Passo a Passo
1.  Abra o terminal e navegue até a pasta da aplicação:
    ```bash
    cd Organo
    ```
2.  Instale as dependências do projeto:
    ```bash
    npm install
    ```
3.  Inicie a aplicação:
    ```bash
    npm start
    ```
4.  O site será aberto automaticamente no seu navegador no endereço `http://localhost:3000` (ou `http://localhost:3001` caso a porta 3000 esteja ocupada).

> **Nota:** Verifique em qual porta o Organo subiu e certifique-se de que o arquivo `resources/shared/setup_teardown.robot` no projeto de testes aponta para a URL correta.

## Como Executar os Testes

### Pré-requisitos (Testes)
1.  Ter o **Python** instalado.
2.  Ter o **navegador Chrome** instalado.

### Instalação das Dependências
Navegue até a pasta do projeto de testes e instale as bibliotecas:
```bash
cd Projeto_robot_organo
pip install robotframework robotframework-seleniumlibrary robotframework-faker
```

### Execução
Para rodar todos os testes:
```bash
robot testes
```

## Casos de Teste Automatizados

| Cenário de Teste | Descrição |
| :--- | :--- |
| **Preenchimento Correto** | Valida a criação de um card com dados válidos. |
| **Múltiplos Cards** | Valida a criação de vários cards sequencialmente. |
| **Cards por Time** | Valida a criação de um card em cada time disponível. |
| **Campos Obrigatórios** | Valida as mensagens de erro para campos vazios. |

## Licença
Este projeto está licenciado sob a Licença MIT. Veja o arquivo `LICENSE` para mais detalhes.
