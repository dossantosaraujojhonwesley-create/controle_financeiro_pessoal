import '../lib/gerenciador_financeiro.dart';

Future<void> main() async {
  print('Bem-vindo ao Controle Financeiro Pessoal!');
  final gerenciador = GerenciadorFinanceiro();
  await gerenciador.executarMenu();
}
