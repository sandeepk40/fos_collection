import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/quick_links/data/repository_impl/sso_repository_manager_impl.dart";
import "package:mocktail/mocktail.dart";

class MockSSORepository extends Mock implements SSOAuthRepository {}

void main() {
  late MockSSORepository ssoAuthRepository;
  Uri uri = Uri.parse("https://www.google.com");
  setUpAll(() => {ssoAuthRepository = MockSSORepository()});

  group("SSO Repository", () {
    test("GET SSO URl", () async {
      when(() => ssoAuthRepository.launchURL())
          .thenAnswer((realInvocation) async {
        return uri;
      });
      final Uri actualUri = await ssoAuthRepository.launchURL();
      expect(actualUri, uri);
    });
  });
}
