import 'package:http/http.dart';

import '../base_domain_checker.dart';
import '../checked_domain.dart';
import '../default_tlds.dart';
import '../list_checked_domain_ext.dart';
import '../registered_status.dart';
import '../utils_ext.dart';

/// Uses the documented RDAP standard (RFC 7482) via the [rdap.org](https://rdap.org)
/// bootstrap service that redirects to the authoritative registry for each TLD.
///
/// \see https://rdap.org
/// \see https://datatracker.ietf.org/doc/html/rfc7482
class RdapCheck extends BaseDomainChecker {
  const RdapCheck()
      : super(
          'RDAP Check',
          doc: 'https://rdap.org',
        );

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

  static Future<List<CheckedDomain>> _check(
    String name, {
    required Set<String> tlds,
  }) async =>
      (await Future.wait(tlds.map((tld) => _checkOne(name, tld))))
          .mergedByRegisteredStatus;

  /// A registered domain answers `200`, an available one `404` (RFC 7482).
  /// Any other response or a network error means [RegisteredStatus.unknown].
  static Future<CheckedDomain> _checkOne(String name, String tld) async {
    final uri = Uri.https('rdap.org', '/domain/$name.$tld');

    int? statusCode;
    try {
      statusCode = (await get(uri)).statusCode;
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
