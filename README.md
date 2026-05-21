# Tarefas — App Flutter + SQLite

App de agendamento de tarefas com tipos de tarefa, feito em Flutter com banco SQLite local.

---

## Pré-requisitos

Notebook zerado (Windows). Siga a ordem abaixo.

---

## 1. Instalar o Flutter

1. Acesse: https://docs.flutter.dev/get-started/install/windows
2. Baixe o arquivo `.zip` do Flutter SDK
3. Extraia em `C:\flutter` (sem espaços no caminho)
4. **Não instale em** `C:\Program Files` (requer admin)

---

## 2. Configurar variáveis de ambiente

1. Pesquise "variáveis de ambiente" no Windows
2. Em **Variáveis do sistema**, clique em `Path` → Editar
3. Adicione: `C:\flutter\bin`
4. Clique OK em tudo e **reinicie o terminal**

Teste:
```bash
flutter --version
dart --version
```

---

## 3. Instalar o VS Code

1. Baixe em: https://code.visualstudio.com
2. Instale normalmente
3. Abra o VS Code
4. Vá em **Extensions** (`Ctrl+Shift+X`)
5. Instale:
   - **Flutter** (da Dart Code)
   - **Dart** (da Dart Code) — vem junto com Flutter

---

## 4. Instalar o Android Studio (necessário para o Flutter SDK)

Mesmo que você vá rodar no Windows, o Flutter precisa do Android Studio para algumas ferramentas internas.

1. Baixe em: https://developer.android.com/studio
2. Instale com as opções padrão
3. Na primeira execução, aceite os termos e instale o Android SDK

Após instalar, rode no terminal:
```bash
flutter doctor --android-licenses
```
Aceite todas as licenças digitando `y`.

---

## 5. Aceitar todas as dependências do Flutter

```bash
flutter doctor
```

Corrija o que aparecer marcado com ✗. Para rodar no Windows, o item **Visual Studio** também precisa estar OK.

### Instalar o Visual Studio (para build Windows)

1. Baixe em: https://visualstudio.microsoft.com
2. Na instalação, selecione o workload: **Desenvolvimento para desktop com C++**
3. Instale e reinicie o computador

---

## 6. Estrutura do projeto

```
tarefas/
├── lib/
│   ├── main.dart                        # Ponto de entrada
│   ├── database/
│   │   └── database_helper.dart         # SQLite (todas as queries)
│   └── pages/
│       ├── home_page.dart               # Tela inicial com Drawer
│       ├── lista_tipos_page.dart        # Lista de tipos de tarefa
│       ├── form_tipo_page.dart          # Formulário de tipo de tarefa
│       ├── lista_tarefas_page.dart      # Lista de tarefas
│       └── form_tarefa_page.dart        # Formulário de tarefa
└── pubspec.yaml                         # Dependências
```

**Total: 6 arquivos Dart + pubspec**

---

## 7. Dependências usadas

| Pacote     | Para que serve                        |
|------------|---------------------------------------|
| `sqflite`  | Banco SQLite local                    |
| `path`     | Localizar o caminho do banco no disco |

---

## 8. Instalar dependências e rodar

```bash
# Dentro da pasta do projeto
flutter pub get

# Rodar no Windows
flutter run -d windows
```

Para listar dispositivos disponíveis:
```bash
flutter devices
```

---

## 9. Visualizar o banco de dados (DBeaver)

O SQLite fica salvo localmente no dispositivo. Para visualizar:

1. Baixe o DBeaver Community em: https://dbeaver.io/download
2. Instale normalmente
3. No DBeaver: **New Connection** → **SQLite**
4. Localize o arquivo `tarefas.db`

**Onde fica o arquivo no Windows:**
```
C:\Users\<seu_usuario>\AppData\Roaming\com.example.tarefas\tarefas.db
```

> Dica: ative "mostrar arquivos ocultos" no Explorer para ver a pasta `AppData`.

---

## 10. Gerar build para Windows

```bash
flutter build windows
```

O executável gerado fica em:
```
build\windows\x64\runner\Release\tarefas.exe
```

---

## Problemas comuns

**`flutter` não é reconhecido no terminal:**
- Verifique se `C:\flutter\bin` está no `Path`
- Reinicie o terminal após alterar variáveis de ambiente

**Erro de licenças Android:**
```bash
flutter doctor --android-licenses
```

**Erro de build Windows (missing Visual Studio):**
- Instale o workload **Desenvolvimento para desktop com C++** no Visual Studio Installer
