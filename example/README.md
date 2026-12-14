# Example

This example demonstrates `domain_available` in a single-file Dart program: a live RDAP availability check for one domain and domain sanitizing from a URL.

## Prerequisites

- A Dart SDK matching the package constraint in `pubspec.yaml`.
- Package dependencies installed in the repository root.
- Network access: the availability check queries live RDAP services.

## Run

From the package repository root:

```sh
dart pub get
dart run example/main.dart
```

The example source is `example/main.dart`; it resolves the package through the repository root rather than its own `pubspec.yaml`.
