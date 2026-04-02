# Passo a passo para testar a API

## Português (PT)

### Pré-requisitos

1. Ter o [Dart SDK](https://dart.dev/get-dart) instalado.
2. Na pasta do projeto, instalar dependências:

```bash
dart pub get
```

### 1. Subir o servidor

Em um terminal:

```bash
dart run bin/server.dart
```

Deixe esse terminal aberto. A API fica em `http://127.0.0.1:8080` (ou outra porta se você definiu `PORT`).

### 2. Testar sem autenticação (deve retornar 401)

Em **outro** terminal:

```bash
curl -i http://127.0.0.1:8080/tarefas
```

Confira se a resposta tem status **401** e corpo JSON com mensagem de não autorizado.

### 3. Criar uma tarefa (POST)

No Windows, o mais simples é usar um arquivo JSON para o corpo. Crie `body.json` na pasta do projeto com:

```json
{"titulo":"Estudar Dart","descricao":"Fazer API","concluida":false}
```

Depois execute:

```bash
curl -i -X POST http://127.0.0.1:8080/tarefas -H "Authorization: Bearer 123" -H "Content-Type: application/json" --data-binary "@body.json"
```

Confira status **201** e o JSON com `id`, `titulo`, `descricao`, `concluida`.

### 4. Listar tarefas (GET)

```bash
curl -i http://127.0.0.1:8080/tarefas -H "Authorization: 123"
```

Status **200** e uma lista JSON (array).

### 5. Buscar por id (GET)

Substitua `1` pelo `id` retornado no passo 3:

```bash
curl -i http://127.0.0.1:8080/tarefas/1 -H "Authorization: 123"
```

Status **200** e um objeto JSON da tarefa.

### 6. Atualizar (PUT)

Crie `body_put.json`:

```json
{"titulo":"Estudar Dart","descricao":"API atualizada","concluida":true}
```

```bash
curl -i -X PUT http://127.0.0.1:8080/tarefas/1 -H "Authorization: Bearer 123" -H "Content-Type: application/json" --data-binary "@body_put.json"
```

Confira status **200** e os campos atualizados.

### 7. Remover (DELETE)

```bash
curl -i -X DELETE http://127.0.0.1:8080/tarefas/1 -H "Authorization: 123"
```

Status **200** e mensagem de remoção. Um novo `GET /tarefas/1` deve retornar **404**.

### 8. Testes automatizados (opcional)

Na pasta do projeto, com o servidor **parado** ou em outro terminal:

```bash
dart test
```

Isso roda os testes unitários do pacote (modelo `Tarefa`, etc.).

---

## English (EN)

### Prerequisites

1. [Dart SDK](https://dart.dev/get-dart) installed.
2. From the project folder:

```bash
dart pub get
```

### 1. Start the server

```bash
dart run bin/server.dart
```

Keep this terminal open. Default URL: `http://127.0.0.1:8080` (or set `PORT`).

### 2. No auth (expect 401)

In a **second** terminal:

```bash
curl -i http://127.0.0.1:8080/tarefas
```

Expect **401** and a JSON error body.

### 3. Create a task (POST)

Create `body.json`:

```json
{"titulo":"Estudar Dart","descricao":"Fazer API","concluida":false}
```

```bash
curl -i -X POST http://127.0.0.1:8080/tarefas -H "Authorization: Bearer 123" -H "Content-Type: application/json" --data-binary "@body.json"
```

Expect **201** and JSON including `id`.

### 4. List (GET)

```bash
curl -i http://127.0.0.1:8080/tarefas -H "Authorization: 123"
```

Expect **200** and a JSON array.

### 5. Get by id (GET)

Replace `1` with your task id:

```bash
curl -i http://127.0.0.1:8080/tarefas/1 -H "Authorization: 123"
```

Expect **200** and one object.

### 6. Update (PUT)

Create `body_put.json`:

```json
{"titulo":"Estudar Dart","descricao":"API atualizada","concluida":true}
```

```bash
curl -i -X PUT http://127.0.0.1:8080/tarefas/1 -H "Authorization: Bearer 123" -H "Content-Type: application/json" --data-binary "@body_put.json"
```

Expect **200**.

### 7. Delete (DELETE)

```bash
curl -i -X DELETE http://127.0.0.1:8080/tarefas/1 -H "Authorization: 123"
```

Expect **200**. Then `GET /tarefas/1` should return **404**.

### 8. Automated tests (optional)

```bash
dart test
```

Runs package unit tests.
