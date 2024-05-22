import "dart:async";
import "dart:io";

import "package:equatable/equatable.dart";
import "package:external_app_launcher/external_app_launcher.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:url_launcher/url_launcher.dart";
import "../../data/repository_impl/sso_repository_manager_impl.dart";
import "../constants/quick_links_contants.dart";

part "quick_links_event.dart";
part "quick_links_state.dart";

class QuickLinksBloc extends Bloc<QuickLinksEvent, QuickLinksState> {
  SSOAuthRepository _ssoAuthRepository;
  URLLauncherHelper _urlLauncherHelper;
  QuickLinksBloc(
      {required SSOAuthRepository ssoAuthRepository,
      required URLLauncherHelper urlLauncherHelper})
      : _ssoAuthRepository = ssoAuthRepository,
        _urlLauncherHelper = urlLauncherHelper,
        super(QuickLinksInitial()) {
    on<NavigateToSSO>(_onNavigateToSSO);
    on<NavigateToYMS>(_onNavigateToYMS);
  }
  FutureOr<void> _onNavigateToSSO(
      QuickLinksEvent event, Emitter<QuickLinksState> emit) async {
    final launchURL = await _ssoAuthRepository.launchURL();
    if (await _urlLauncherHelper.canLaunchUri(launchURL)) {
      await _urlLauncherHelper.launchUri(launchURL,
          mode: LaunchMode.externalApplication);
    } else {}
  }

  FutureOr<void> _onNavigateToYMS(
      NavigateToYMS event, Emitter<QuickLinksState> emit) async {
    if (Platform.isAndroid) {
      bool isAppInstalled = await LaunchApp.isAppInstalled(
        androidPackageName: QuickLinksConstants.kYMSAndroidandroidPackageName,
        iosUrlScheme: "",
      );
      if (isAppInstalled) {
        await LaunchApp.openApp(
            androidPackageName:
                QuickLinksConstants.kYMSAndroidandroidPackageName);
      } else {
        _urlLauncherHelper.launchUri(Uri.parse(QuickLinksConstants.kYMSUrl));
      }
    } else {
      _urlLauncherHelper.launchUri(Uri.parse(QuickLinksConstants.kYMSIOSUrl));
    }
  }
}
