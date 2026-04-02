# dart_api_task

## Português (PT)

API REST de tarefas (Dart + SQLite). Autenticação: header `Authorization: 123` ou `Authorization: Bearer 123`.

**Rodar:** `dart pub get` → `dart run bin/server.dart` → `http://127.0.0.1:8080`

**Opcional:** `PORT` (padrão 8080), `DB_PATH` (padrão `tarefas.db`).

**Rotas:** `POST/GET /tarefas`, `GET/PUT/DELETE /tarefas/:id` — corpo JSON: `titulo`, `descricao`, `concluida` (boolean).

**Testes:** `dart test`

---

## English (EN)

REST API for tasks (Dart + SQLite). Authentication: header `Authorization: 123` or `Authorization: Bearer 123`.

**Run:** `dart pub get` → `dart run bin/server.dart` → `http://127.0.0.1:8080`

**Optional:** `PORT` (default 8080), `DB_PATH` (default `tarefas.db`).

**Routes:** `POST/GET /tarefas`, `GET/PUT/DELETE /tarefas/:id` — JSON body: `titulo`, `descricao`, `concluida` (boolean).

**Tests:** `dart test`
