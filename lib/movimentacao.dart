class Movimentacao {
  final int id;
  final String descricao;
  final double valor;
  final String tipo; // "receita" ou "despesa"
  final String categoria;

  Movimentacao({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.categoria,
  });

  @override
  String toString() {
    return 'ID: $id | ${tipo.toUpperCase()} | $descricao | R\$ ${valor.toStringAsFixed(2)} | Categoria: $categoria';
  }
}