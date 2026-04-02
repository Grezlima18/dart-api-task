import 'dart:convert';
import 'dart:io';

import '../database/tarefa_repository.dart';
import '../middleware/auth_middleware.dart';
import '../models/tarefa.dart';

class TarefaRoutes {
  TarefaRoutes(this._repo);

  final TarefaRepository _repo;

  Future<void> handle(HttpRequest request) async {
    if (!estaAutorizado(request)) {
      await _responderJson(request, status: HttpStatus.unauthorized, corpo: {'erro': 'Não autorizado'});
      return;
    }

    final method = request.method;
    final segs = request.uri.pathSegments;

    if (segs.isEmpty || segs[0] != 'tarefas') {
      await _responderJson(request, status: HttpStatus.notFound, corpo: {'erro': 'Rota não encontrada'});
      return;
    }

    if (segs.length == 1 && method == 'POST') {
      await _criar(request);
      return;
    }

    if (segs.length == 1 && method == 'GET') {
      await _listar(request);
      return;
    }

    if (segs.length == 2) {
      final id = int.tryParse(segs[1]);
      if (id == null) {
        await _responderJson(request, status: HttpStatus.badRequest, corpo: {'erro': 'ID inválido'});
        return;
      }
      switch (method) {
        case 'GET':
          await _obterPorId(request, id);
          return;
        case 'PUT':
          await _atualizar(request, id);
          return;
        case 'DELETE':
          await _remover(request, id);
          return;
        default:
          await _responderJson(request, status: HttpStatus.methodNotAllowed, corpo: {'erro': 'Método não permitido'});
          return;
      }
    }

    await _responderJson(request, status: HttpStatus.notFound, corpo: {'erro': 'Rota não encontrada'});
  }

  Future<void> _criar(HttpRequest request) async {
    try {
      final map = await _lerJsonCorpo(request);
      if (map == null) {
        await _responderJson(request, status: HttpStatus.badRequest, corpo: {'erro': 'JSON inválido ou vazio'});
        return;
      }
      final titulo = map['titulo'];
      final descricao = map['descricao'];
      if (titulo is! String || descricao is! String) {
        await _responderJson(
          request,
          status: HttpStatus.badRequest,
          corpo: {'erro': 'Campos titulo e descricao (string) são obrigatórios'},
        );
        return;
      }
      final concluida = map['concluida'];
      final bool done = concluida is bool ? concluida : false;

      final criada = _repo.insert(
        Tarefa(titulo: titulo, descricao: descricao, concluida: done),
      );
      await _responderJson(request, status: HttpStatus.created, corpo: criada.toJson());
    } on FormatException catch (e) {
      await _responderJson(request, status: HttpStatus.badRequest, corpo: {'erro': 'JSON inválido: ${e.message}'});
    }
  }

  Future<void> _listar(HttpRequest request) async {
    final lista = _repo.findAll().map((t) => t.toJson()).toList();
    await _responderJson(request, status: HttpStatus.ok, corpo: lista);
  }

  Future<void> _obterPorId(HttpRequest request, int id) async {
    final t = _repo.findById(id);
    if (t == null) {
      await _responderJson(request, status: HttpStatus.notFound, corpo: {'erro': 'Tarefa não encontrada'});
      return;
    }
    await _responderJson(request, status: HttpStatus.ok, corpo: t.toJson());
  }

  Future<void> _atualizar(HttpRequest request, int id) async {
    try {
      final existente = _repo.findById(id);
      if (existente == null) {
        await _responderJson(request, status: HttpStatus.notFound, corpo: {'erro': 'Tarefa não encontrada'});
        return;
      }

      final map = await _lerJsonCorpo(request);
      if (map == null) {
        await _responderJson(request, status: HttpStatus.badRequest, corpo: {'erro': 'JSON inválido ou vazio'});
        return;
      }
      final titulo = map['titulo'];
      final descricao = map['descricao'];
      if (titulo is! String || descricao is! String) {
        await _responderJson(
          request,
          status: HttpStatus.badRequest,
          corpo: {'erro': 'Campos titulo e descricao (string) são obrigatórios'},
        );
        return;
      }
      final concluida = map['concluida'];
      final bool done = concluida is bool ? concluida : existente.concluida;

      final atualizada = Tarefa(id: id, titulo: titulo, descricao: descricao, concluida: done);
      _repo.update(id, atualizada);
      await _responderJson(request, status: HttpStatus.ok, corpo: atualizada.toJson());
    } on FormatException catch (e) {
      await _responderJson(request, status: HttpStatus.badRequest, corpo: {'erro': 'JSON inválido: ${e.message}'});
    }
  }

  Future<void> _remover(HttpRequest request, int id) async {
    final removido = _repo.delete(id);
    if (!removido) {
      await _responderJson(request, status: HttpStatus.notFound, corpo: {'erro': 'Tarefa não encontrada'});
      return;
    }
    await _responderJson(request, status: HttpStatus.ok, corpo: {'mensagem': 'Tarefa removida'});
  }

  static Future<Map<String, dynamic>?> _lerJsonCorpo(HttpRequest request) async {
    final raw = await utf8.decoder.bind(request).join();
    if (raw.trim().isEmpty) return null;
    final decoded = jsonDecode(raw);
    if (decoded is Map<String, dynamic>) return decoded;
    if (decoded is Map) {
      return decoded.map((k, v) => MapEntry(k.toString(), v));
    }
    throw const FormatException('Esperado objeto JSON');
  }

  static Future<void> _responderJson(
    HttpRequest request, {
    required int status,
    required Object? corpo,
  }) async {
    request.response.statusCode = status;
    request.response.headers.contentType = ContentType.json;
    request.response.write(jsonEncode(corpo));
    await request.response.close();
  }
}
