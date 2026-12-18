import 'package:domain_available/domain_available.dart';
import 'package:test/test.dart';

void main() async {
  group('isValidDomain', () {
    test('accepts bare and scheme-qualified domains', () async {
      expect('mydomain.com'.isValidDomain, isTrue);
      expect('https://mydomain.com'.isValidDomain, isTrue);
      expect('https://mydomain.com/'.isValidDomain, isTrue);
      expect('http://sub.mydomain.com'.isValidDomain, isTrue);
      expect('https://WWW.EXAMPLE.COM/'.isValidDomain, isTrue);
    });

    test('rejects non-bare URI parts', () async {
      expect('https://mydomain.com/path'.isValidDomain, isFalse);
      expect('https://mydomain.com?x=1'.isValidDomain, isFalse);
      expect('https://mydomain.com#section'.isValidDomain, isFalse);
      expect('https://mydomain.com:8443'.isValidDomain, isFalse);
      expect('https://user:pass@mydomain.com'.isValidDomain, isFalse);
    });

    test('rejects malformed host names', () async {
      expect('exa_mple.com'.isValidDomain, isFalse);
      expect('-example.com'.isValidDomain, isFalse);
      expect('example-.com'.isValidDomain, isFalse);
      expect('example..com'.isValidDomain, isFalse);
      expect('localhost'.isValidDomain, isFalse);
      expect('not a domain'.isValidDomain, isFalse);
      expect(''.isValidDomain, isFalse);
    });
  });

  group('sanitizeDomain', () {
    test('sanitizing from string', () async {
      const r = 'mydomain.com';
      expect('https://mydomain.com'.sanitizeDomain, r);
      expect('http://mydomain.com/'.sanitizeDomain, r);
      expect('https://www.mydomain.com/'.sanitizeDomain, r);
      expect('https://www.mydomain.com/path/to.html'.sanitizeDomain, r);
    });

    test('removes only a leading www label', () async {
      expect('www.example.com'.sanitizeDomain, 'example.com');
      expect('mywww.example.com'.sanitizeDomain, 'mywww.example.com');
      expect('awww.example.com'.sanitizeDomain, 'awww.example.com');
    });

    test('canonicalizes case and one trailing root dot', () async {
      expect('HTTPS://WWW.EXAMPLE.COM/'.sanitizeDomain, 'example.com');
      expect('example.com.'.sanitizeDomain, 'example.com');
    });

    test('returns empty for invalid or non-dotted hosts', () async {
      expect('http://localhost/x.y'.sanitizeDomain, isEmpty);
      expect('a/b.com'.sanitizeDomain, isEmpty);
      expect('exa_mple.com'.sanitizeDomain, isEmpty);
    });
  });

  group('splitNameTldDomain', () {
    test('splitting by name and TLD from string', () async {
      const r = ('mydomain', 'com');
      expect('mydomain.com'.splitNameTldDomain, r);
      expect('https://mydomain.com'.splitNameTldDomain, r);
      expect('www.mydomain.com'.splitNameTldDomain, r);
      expect('www.sub.mydomain.com'.splitNameTldDomain, r);
      expect('https://www.mydomain.com/path/to.html'.splitNameTldDomain, r);
    });

    test('splits known multi-label public suffixes by longest match', () async {
      expect('openai.com.au'.splitNameTldDomain, ('openai', 'com.au'));
      expect('sub.openai.com.au'.splitNameTldDomain, ('openai', 'com.au'));
      expect('example.co.uk'.splitNameTldDomain, ('example', 'co.uk'));
      expect('example.co.in'.splitNameTldDomain, ('example', 'co.in'));
      expect('example.co.nz'.splitNameTldDomain, ('example', 'co.nz'));
      expect('example.com.mx'.splitNameTldDomain, ('example', 'com.mx'));
    });

    test('splits a bare second-level name with an empty TLD', () async {
      expect('mydomain'.splitNameTldDomain, ('mydomain', ''));
      expect('MYDOMAIN'.splitNameTldDomain, ('mydomain', ''));
      expect('not a domain'.splitNameTldDomain, ('', ''));
      expect('exa_mple'.splitNameTldDomain, ('', ''));
    });

    test('keeps the final-label fallback for unknown suffixes', () async {
      expect('example.org.uk'.splitNameTldDomain, ('org', 'uk'));
    });
  });
}
