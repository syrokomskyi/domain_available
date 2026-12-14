# Changelog

All notable changes to the project `DomainAvailable` will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## Unreleased

- Restored domain validation, sanitization, value equality, and deterministic RDAP checker tests. Known multi-label public suffixes are split by longest match; invalid or non-dotted hosts no longer sanitize into misleading domains.
- Replaced the defunct undocumented `Instant Domain Search` scraper with the documented [RDAP](https://rdap.org) standard (RFC 7482) checker `RdapCheck`. The scraper API changed its response format and silently stopped returning results, which broke the package.

## 0.1.5

- Provided a link to [webduet.de](https://webduet.de "The Modern Planet-Scale Site for Your Ambitions") into `README`.
- Enhanced [Fresher's badge](https://github.com/signmotion/fresher).
- Upgraded dependencies.

## 0.1.4

- Changed the style for shields in `README`.
- Added a link to [Awesome Flutter](https://github.com/Solido/awesome-flutter) in `example/README`.
- Stabilized CI for tests.
- Excluded some folders from the analysis.
- Updated cover.

## 0.1.3

- Enhanced `README`: added an opening speech in Welcome section, What's New section, shorted sentences, added a link to [CodeTriangle](https://codetriage.com), added a quality code badge, replaced badges with supported platforms to <https://badgen.net/pub>, updated a curated list, provided emojis to some sections, etc.
- Added CI for GitHub.
- Added note to `pubspec.yaml` about version: compatible with <https://semver.org>.
- Upgraded dependencies.

## 0.1.2

- Update `README`.

## 0.1.1

- Updated `README`.
- Upgraded dependencies.

## 0.1.0

- Initial release.
