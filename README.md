# Exercicio 3 de Flutter — Calculadora de IMC

Este exercício pratica funções, validação e formatação no Flutter Web.

## Objetivo
Criar uma calculadora que:
- Receba peso e altura
- Calcule o IMC usando uma função
- Mostre o resultado com classificação
- Valide se os valores são válidos

## Funcionalidades principais
- Formulário com validação: peso e altura > 0, faixas razoáveis e suporte a vírgula.
- Botões: `Calcular IMC` e `Limpar`.
- Exibição do resultado com classificação: Abaixo do peso, Normal, Sobrepeso, Obesidade.
- Layout responsivo e visual profissional (Material 3).

## Como executar (Web)
Pré-requisitos: Flutter SDK instalado e navegador (Edge ou Chrome).

1. Instale as dependências:
   ```bash
   flutter pub get
   ```
2. Executar (Web server):
   ```bash
   flutter run -d web-server --web-port 5500
   ```
3. Acesse no navegador:
   - `http://localhost:5500`

### Caso encontre erro de conexão (AppConnectionException)
Alguns ambientes bloqueiam o websocket do serviço de debug. Use o modo web-server:

```bash
flutter clean
flutter pub get
flutter run -d web-server --web-port 5500
```

Abra `http://localhost:5500`. Observação: no dispositivo `web-server`, o debug completo requer a extensão Dart Debug Chrome; prefira Edge/Chrome quando possível.

### Dicas úteis
- Hot reload: pressione `r` no terminal.
- Hot restart: pressione `R` no terminal.
- Parar servidor: `q` no terminal.

## Estrutura do projeto
- `lib/main.dart`: calculadora de IMC com formulário, validação e resultado.
- `web/`: arquivos estáticos (HTML, ícones, manifesto).
- `pubspec.yaml`: dependências e configurações do Flutter.

## Link do repositório
`https://github.com/Caldonha/Exercicio-3-de-Flutter.git`

## Observações
- Este projeto foi adaptado para o Exercício 3: Calculadora de IMC.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
