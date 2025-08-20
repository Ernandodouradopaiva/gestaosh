# Guia de Configuração - GestãoSH

Este guia irá ajudá-lo a configurar o projeto GestãoSH em seu ambiente de desenvolvimento.

## 📋 Pré-requisitos

- Flutter SDK 3.0.0 ou superior
- Dart SDK 3.0.0 ou superior
- Android Studio / VS Code
- Git
- Node.js (para Firebase CLI)

## 🚀 Configuração Inicial

### 1. Instalar Dependências

```bash
flutter pub get
```

### 2. Configurar Firebase

#### 2.1 Instalar Firebase CLI
```bash
npm install -g firebase-tools
```

#### 2.2 Fazer login no Firebase
```bash
firebase login
```

#### 2.3 Instalar FlutterFire CLI
```bash
dart pub global activate flutterfire_cli
```

#### 2.4 Configurar projeto Flutter com Firebase
```bash
flutterfire configure
```

Este comando irá:
- Criar um projeto Firebase (ou usar um existente)
- Configurar as plataformas (Android, iOS, Web)
- Gerar o arquivo `firebase_options.dart`

### 3. Gerar Código

Após configurar o Firebase, execute:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Este comando irá gerar:
- Arquivos `.freezed.dart` para os modelos
- Arquivos `.g.dart` para serialização JSON

### 4. Configurar Regras de Segurança

#### 4.1 Firestore
```bash
firebase deploy --only firestore:rules
```

#### 4.2 Storage
```bash
firebase deploy --only storage
```

## 🔧 Configuração por Plataforma

### Android

1. **Configurar Android SDK**
   - Abra Android Studio
   - Vá em Settings > Appearance & Behavior > System Settings > Android SDK
   - Instale Android SDK 33 ou superior

2. **Configurar Emulador**
   ```bash
   flutter emulators --create
   flutter emulators --launch <emulator-id>
   ```

### iOS (apenas macOS)

1. **Instalar Xcode**
   - Baixe e instale Xcode da App Store
   - Instale as ferramentas de linha de comando:
   ```bash
   xcode-select --install
   ```

2. **Configurar Simulador**
   ```bash
   open -a Simulator
   ```

### Web

1. **Habilitar Web**
   ```bash
   flutter config --enable-web
   ```

## 🏃‍♂️ Executando o Projeto

### Desenvolvimento
```bash
flutter run
```

### Produção
```bash
flutter run --release
```

### Web
```bash
flutter run -d chrome
```

## 🧪 Testes

### Executar Testes Unitários
```bash
flutter test
```

### Executar Testes de Widget
```bash
flutter test test/widget_test.dart
```

## 📱 Build para Produção

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle
```bash
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 🔍 Debugging

### BlocObserver
O projeto já está configurado com BlocObserver para monitorar transições de estado. Os logs aparecerão no console durante o desenvolvimento.

### Firebase Emulators
Para desenvolvimento local:

```bash
firebase emulators:start
```

Isso iniciará:
- Auth Emulator: http://localhost:9099
- Firestore Emulator: http://localhost:8080
- Storage Emulator: http://localhost:9199
- UI: http://localhost:4000

## 🐛 Solução de Problemas

### Erro: "Target of URI doesn't exist"
Execute novamente:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Erro: "Firebase not initialized"
Verifique se o arquivo `firebase_options.dart` foi gerado corretamente.

### Erro: "Permission denied"
Verifique as regras de segurança do Firestore e Storage.

### Erro: "Build failed"
Limpe o cache:
```bash
flutter clean
flutter pub get
```

## 📚 Recursos Adicionais

- [Documentação Flutter](https://flutter.dev/docs)
- [Documentação Bloc](https://bloclibrary.dev/)
- [Documentação Firebase](https://firebase.google.com/docs)
- [Documentação Freezed](https://pub.dev/packages/freezed)

## 🤝 Suporte

Se encontrar problemas durante a configuração:

1. Verifique se todas as versões estão compatíveis
2. Consulte a documentação oficial
3. Abra uma issue no repositório
4. Entre em contato com a equipe de desenvolvimento
