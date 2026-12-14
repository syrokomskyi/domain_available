[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/domain_available/master/images/warpgogol-mark.png) open engineering

Check domain name availability across top-level domains through the documented RDAP standard (RFC 7482), with string helpers to validate, sanitize, and split domain names.
Checking availability performs live network requests to public RDAP services; it needs connectivity and is only as current as the registries answering.

API fingerprint:

```dart
final checker = DomainAvailable('openai.com');
final checked = await checker.firstRegisteredStatus();
final status = checked.registeredStatus;
```

[![Pub version](https://img.shields.io/pub/v/domain_available.svg)](https://pub.dev/packages/domain_available)
[![CI](https://github.com/syrokomskyi/domain_available/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/domain_available/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/domain_available)](https://pub.dev/packages/domain_available/score)

[pub.dev](https://pub.dev/packages/domain_available) | [API reference](https://pub.dev/documentation/domain_available/latest/) | [Repository](https://github.com/syrokomskyi/domain_available) | [License](https://github.com/syrokomskyi/domain_available/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Dart package `domain_available` to this project.

Inspect the installed package version and public API. Use `package:domain_available/domain_available.dart` and the package's checker API instead of handwritten WHOIS or RDAP glue while preserving existing behavior. Handle relevant failures and resource ownership. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Check availability for a list of project names:**

```text
Check domain availability for a shortlist of project names with `domain_available` in a Dart command-line application.

Query the default TLD set for each name, print a compact table of taken versus available results, and treat inconclusive registry answers as unknown rather than available.

Inspect the installed package version and public API before changing code. Preserve existing behavior, handle relevant failures and resource ownership, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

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
| `String.isValidDomain` | getter | Whether the string is a syntactically valid bare domain or scheme-qualified host without a path beyond `/`, query, fragment, explicit port, or userinfo. |
| `String.sanitizeDomain` | getter | Strips scheme, one leading `www.` label, paths, and ports down to the bare domain; returns an empty string for invalid or non-dotted hosts. |
| `String.splitNameTldDomain` | getter | Splits a domain string into its name and TLD parts, recognizing the common multi-label suffixes `co.in`, `co.nz`, `co.uk`, `com.au`, and `com.mx`. |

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

Implement `BaseDomainChecker` to query another source — a paid availability API, an internal registry — and pass it to the `DomainAvailable` constructor through the `checker` parameter. `RdapCheck` also accepts an injectable request transport so tests can exercise RDAP status mapping deterministically without network access.

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Contracts and limitations

The package is pure Dart and runs wherever the Dart SDK runs with network access.

Availability answers come from live RDAP responses. Registries rate-limit, redact, or occasionally fail to answer; inconclusive responses surface as `RegisteredStatus.unknown` rather than as a guess. Treat the result as a point-in-time signal, not a reservation — a domain reported available can be registered by someone else seconds later.

Domain splitting recognizes the common multi-label public suffixes listed in the capability map. It does not embed the complete Public Suffix List; for an unknown multi-label suffix, the final label is treated as the TLD. Input that does not sanitize to a valid dotted hostname is rejected instead of being guessed. Internationalized names must already be punycode-encoded; Unicode-to-ASCII conversion is outside this package.

Unit tests use a fake RDAP transport and do not require network access. Live network access is exercised by the example and by production use of the default `RdapCheck` transport.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

The workflow does not measure coverage, test the lower Dart SDK bound, or run matrix builds across operating systems.

See [Dart CI](https://github.com/syrokomskyi/domain_available/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/domain_available/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/domain_available/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/domain_available/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/domain_available/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/domain_available/master/images/warpgogol-mark.png) open engineering
