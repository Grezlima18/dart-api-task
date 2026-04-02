import 'package:dart_api_task/dart_api_task.dart';
import 'package:test/test.dart';

void main() {
  group('Tarefa', () {
    test('fromMap / toJson preservam campos', () {
      final t = Tarefa.fromMap({
        'id': 1,
        'titulo': 'Estudar Dart',
        'descricao': 'Fazer API',
        'concluida': false,
      });
      expect(t.id, 1);
      expect(t.titulo, 'Estudar Dart');
      expect(t.descricao, 'Fazer API');
      expect(t.concluida, false);

      final json = t.toJson();
      expect(json['id'], 1);
      expect(json['titulo'], 'Estudar Dart');
      expect(json['descricao'], 'Fazer API');
      expect(json['concluida'], false);
    });

    test('concluida a partir de inteiro SQLite (0/1)', () {
      final t = Tarefa.fromMap({'titulo': 'x', 'descricao': 'y', 'concluida': 1});
      expect(t.concluida, true);
    });
  });
}
