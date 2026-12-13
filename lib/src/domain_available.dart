import 'base_domain_available.dart';
import 'checkers/rdap_check.dart';

/// A domain available checker.
class DomainAvailable extends BaseDomainAvailable {
  const DomainAvailable(
    super.name, {
    super.checker = const RdapCheck(),
  });
}
