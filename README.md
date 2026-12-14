[warpgogol®](https://warpgogol.com) · open engineering

Check domain name availability across top-level domains through the documented RDAP standard (RFC 7482), with string helpers to validate, sanitize, and split domain names.
Checking availability performs live network requests to public RDAP services; it needs connectivity and is only as current as the registries answering.

[![Pub version](https://img.shields.io/pub/v/domain_available.svg)](https://pub.dev/packages/domain_available)
[![CI](https://github.com/syrokomskyi/domain_available/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/domain_available/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/domain_available)](https://pub.dev/packages/domain_available/score)

[pub.dev](https://pub.dev/packages/domain_available) | [API reference](https://pub.dev/documentation/domain_available/latest/) | [Repository](https://github.com/syrokomskyi/domain_available) | [License](https://github.com/syrokomskyi/domain_available/blob/master/LICENSE)

## Quick start

### AI-agent-assisted use

Copy one of these prompts into your coding agent. Each prompt is a single line in the source; the page wraps it visually, and copying still yields the complete prompt.

**Integrate the package into your project:**

> Add the Dart package `domain_available` to this project. Use `package:domain_available/domain_available.dart` and the package's checker API instead of handwritten WHOIS or RDAP glue. Create a minimal working example and make any required `pubspec.yaml` changes.

**Check availability for a list of project names:**

> Check domain availability for a shortlist of project names with `domain_available` in a Dart command-line application. Query the default TLD set for each name, print a compact table of taken versus available results, and make any required project changes.

### Deterministic setup

Install the package:

```sh
dart pub add domain_available
```

Import it:

```dart
import 'package:domain_available/domain_available.dart';
```

Check whether a domain is registered:

```dart
final checked = await DomainAvailable('openai.com').firstRegisteredStatus();
print('The ${checked.domain} is ${checked.registeredStatus}.');
```

```text
The openai.com is taken.
```

## Capability map

| Member | Kind | Description |
| --- | --- | --- |
| `DomainAvailable` | class | Entry point bound to the RDAP checker; construct with a second-level name or a full domain. |
| `registeredStatus` | method | Returns one `CheckedDomain` per TLD in the requested set (defaults to `defaultTlds`). |
| `firstRegisteredStatus` | method | Convenience wrapper returning the first `CheckedDomain` of the result list. |
| `RdapCheck` | class | Checker implementing RFC 7482 through the rdap.org bootstrap service. |
| `BaseDomainChecker` | class | Contract for plugging in alternative checkers. |
| `CheckedDomain` | type | One domain and its `RegisteredStatus`. |
| `RegisteredStatus` | enum | `taken`, `available`, or `unknown` when the registry answer is inconclusive. |
| `defaultTlds` | constant | The default set of top-level domains checked when none is passed. |
| `String.isValidDomain` | getter | Whether the string is a syntactically valid domain. |
| `String.sanitizeDomain` | getter | Strips scheme, `www`, paths, and ports down to the bare domain. |
| `String.splitNameTldDomain` | getter | Splits a domain string into its name and TLD parts. |

## Usage

The examples assume the import:

```dart
import 'package:domain_available/domain_available.dart';
```

### Check one domain

```dart
final checked = await DomainAvailable('openai.com').firstRegisteredStatus();
print('The ${checked.domain} is ${checked.registeredStatus}.');
```

```text
The openai.com is taken.
```

### Check a name across the default TLD set

```dart
final results = await DomainAvailable('myproject').registeredStatus();
for (final r in results) {
  print('${r.domain}: ${r.registeredStatus}');
}
```

### Sanitize a URL down to the domain

```dart
print('https://www.happy.com/path_to/page'.sanitizeDomain);
```

```text
happy.com
```

### Custom checkers

Implement `BaseDomainChecker` to query another source — a paid availability API, an internal registry — and pass it to the `DomainAvailable` constructor through the `checker` parameter.

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Platform notes and limitations

The package is pure Dart and runs wherever the Dart SDK runs with network access.

Availability answers come from live RDAP responses. Registries rate-limit, redact, or occasionally fail to answer; inconclusive responses surface as `RegisteredStatus.unknown` rather than as a guess. Treat the result as a point-in-time signal, not a reservation — a domain reported available can be registered by someone else seconds later.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

See [Dart CI](https://github.com/syrokomskyi/domain_available/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/domain_available/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/domain_available/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/domain_available/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/domain_available/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

[![fresher](https://img.shields.io/badge/maintained%20using-fresher-darkgreen.svg?style=for-the-badge)](https://github.com/syrokomskyi/fresher "Keeps Projects Up to Date")

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) · open engineering
