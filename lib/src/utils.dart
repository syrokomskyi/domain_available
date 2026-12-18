import 'utils_ext.dart';

/// Multi-label public suffixes commonly used across the domain products.
///
/// This is intentionally not a complete public-suffix database. Unknown
/// multi-label suffixes fall back to the final label in [splitNameTldDomain].
const Set<String> _knownMultiLabelPublicSuffixes = <String>{
  'co.in',
  'co.nz',
  'co.uk',
  'com.au',
  'com.mx',
};

final RegExp _hostnameLabelPattern = RegExp(
  r'^[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?$',
);

/// Whether [uriOrDomain] is a syntactically valid bare domain or a
/// scheme-qualified host without extra URI parts. One trailing root dot is
/// accepted. Internationalized names must already be punycode-encoded.
/// Has as extension. See [UtilsDomainStringExt].
bool isValidDomain(String uriOrDomain) {
  final uri = _preSanitizeDomain(uriOrDomain);
  if (uri == null ||
      uri.host.isEmpty ||
      uri.userInfo.isNotEmpty ||
      !(uri.path.isEmpty || uri.path == '/') ||
      uri.hasQuery ||
      uri.hasPort ||
      uri.hasFragment) {
    return false;
  }

  return _isValidHostname(uri.host);
}

/// Returns a valid lower-case domain or an empty string.
/// One leading `www.` label and one trailing root dot are removed.
/// Has as extension. See [UtilsDomainStringExt].
String sanitizeDomain(String uriOrDomain) {
  final host = _preSanitizeDomain(uriOrDomain)?.host;
  if (host == null) {
    return '';
  }

  var domain = host;
  if (domain.startsWith('www.')) {
    domain = domain.substring('www.'.length);
  }
  if (domain.endsWith('.')) {
    domain = domain.substring(0, domain.length - 1);
  }

  return _isValidHostname(domain) ? domain : '';
}

Uri? _preSanitizeDomain(String uriOrDomain) {
  var p = uriOrDomain.trim();
  if (p.isEmpty) {
    return null;
  }

  if (!p.contains('://')) {
    p = 'https://$p';
  }

  return Uri.tryParse(p);
}

bool _isValidHostname(String host) {
  var h = host;
  if (h.endsWith('.')) {
    h = h.substring(0, h.length - 1);
  }

  if (h.isEmpty || h.length > 253 || !h.contains('.')) {
    return false;
  }

  return h.split('.').every(_hostnameLabelPattern.hasMatch);
}

/// Split domain by name and TLD.
///
/// A valid single-label input is treated as a bare second-level name with an
/// empty TLD. Known multi-label public suffixes are matched longest-first.
/// Unknown multi-label suffixes fall back to the final label; this helper does
/// not embed the complete Public Suffix List.
/// Has as extension. See [UtilsDomainStringExt].
(String name, String tld) splitNameTldDomain(String domain) {
  final bareName = domain.trim().toLowerCase();
  if (!bareName.contains('.') && _hostnameLabelPattern.hasMatch(bareName)) {
    return (bareName, '');
  }

  final sanitized = domain.sanitizeDomain;
  if (sanitized.isEmpty) {
    return ('', '');
  }

  final splitted = sanitized.split('.');
  if (splitted.length == 2) {
    return (splitted.first, splitted.last);
  }

  final lastTwo = '${splitted[splitted.length - 2]}.${splitted.last}';
  if (_knownMultiLabelPublicSuffixes.contains(lastTwo) &&
      splitted.length >= 3) {
    return (splitted[splitted.length - 3], lastTwo);
  }

  return (splitted[splitted.length - 2], splitted.last);
}
