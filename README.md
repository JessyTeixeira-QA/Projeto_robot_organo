# Projeto Robot Framework: Automação de Testes para o Organo

## Descrição do Projeto

Este repositório contém um projeto de automação de testes de interface (UI) desenvolvido utilizando o **Robot Framework** e a biblioteca **SeleniumLibrary**. O objetivo principal é automatizar a validação do formulário de cadastro de colaboradores da aplicação web **Organo**, garantindo a correta inserção de dados e a criação de cards nos times correspondentes.

O projeto demonstra a aplicação de boas práticas de automação, como a separação de responsabilidades (Keywords, Resources e Test Cases) e o uso de dados dinâmicos gerados pela **FakerLibrary** para simular cenários realistas.

## Tecnologias Utilizadas

*   **Robot Framework**: Framework de automação de testes.
*   **SeleniumLibrary**: Biblioteca para interação com o navegador web.
*   **FakerLibrary**: Biblioteca para geração de dados de teste dinâmicos (nomes, cargos, URLs de imagem).

## Estrutura do Repositório

O projeto está organizado da seguinte forma:

```
Projeto_robot_organo/
├── testes/
│   ├── preenchimento_correto.robot       # Casos de teste para cenários de sucesso
│   └── preenchimento_incorreto.robot     # Casos de teste para cenários de falha (campos obrigatórios)
├── resources/
│   ├── main.robot                        # Arquivo principal de recursos e importações
│   ├── pages/
│   │   └── cadastro_organo.robot         # Keywords específicas para a página de cadastro
│   └── shared/
│       └── setup_teardown.robot          # Keywords de configuração e finalização de testes (abrir/fechar navegador)
├── log.html                              # Log de execução do último teste
├── output.xml                            # Arquivo de saída XML do Robot Framework
└── report.html                           # Relatório de execução do último teste
```

## Casos de Teste Automatizados

Os testes cobrem os seguintes cenários principais:

| Cenário de Teste | Descrição | Status de Automação |
| :--- | :--- | :--- |
| **Preenchimento Correto** | Verifica se, ao preencher todos os campos do formulário corretamente, um novo card de colaborador é criado e exibido no time selecionado. | Automatizado |
| **Múltiplos Cards** | Verifica a capacidade de criar múltiplos cards de colaboradores com dados diferentes. | Automatizado |
| **Cards por Time** | Verifica a criação de um card para cada time disponível na aplicação. | Automatizado |
| **Campos Obrigatórios** | Verifica se o sistema exibe mensagens de erro apropriadas ao tentar submeter o formulário com campos obrigatórios vazios. | Automatizado |

## Como Executar os Testes

### Pré-requisitos

1.  Ter o **Python** instalado.
2.  Ter o **pip** (gerenciador de pacotes do Python) instalado.
3.  Ter o **navegador Chrome** instalado.

### Instalação das Dependências

Navegue até a raiz do projeto e instale as bibliotecas necessárias:

```bash
pip install robotframework
pip install robotframework-seleniumlibrary
pip install robotframework-faker
```

### Configuração do Ambiente

O arquivo `resources/shared/setup_teardown.robot` está configurado para acessar a aplicação no endereço `http://localhost:3001/`. Certifique-se de que a aplicação **Organo** esteja rodando localmente neste endereço antes de executar os testes.

### Execução

Para rodar todos os testes do projeto, execute o seguinte comando na raiz do repositório:

```bash
robot testes
```

Para rodar um arquivo de teste específico:

```bash
robot testes/preenchimento_correto.robot
```

### Visualização dos Resultados

Após a execução, os relatórios e logs serão gerados na raiz do projeto:

*   `report.html`: Relatório de alto nível com o resumo da execução.
*   `log.html`: Log detalhado da execução, útil para debug.

## Contribuição

Sinta-se à vontade para contribuir com melhorias, novos casos de teste ou correções.

1.  Faça um fork do projeto.
2.  Crie uma branch para sua feature (`git checkout -b feature/nova-feature`).
3.  Faça commit das suas alterações (`git commit -m 'Adiciona nova feature'`).
4.  Faça push para a branch (`git push origin feature/nova-feature`).
5.  Abra um Pull Request.

## Licença

Este projeto está licenciado sob a Licença MIT. Veja o arquivo `LICENSE` para mais detalhes.
