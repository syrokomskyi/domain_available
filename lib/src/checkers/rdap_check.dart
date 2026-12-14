import 'package:http/http.dart';

import '../base_domain_checker.dart';
import '../checked_domain.dart';
import '../default_tlds.dart';
import '../list_checked_domain_ext.dart';
import '../registered_status.dart';
import '../utils_ext.dart';

/// Performs one RDAP HTTP request.
typedef RdapRequest = Future<Response> Function(Uri uri);

Future<Response> _defaultRdapRequest(Uri uri) => get(uri);

/// Uses the documented RDAP standard (RFC 7482) via the [rdap.org](https://rdap.org)
/// bootstrap service that redirects to the authoritative registry for each TLD.
///
/// \see https://rdap.org
/// \see https://datatracker.ietf.org/doc/html/rfc7482
class RdapCheck extends BaseDomainChecker {
  const RdapCheck({
    this.request = _defaultRdapRequest,
  }) : super(
          'RDAP Check',
          doc: 'https://rdap.org',
        );

  /// The transport used for RDAP requests.
  ///
  /// Production code uses the default HTTP implementation; tests can inject a
  /// deterministic transport without performing network requests.
  final RdapRequest request;

  @override
  Future<List<CheckedDomain>> registeredStatus(
    String domainOrHisName, {
    Set<String> tlds = defaultTlds,
  }) async {
    final (String domainName, String domainTld) =
        domainOrHisName.splitNameTldDomain;
    if (domainName.isEmpty && domainTld.isEmpty) {
      throw ArgumentError('Unable to split domain: `$domainOrHisName`.');
    }

    return _check(
      domainName,
      tlds: domainTld.isEmpty ? tlds : {domainTld},
    );
  }

  Future<List<CheckedDomain>> _check(
    String name, {
    required Set<String> tlds,
  }) async =>
      (await Future.wait(tlds.map((tld) => _checkOne(name, tld))))
          .mergedByRegisteredStatus;

  /// A registered domain answers `200`, an available one `404` (RFC 7482).
  /// Any other response or a network error means [RegisteredStatus.unknown].
  Future<CheckedDomain> _checkOne(String name, String tld) async {
    final uri = Uri.https('rdap.org', '/domain/$name.$tld');

    int? statusCode;
    try {
      statusCode = (await request(uri)).statusCode;
    } catch (_) {
      // no-op: the status is unknown
    }

    return CheckedDomain(
      name,
      tld,
      registeredStatus: switch (statusCode) {
        200 => RegisteredStatus.taken,
        404 => RegisteredStatus.available,
        _ => RegisteredStatus.unknown,
      },
    );
  }
}
