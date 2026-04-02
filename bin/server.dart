import 'dart:io';

import 'package:dart_api_task/database/tarefa_repository.dart';
import 'package:dart_api_task/routes/tarefa_routes.dart';

Future<void> main(List<String> args) async {
  final port = int.tryParse(Platform.environment['PORT'] ?? '') ?? 8080;
  final dbPath = Platform.environment['DB_PATH'] ?? 'tarefas.db';

  final repo = TarefaRepository.open(dbFileName: dbPath);
  final rotas = TarefaRoutes(repo);

  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
  stdout.writeln('API de tarefas em http://${server.address.host}:${server.port}');
  stdout.writeln('Use o header: Authorization: 123  ou  Authorization: Bearer 123');

  try {
    await for (final request in server) {
      try {
        await rotas.handle(request);
      } catch (e, st) {
        stderr.writeln('Erro ao processar requisição: $e\n$st');
        request.response.statusCode = HttpStatus.internalServerError;
        request.response.headers.contentType = ContentType.json;
        request.response.write('{"erro":"Erro interno do servidor"}');
        await request.response.close();
      }
    }
  } finally {
    repo.close();
  }
}
