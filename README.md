# Controle Financeiro Pessoal

## Integrantes
- Jhon Wesley Dos Santos Araújo
- Elyas da Silva Dutra

## Trilha
Desenvolvimento Mobile

## Título do Projeto
**Controle Financeiro Pessoal**

## Descrição do Projeto
Aplicação de linha de comando desenvolvida em Dart para gerenciamento de finanças pessoais. O sistema permite cadastrar receitas e despesas (com descrição, valor, tipo e categoria), consultar todas as movimentações, filtrar por tipo ou categoria, remover movimentações pelo ID e visualizar um resumo financeiro completo (totais de receitas e despesas, saldo disponível e gastos agrupados por categoria).

O projeto utiliza conceitos fundamentais da linguagem Dart, incluindo classes, listas (`List`), mapas (`Map`), funções, estruturas condicionais e de repetição, além de programação assíncrona com `Future`, `async` e `await`. Também implementa validações de entrada e tratamento de erros para maior robustez.

### Estrutura do Projeto
```
controle_financeiro_pessoal/
├── bin/
│   └── main.dart                 # Ponto de entrada da aplicação
├── lib/
│   ├── movimentacao.dart         # Classe Movimentacao
│   └── gerenciador_financeiro.dart # Lógica principal do gerenciador
├── pubspec.yaml
└── README.md
```

### Funcionalidades
1. Cadastrar receitas e despesas
2. Consultar todas as movimentações
3. Filtrar movimentações por tipo ou categoria
4. Remover movimentação por ID
5. Exibir resumo financeiro

### Como executar
1. Certifique-se de ter o Dart SDK instalado.
2. Na pasta raiz do projeto, execute:
   ```bash
   dart run bin/main.dart
   ```
3. Siga as instruções do menu no terminal.

---
Desenvolvido como trabalho da trilha de Desenvolvimento Mobile.
