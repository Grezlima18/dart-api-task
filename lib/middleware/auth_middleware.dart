import 'dart:io';

const String _tokenValido = '123';

bool estaAutorizado(HttpRequest request) {
  final auth = request.headers.value(HttpHeaders.authorizationHeader);
  if (auth == null) return false;
  final valor = auth.trim();
  if (valor == _tokenValido) return true;
  if (valor == 'Bearer $_tokenValido') return true;
  return false;
}
