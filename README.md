# GestãoSH - Sistema de Gestão Flutter

Sistema de gestão desenvolvido em Flutter seguindo as melhores práticas de arquitetura limpa, state management com Bloc/Cubit e integração com Firebase.

## 🚀 Tecnologias

- **Flutter** - Framework de desenvolvimento
- **Dart** - Linguagem de programação
- **Bloc/Cubit** - State Management
- **Freezed** - Code generation para classes imutáveis
- **Flutter Hooks** - Hooks para Flutter
- **GoRouter** - Navegação e roteamento
- **Firebase** - Backend como serviço
  - Authentication
  - Firestore
  - Storage
  - Analytics

## 📁 Estrutura do Projeto

```
lib/
├── core/
│   ├── bloc/
│   │   └── bloc_observer.dart
│   ├── di/
│   │   └── dependency_injection.dart
│   ├── models/
│   │   └── user_model.dart
│   ├── router/
│   │   └── app_router.dart
│   └── theme/
│       └── app_theme.dart
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   └── repositories/
│   │   │       └── auth_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── auth_state.dart
│   │   │   └── repositories/
│   │   │       └── auth_repository.dart
│   │   └── presentation/
│   │       ├── cubit/
│   │       │   └── auth_cubit.dart
│   │       ├── pages/
│   │       │   ├── login_page.dart
│   │       │   └── register_page.dart
│   │       └── widgets/
│   │           ├── auth_header.dart
│   │           ├── custom_button.dart
│   │           ├── custom_text_field.dart
│   │           └── login_form.dart
│   ├── home/
│   │   └── presentation/
│   │       └── pages/
│   │           └── home_page.dart
│   └── profile/
│       └── presentation/
│           └── pages/
│               └── profile_page.dart
├── firebase_options.dart
└── main.dart
```

## 🛠️ Configuração

### Pré-requisitos

- Flutter SDK 3.0.0 ou superior
- Dart SDK 3.0.0 ou superior
- Firebase CLI
- Android Studio / VS Code

### Instalação

1. **Clone o repositório**
   ```bash
   git clone <repository-url>
   cd gestaosh
   ```

2. **Instale as dependências**
   ```bash
   flutter pub get
   ```

3. **Configure o Firebase**
   ```bash
   # Instale o Firebase CLI se ainda não tiver
   npm install -g firebase-tools
   
   # Faça login no Firebase
   firebase login
   
   # Configure o projeto Flutter com Firebase
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```

4. **Gere os arquivos de código**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

5. **Execute o projeto**
   ```bash
   flutter run
   ```

## 🏗️ Arquitetura

### Clean Architecture

O projeto segue os princípios da Clean Architecture com separação clara de responsabilidades:

- **Presentation Layer**: Widgets, Cubits/Blocs, páginas
- **Domain Layer**: Entidades, casos de uso, repositórios abstratos
- **Data Layer**: Implementações de repositórios, fontes de dados

### State Management

- **Cubit**: Para estados simples (autenticação)
- **Bloc**: Para estados complexos com eventos
- **Freezed**: Para classes de estado imutáveis

### Padrões de Código

- **Nomenclatura**: Verbos auxiliares para variáveis booleanas (isLoading, hasError)
- **Widgets**: Const constructors para widgets imutáveis
- **Erro**: SelectableText.rich para exibição de erros
- **Navegação**: GoRouter para roteamento declarativo

## 🔧 Funcionalidades

### Autenticação
- Login com email e senha
- Registro de novos usuários
- Recuperação de senha
- Logout

### Perfil do Usuário
- Visualização de informações
- Status de verificação de email
- Data de criação da conta

### Interface
- Design responsivo
- Suporte a tema claro/escuro
- Componentes reutilizáveis
- Tratamento de estados vazios e de erro

## 📱 Telas

1. **Login** - Autenticação de usuários
2. **Registro** - Cadastro de novos usuários
3. **Home** - Dashboard principal
4. **Perfil** - Informações do usuário

## 🔒 Segurança

- Autenticação Firebase
- Regras de segurança Firestore
- Validação de entrada
- Tratamento seguro de erros

## 🚀 Deploy

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 📝 Convenções de Código

### Dart/Flutter
- Use const constructors para widgets imutáveis
- Prefira composition over inheritance
- Use arrow syntax para funções simples
- Mantenha linhas com no máximo 80 caracteres

### State Management
- Use Cubit para estados simples
- Use Bloc para estados complexos
- Use Freezed para classes de estado
- Use context.read() ou context.watch() para acessar estados

### UI/UX
- Use Theme.of(context) para estilos
- Implemente design responsivo
- Use SelectableText.rich para erros
- Trate estados vazios e de loading

### Firebase
- Use regras de segurança apropriadas
- Implemente tratamento de exceções
- Use índices para consultas otimizadas
- Estruture dados de forma normalizada

## 🤝 Contribuição

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## 📞 Suporte

Para suporte, envie um email para [seu-email@exemplo.com] ou abra uma issue no repositório.

## 🔄 Changelog

### v1.0.0
- Implementação inicial do sistema
- Autenticação com Firebase
- Interface básica
- State management com Bloc/Cubit
