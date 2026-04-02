import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

import '../models/tarefa.dart';

class TarefaRepository {
  TarefaRepository._(this._db);

  final Database _db;

  factory TarefaRepository.open({String dbFileName = 'tarefas.db'}) {
    final path = p.absolute(dbFileName);
    final db = sqlite3.open(path);
    final repo = TarefaRepository._(db);
    repo._ensureSchema();
    return repo;
  }

  void _ensureSchema() {
    _db.execute('''
      CREATE TABLE IF NOT EXISTS tarefas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        titulo TEXT NOT NULL,
        descricao TEXT NOT NULL,
        concluida INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  void close() => _db.dispose();

  Tarefa insert(Tarefa t) {
    _db.execute(
      '''
      INSERT INTO tarefas (titulo, descricao, concluida)
      VALUES (?, ?, ?)
      ''',
      [t.titulo, t.descricao, t.concluida ? 1 : 0],
    );
    final newId = _db.lastInsertRowId;
    return t.copyWith(id: newId);
  }

  List<Tarefa> findAll() {
    final rows = _db.select('SELECT id, titulo, descricao, concluida FROM tarefas ORDER BY id');
    return rows.map(_rowToTarefa).toList();
  }

  Tarefa? findById(int id) {
    final rows = _db.select(
      'SELECT id, titulo, descricao, concluida FROM tarefas WHERE id = ?',
      [id],
    );
    if (rows.isEmpty) return null;
    return _rowToTarefa(rows.first);
  }

  bool update(int id, Tarefa t) {
    _db.execute(
      '''
      UPDATE tarefas
      SET titulo = ?, descricao = ?, concluida = ?
      WHERE id = ?
      ''',
      [t.titulo, t.descricao, t.concluida ? 1 : 0, id],
    );
    return _db.updatedRows > 0;
  }

  bool delete(int id) {
    _db.execute('DELETE FROM tarefas WHERE id = ?', [id]);
    return _db.updatedRows > 0;
  }

  Tarefa _rowToTarefa(Row row) {
    return Tarefa.fromMap({
      'id': row['id'],
      'titulo': row['titulo'],
      'descricao': row['descricao'],
      'concluida': row['concluida'],
    });
  }
}
