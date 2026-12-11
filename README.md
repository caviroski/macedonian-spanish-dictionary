# 🇲🇰 Macedonian–Spanish Dictionary 🇪🇸

[![Dart tests](https://github.com/caviroski/macedonian-spanish-dictionary/actions/workflows/dart-tests.yml/badge.svg)](https://github.com/caviroski/macedonian-spanish-dictionary/actions/workflows/dart-tests.yml)
![Made with Dart](https://img.shields.io/badge/Made%20with-Dart-0175C2?logo=dart&logoColor=white)
![Web app](https://img.shields.io/badge/Platform-Web-blue)

A lightweight dictionary web app for translating Macedonian words into Spanish.
Type a word in Cyrillic, send it to the Dart server, and receive the Spanish
translation in the browser.

```text
Здраво  ──►  Hóla
Куќа    ──►  Casa
```

## ✨ Features

- 🔤 Validates Macedonian Cyrillic input
- 🚫 Provides clear feedback for empty, Latin, or unsupported input
- 🌐 Translates words through a small REST-style Dart server
- 🔓 Includes CORS support for browser-based requests
- 🧪 Covers server and client behavior with automated tests

## 🏗️ How It Works

```mermaid
flowchart LR
    A[🌐 Web browser] -->|GET /word/<word>| B[📦 Dart Shelf server]
    B --> C[📚 Dictionary JSON]
    C -->|Spanish translation| B
    B -->|Response| A
```

The client validates the submitted word and calls the server on port `4500`.
The server looks up the Macedonian word in `server/assets/dictionary.json` and
returns the encoded Spanish translation.

## 🚀 Getting Started

### Prerequisites

- Dart SDK 2.19.6 or a compatible 2.x SDK
- A terminal

### 1. Start the server

```powershell
cd server
dart pub get
dart run bin/server.dart
```

The API will be available at `http://localhost:4500`.

### 2. Start the web app

In a second terminal:

```powershell
cd application
dart pub get
dart pub global activate webdev
webdev serve web
```

Open the URL printed by `webdev`, enter a Macedonian Cyrillic word, and select
**Translate**.

### API Example

```text
GET http://localhost:4500/word/Здраво
```

The route returns a URL-encoded translation such as:

```text
H%C3%B3la
```

## 🧪 Running Tests

Run the server suite:

```powershell
cd server
dart test
```

Run the client suite:

```powershell
cd application
dart test
```

## 📁 Project Structure

```text
.
├── application/         # Dart web client
│   ├── lib/             # Testable client utilities
│   ├── test/            # Client unit tests
│   └── web/             # HTML, CSS, and browser entry point
├── server/              # Dart Shelf API
│   ├── assets/          # Dictionary JSON
│   ├── bin/             # Server entry point
│   ├── lib/             # Handler and word-processing logic
│   └── test/            # Server unit and route tests
└── .github/workflows/   # Continuous integration
```

## 🛠️ Built With

- [Dart](https://dart.dev/)
- [Shelf](https://pub.dev/packages/shelf)
- [Shelf Router](https://pub.dev/packages/shelf_router)
- [package:test](https://pub.dev/packages/test)
- GitHub Actions

---

Made for learning, practicing, and translating Macedonian words.
