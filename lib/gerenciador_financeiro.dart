import 'dart:io';
import 'dart:async';
import 'movimentacao.dart';

class GerenciadorFinanceiro {
  final List<Movimentacao> _movimentacoes = [];
  int _proximoId = 1;

  Future<void> cadastrarMovimentacao() async {
    print('\n=== Cadastrar Receita ou Despesa ===');

    stdout.write('Descrição: ');
    String? descricao = stdin.readLineSync()?.trim();
    if (descricao == null || descricao.isEmpty) {
      print('Erro: Descrição não pode ser vazia.');
      return;
    }

    stdout.write('Valor (use ponto para decimais, ex: 20.50): ');
    String? valorStr = stdin.readLineSync()?.trim();
    double? valor = double.tryParse(valorStr ?? '');
    if (valor == null || valor <= 0) {
      print('Erro: Valor inválido. Digite um número positivo.');
      return;
    }

    stdout.write('Tipo (1 = Receita, 2 = Despesa): ');
    String? tipoOpcao = stdin.readLineSync()?.trim();
    String tipo;
    if (tipoOpcao == '1') {
      tipo = 'receita';
    } else if (tipoOpcao == '2') {
      tipo = 'despesa';
    } else {
      print('Erro: Tipo inválido. Use 1 ou 2.');
      return;
    }

    stdout.write('Categoria: ');
    String? categoria = stdin.readLineSync()?.trim();
    if (categoria == null || categoria.isEmpty) {
      print('Erro: Categoria não pode ser vazia.');
      return;
    }

    final movimentacao = Movimentacao(
      id: _proximoId++,
      descricao: descricao,
      valor: valor,
      tipo: tipo,
      categoria: categoria,
    );

    _movimentacoes.add(movimentacao);
    print('Movimentação cadastrada com sucesso! ID: ${movimentacao.id}');
  }

  void consultarMovimentacoes() {
    print('\n=== Todas as Movimentações ===');
    if (_movimentacoes.isEmpty) {
      print('Nenhuma movimentação cadastrada.');
      return;
    }
    for (var m in _movimentacoes) {
      print(m);
    }
  }

  void filtrarMovimentacoes() {
    print('\n=== Filtrar Movimentações ===');
    print('1. Filtrar por tipo');
    print('2. Filtrar por categoria');
    stdout.write('Escolha: ');
    String? opcao = stdin.readLineSync()?.trim();

    if (opcao == '1') {
      stdout.write('Tipo (receita ou despesa): ');
      String? tipo = stdin.readLineSync()?.trim().toLowerCase();
      if (tipo != 'receita' && tipo != 'despesa') {
        print('Tipo inválido.');
        return;
      }
      final filtradas = _movimentacoes.where((m) => m.tipo == tipo).toList();
      _exibirLista(filtradas, 'Filtradas por tipo: $tipo');
    } else if (opcao == '2') {
      stdout.write('Categoria: ');
      String? categoria = stdin.readLineSync()?.trim();
      if (categoria == null || categoria.isEmpty) {
        print('Categoria inválida.');
        return;
      }
      final filtradas = _movimentacoes
          .where((m) => m.categoria.toLowerCase() == categoria.toLowerCase())
          .toList();
      _exibirLista(filtradas, 'Filtradas por categoria: $categoria');
    } else {
      print('Opção inválida.');
    }
  }

  void _exibirLista(List<Movimentacao> lista, String titulo) {
    print('\n=== $titulo ===');
    if (lista.isEmpty) {
      print('Nenhuma movimentação encontrada.');
      return;
    }
    for (var m in lista) {
      print(m);
    }
  }

  void removerMovimentacao() {
    print('\n=== Remover Movimentação ===');
    stdout.write('Digite o ID da movimentação a remover: ');
    String? idStr = stdin.readLineSync()?.trim();
    int? id = int.tryParse(idStr ?? '');
    if (id == null) {
      print('ID inválido.');
      return;
    }

    final index = _movimentacoes.indexWhere((m) => m.id == id);
    if (index == -1) {
      print('Movimentação com ID $id não encontrada.');
      return;
    }

    final removida = _movimentacoes.removeAt(index);
    print('Movimentação removida: ${removida.descricao} (ID: ${removida.id})');
  }

  void mostrarResumo() {
    print('\n=== Resumo Financeiro ===');
    if (_movimentacoes.isEmpty) {
      print('Nenhuma movimentação cadastrada.');
      return;
    }

    double totalReceitas = 0;
    double totalDespesas = 0;
    Map<String, double> gastosPorCategoria = {};

    for (var m in _movimentacoes) {
      if (m.tipo == 'receita') {
        totalReceitas += m.valor;
      } else {
        totalDespesas += m.valor;
        gastosPorCategoria[m.categoria] =
            (gastosPorCategoria[m.categoria] ?? 0) + m.valor;
      }
    }

    double saldo = totalReceitas - totalDespesas;

    print('Total de Receitas: R\$ ${totalReceitas.toStringAsFixed(2)}');
    print('Total de Despesas: R\$ ${totalDespesas.toStringAsFixed(2)}');
    print('Saldo Disponível: R\$ ${saldo.toStringAsFixed(2)}');

    print('\nGastos por Categoria:');
    if (gastosPorCategoria.isEmpty) {
      print('Nenhuma despesa cadastrada.');
    } else {
      gastosPorCategoria.forEach((categoria, valor) {
        print('  - $categoria: R\$ ${valor.toStringAsFixed(2)}');
      });
    }
  }

  Future<void> executarMenu() async {
    while (true) {
      print('\n========== GERENCIADOR FINANCEIRO ==========');
      print('1. Cadastrar receita ou despesa');
      print('2. Consultar todas as movimentações');
      print('3. Filtrar movimentações');
      print('4. Remover movimentação por ID');
      print('5. Mostrar resumo financeiro');
      print('0. Sair');
      stdout.write('Escolha uma opção: ');

      String? opcao = stdin.readLineSync()?.trim();

      switch (opcao) {
        case '1':
          await cadastrarMovimentacao();
          break;
        case '2':
          consultarMovimentacoes();
          break;
        case '3':
          filtrarMovimentacoes();
          break;
        case '4':
          removerMovimentacao();
          break;
        case '5':
          mostrarResumo();
          break;
        case '0':
          print('Saindo do sistema. Até logo!');
          return;
        default:
          print('Opção inválida. Tente novamente.');
      }

      await Future.delayed(const Duration(milliseconds: 300));
    }
  }
}
