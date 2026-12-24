# Agenda de Contatos

Aplicativo de agenda desenvolvido em **Flutter** para cadastrar contatos com foto, e-mail e telefone, salvos localmente em banco de dados SQLite.

Projeto desenvolvido durante os estudos de Flutter, colocando em prática CRUD completo, banco de dados local e navegação entre telas.

## Funcionalidades

- **Cadastrar e editar contatos** com nome, e-mail, telefone e foto escolhida da galeria
- **Lista de contatos** em cartões com foto, nome, e-mail e telefone
- **Ordenar a lista** de A–Z ou de Z–A pelo menu da tela inicial
- **Ligar para o contato** tocando nele e escolhendo a opção "Ligar", que abre o discador do aparelho
- **Remover deslizando** o contato para o lado, com opção de **desfazer** a remoção
- **Confirmação ao sair sem salvar**: se houver alterações não salvas, o app pergunta se deseja descartá-las
- **Persistência local** em banco de dados SQLite no próprio aparelho

## Tecnologias

- [Flutter](https://flutter.dev) / Dart
- `sqflite` — banco de dados SQLite local
- `image_picker` — escolha da foto na galeria
- `url_launcher` — abertura do discador para ligar
- `path` — montagem do caminho do banco de dados

## Como rodar

Pré-requisito: [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado.

```bash
git clone https://github.com/obrunobsilva/phonebook.git
cd phonebook
flutter pub get
flutter run
```

## Autor

Desenvolvido por **Bruno Silva** — Flutter Developer | AI Engineer.

- Instagram: [@obrunobsilva](https://instagram.com/obrunobsilva)
- LinkedIn: [@obrunobsilva](https://www.linkedin.com/in/obrunobsilva)
