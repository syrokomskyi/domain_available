import 'package:domain_available/domain_available.dart';
import 'package:test/test.dart';

void main() {
  group('CheckedDomain equality', () {
    test('equal only when all identity fields match', () {
      const a = CheckedDomain(
        'example',
        'com',
        registeredStatus: RegisteredStatus.taken,
      );
      const same = CheckedDomain(
        'example',
        'com',
        registeredStatus: RegisteredStatus.taken,
      );
      const differentName = CheckedDomain(
        'other',
        'com',
        registeredStatus: RegisteredStatus.taken,
      );
      const differentTld = CheckedDomain(
        'example',
        'org',
        registeredStatus: RegisteredStatus.taken,
      );
      const differentStatus = CheckedDomain(
        'example',
        'com',
        registeredStatus: RegisteredStatus.available,
      );

      expect(a, same);
      expect(a.hashCode, same.hashCode);
      expect(a, isNot(differentName));
      expect(a, isNot(differentTld));
      expect(a, isNot(differentStatus));
    });

    test('compareTo is zero only for equal values', () {
      const a = CheckedDomain(
        'example',
        'com',
        registeredStatus: RegisteredStatus.taken,
      );
      const same = CheckedDomain(
        'example',
        'com',
        registeredStatus: RegisteredStatus.taken,
      );
      const other = CheckedDomain(
        'other',
        'com',
        registeredStatus: RegisteredStatus.taken,
      );

      expect(a.compareTo(same), 0);
      expect(a.compareTo(other), isNot(0));
    });
  });
}
