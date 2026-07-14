import 'package:url_launcher/url_launcher.dart';

import 'auth_api_service.dart';

class OAuthService {
  static final Uri googleAuthorizationUri = Uri.parse(
    '${AuthApiService.baseUrl}/oauth2/authorization/google',
  );

  Future<void> startGoogleOAuth() async {
    final launched = await launchUrl(
      googleAuthorizationUri,
      mode: LaunchMode.platformDefault,
      webOnlyWindowName: '_self',
    );
    if (!launched) {
      throw const OAuthLaunchException('Unable to open Google sign-in');
    }
  }
}

class OAuthLaunchException implements Exception {
  final String message;

  const OAuthLaunchException(this.message);

  @override
  String toString() => message;
}
