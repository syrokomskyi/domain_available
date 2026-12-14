import 'package:domain_available/domain_available.dart';
import 'package:http/http.dart';
import 'package:test/test.dart';

void main() async {
  group('registeredStatus', () {
    test('maps a 200 RDAP response to taken', () async {
      final requested = <Uri>[];
      final checker = DomainAvailable(
        'openai.com',
        checker: RdapCheck(
          request: (uri) async {
            requested.add(uri);
            return Response('', 200);
          },
        ),
      );

      final r = await checker.firstRegisteredStatus();

      expect(
        r,
        equals(const CheckedDomain(
          'openai',
          'com',
          registeredStatus: RegisteredStatus.taken,
        )),
      );
      expect(requested, [Uri.https('rdap.org', '/domain/openai.com')]);
    });

    test('maps a 404 RDAP response to available', () async {
      final checker = DomainAvailable(
        'mykind456932notregistered0941527.org',
        checker: RdapCheck(request: (uri) async => Response('', 404)),
      );

      final r = await checker.firstRegisteredStatus();

      expect(
        r,
        equals(const CheckedDomain(
          'mykind456932notregistered0941527',
          'org',
          registeredStatus: RegisteredStatus.available,
        )),
      );
    });

    test('maps other responses and transport errors to unknown', () async {
      final serverError = DomainAvailable(
        'example.com',
        checker: RdapCheck(request: (uri) async => Response('', 500)),
      );
      final transportError = DomainAvailable(
        'example.com',
        checker: RdapCheck(request: (uri) async => throw StateError('offline')),
      );

      expect((await serverError.firstRegisteredStatus()).registeredStatus,
          RegisteredStatus.unknown);
      expect((await transportError.firstRegisteredStatus()).registeredStatus,
          RegisteredStatus.unknown);
    });

    test('checks a known multi-label suffix as the registrable domain',
        () async {
      final requested = <Uri>[];
      final checker = DomainAvailable(
        'openai.com.au',
        checker: RdapCheck(
          request: (uri) async {
            requested.add(uri);
            return Response('', 200);
          },
        ),
      );

      final r = await checker.firstRegisteredStatus();

      expect(r.domain, 'openai.com.au');
      expect(r.name, 'openai');
      expect(r.tld, 'com.au');
      expect(requested, [Uri.https('rdap.org', '/domain/openai.com.au')]);
    });

    test('rejects an empty TLD set', () async {
      final checker = DomainAvailable(
        'example.com',
        checker: RdapCheck(request: (uri) async => Response('', 200)),
      );

      expect(
        () => checker.registeredStatus(tlds: const <String>{}),
        throwsArgumentError,
      );
    });
  });
}
