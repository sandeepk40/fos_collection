import "package:config/config.dart";
import "package:uuid/uuid.dart";

abstract class SSOAuthRepository {
  Future<Uri> launchURL();
}

class SSOAuthRepositoryImpl implements SSOAuthRepository {
  late Config _config;

  SSOAuthRepositoryImpl() {
    _config = Config.manager;
  }

  @override
  Future<Uri> launchURL() async {
    var uuid = Uuid();
    final String clientId = _config.getStringConfig(key: ConfigKeys.clientId);
    final String redirectUri =
        _config.getStringConfig(key: ConfigKeys.loginRedirectUri);
    final String state = _config.getStringConfig(key: ConfigKeys.loginState);
    final String nonce = uuid.v4();
    final String url =
        _config.getStringConfig(key: ConfigKeys.apigeeUatHostName);
    final String endpoint =
        _config.getStringConfig(key: ConfigKeys.apigeeEndPoint);

    final ssoUrl = Uri.https(
      url,
      endpoint,
      {
        "client_id": clientId,
        "redirect_uri": redirectUri,
        "response_type": "code",
        "state": state,
        "scope": "openid+profile+offline_access",
        "nonce": nonce,
      },
    );

    return ssoUrl;
  }
}
