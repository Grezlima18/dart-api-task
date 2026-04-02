class Tarefa {
  final int? id;
  final String titulo;
  final String descricao;
  final bool concluida;

  const Tarefa({
    this.id,
    required this.titulo,
    required this.descricao,
    required this.concluida,
  });

  factory Tarefa.fromMap(Map<String, Object?> map) {
    final idVal = map['id'];
    final conclVal = map['concluida'];
    bool done;
    if (conclVal is bool) {
      done = conclVal;
    } else if (conclVal is int) {
      done = conclVal != 0;
    } else {
      done = false;
    }
    return Tarefa(
      id: idVal is int ? idVal : int.tryParse('$idVal'),
      titulo: '${map['titulo'] ?? ''}',
      descricao: '${map['descricao'] ?? ''}',
      concluida: done,
    );
  }

  Map<String, Object?> toJson() => {
        if (id != null) 'id': id,
        'titulo': titulo,
        'descricao': descricao,
        'concluida': concluida,
      };

  Tarefa copyWith({
    int? id,
    String? titulo,
    String? descricao,
    bool? concluida,
  }) {
    return Tarefa(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      descricao: descricao ?? this.descricao,
      concluida: concluida ?? this.concluida,
    );
  }
}
