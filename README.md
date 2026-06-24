Aplicativo mobile desenvolvido em Flutter com sistema de login, cadastro de alunos e listagem com visualização de detalhes.

---

## 📋 Funcionalidades

- 🔐 Tela de login com validação de usuário e senha
- 📝 Cadastro de alunos (nome, e-mail e curso)
- 📋 Listagem de alunos cadastrados
- 🔍 Visualização detalhada de cada aluno

---

## 🗂️ Estrutura de Pastas

```
login_teste/
├── lib/
│   ├── main.dart               # Ponto de entrada do app
│   ├── login.dart              # Tela de login
│   ├── home.dart               # Tela principal (Home)
│   ├── cadastro.dart           # Tela de cadastro de alunos
│   ├── lista_alunos.dart       # Tela de listagem de alunos
│   ├── detalhe_aluno.dart      # Tela de detalhes do aluno
│   ├── lista_alunos.dart       # Lista global de alunos cadastrados
│   └── widgets/
│       └── aluno_card.dart     # Componente de card reutilizável
├── pubspec.yaml
└── README.md
```

---

## 🗺️ Fluxo de Navegação

```
Login ──► Home ──► Cadastro ──► Lista de Alunos ──► Detalhe do Aluno
                    └────────────────────────────────────────────────►
```

---

## 📄 Descrição dos Arquivos

### `login.dart`
Tela inicial do aplicativo. Contém dois campos de texto (usuário e senha) e valida as entradas antes de permitir o acesso.

- **Usuário válido:** `4rthur`
- **Senha válida:** `13567`
- Exibe `SnackBar` com mensagens de erro ou sucesso
- Ao logar com sucesso, navega para `home.dart`

### `home.dart`
Tela de boas-vindas exibida após o login. Possui dois botões:

- **Cadastro** → navega para `cadastro.dart`
- **Lista de Alunos** → navega para `lista_alunos.dart`

### `cadastro.dart`
Formulário para registrar um novo aluno com os campos:

- **Nome** (não aceita números)
- **E-mail** (valida presença do `@`)
- **Curso** (selecionado via `DropdownMenu`)

Cursos disponíveis:
> Tecnologia da Informação, Gestão e Negócios, Gastronomia, Idiomas, Moda, Saúde e Bem-estar, Comunicação e Design, Hospitalidade e Turismo

Ao salvar, o aluno é adicionado à lista global `alunosCadastrados` e o app navega automaticamente para `lista_alunos.dart`.

### `lista_alunos.dart`
Exibe todos os alunos cadastrados em formato de lista usando `ListView`. Cada item usa o widget `AlunoCard`. A lista global `alunosCadastrados` (do tipo `List<Map<String, String>>`) é definida neste arquivo.

### `detalhe_aluno.dart`
Tela que exibe as informações completas de um aluno selecionado:

- Avatar circular com ícone de pessoa
- Nome em destaque
- Card com e-mail e curso
- Botão "Voltar" que retorna à tela anterior

### `widgets/aluno_card.dart`
Componente reutilizável que representa um aluno na lista. Recebe `nome`, `email` e `curso` como parâmetros obrigatórios. Ao ser tocado, navega para `detalhe_aluno.dart` passando os dados do aluno.

---

## 🚀 Como Executar

### Pré-requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado
- Um emulador Android/iOS ou dispositivo físico conectado

### Passos

```bash
# 1. Clone o repositório
git clone https://github.com/seu-usuario/login_teste.git

# 2. Acesse a pasta do projeto
cd login_teste

# 3. Instale as dependências
flutter pub get

# 4. Execute o aplicativo
flutter run
```

---

## 🔑 Credenciais de Acesso (para testes)

| Campo   | Valor   |
|---------|---------|
| Usuário | `4rthur` |
| Senha   | `13567`  |

> ⚠️ As credenciais estão definidas diretamente no código (`login.dart`). Em produção, utilize autenticação segura com backend.

---

## 🛠️ Tecnologias Utilizadas

- [Flutter](https://flutter.dev/) — SDK de desenvolvimento mobile
- [Dart](https://dart.dev/) — Linguagem de programação
- Material Design 3 — Sistema de design visual

---

## 📌 Observações

- Os dados dos alunos são armazenados **apenas em memória** (lista global). Ao reiniciar o app, os cadastros são perdidos.
- Para persistência de dados, considere integrar **SharedPreferences**, **SQLite** ou um backend.

