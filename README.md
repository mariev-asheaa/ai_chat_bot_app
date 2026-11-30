# AI Chat Bot App

A Flutter chat application that connects to Google's Gemini API to generate AI responses to user prompts. The project focuses on a conversational interface, reusable chat components, message handling, and local chat-history functionality.

## 1. Project overview

The app provides a simple way to ask questions and receive AI-generated answers from Gemini. It includes suggested prompts to help users get started and separates chat-related data, service, and presentation responsibilities.

### Main features

- Send text prompts to the Gemini API and display the returned response.
- Suggested prompts for common use cases.
- Chat conversation interface and message handling.
- Local chat-history functionality using Hive.
- Retry handling for selected temporary network failures.
- Markdown response rendering.
- Comprehensive testing using unit tests, widget tests, and integration tests to verify business logic, UI behavior, and end-to-end chat flows.

## 2. Screenshots

![AI Chat Bot](ai%20chat%20bot.png)

## 3. Technologies and versions

The following versions are taken from the repository's `pubspec.yaml`. Dart SDK values are SDK constraints, and package versions are dependency constraints rather than a guarantee of the exact versions resolved on every machine.

| Technology / package | Version constraint |
|---|---:|
| Flutter | Flutter SDK |
| Dart SDK | `^3.12.2` |
| `flutter_bloc` | `^9.1.1` |
| `dio` | `^5.11.1` |
| `hive` | `any` |
| `hive_flutter` | `^1.1.0` |
| `flutter_markdown_plus` | `^1.0.12` |
| `get_it` | `^9.3.0` |
| `dartz` | `^0.10.1` |
| `mocktail` | `^1.0.5` |
| `hive_generator` | `^2.0.1` |
| `build_runner` | `any` |
| `integration_test` | Flutter SDK |

## 4. Requirements and dependencies

- Flutter SDK with a Dart SDK compatible with `^3.12.2`.
- Android Studio with an Android SDK, or Xcode for iOS development.
- Internet access to reach the Gemini API.
- A Google Gemini API key with access to the configured API.

## 5. Installation and run

```bash
git clone https://github.com/mariev-asheaa/ai_chat_bot_app.git
cd ai_chat_bot_app
flutter pub get
```

Configure the Gemini API key as described in the next section, then run:

```bash
flutter run
```

To build a release APK:

```bash
flutter build apk --release
```

## 6. Environment variables and secrets

The chat service currently reads its API key through `Keys.apiKey`, imported from `lib/core/utiles/keys.dart`.

For local development:

1. Open `lib/core/utiles/keys.dart`.
2. Provide your own Gemini API key through the existing `Keys.apiKey` configuration.
3. Do not commit the real key or publish it in screenshots, logs, or documentation.

**Security note:** A key embedded in a mobile application can be extracted from the built app. For a production application, route requests through a backend that securely stores the API key. If a real key has already been committed to a public repository, revoke or rotate it.

No secret value is included in this README.

## 7. How to use the application

1. Launch the app.
2. Choose one of the suggested prompts, or type a question in the chat input.
3. Send the message.
4. Read the response returned by Gemini.
5. Continue the conversation with another message.

## 8. Tests

Run the unit and widget tests:

```bash
flutter test
```

The repository also contains an integration-test directory. Run the chat-flow integration test on a configured device or emulator with:

```bash
flutter test integration_test
```

The checked-in tests cover chat-history handling, message sending, the chat service, the chat view, and an integration chat flow. External Gemini API access may be required for tests that are not fully mocked.
