# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

## 1.1.1

### Fixed

- Restored the documented bare second-level-name workflow for `DomainAvailable` with `RdapCheck`: a valid name such as `example` is now checked across the requested TLD set instead of being rejected as unsplittable, while full domains still pin their own TLD.

## 1.1.0

### Changed

- Raised the minimum Dart SDK constraint to `>=3.5.0 <4.0.0` for the current runtime dependency line.
- Updated development dependency constraints: `test` `^1.34.0`.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Replaced the defunct undocumented `Instant Domain Search` scraper with the documented RDAP standard (RFC 7482) checker `RdapCheck`. The scraper API had changed its response format and silently stopped returning results.

### Fixed

- Restored domain validation, sanitization, value equality, and deterministic RDAP checker tests.
- Known multi-label public suffixes are now split by longest match.
- Invalid or non-dotted hosts no longer sanitize into misleading domains.

## 0.1.5

### Docs

- Added the webduet.de link and refreshed the Fresher badge.

### CI/Infra

- Upgraded dependencies.

## 0.1.4

### Docs

- Updated shields, cover art, and the example README.

### CI/Infra

- Stabilized CI test execution and narrowed analysis exclusions.

## 0.1.3

### Docs

- Iterated on README presentation, badges, curated links, and contribution guidance.

### CI/Infra

- Added GitHub CI, documented semver compatibility, and upgraded dependencies.

## 0.1.2

### Docs

- Updated README.

## 0.1.1

### Docs

- Updated README.

### CI/Infra

- Upgraded dependencies.

## 0.1.0

### Added

- Initial release.
