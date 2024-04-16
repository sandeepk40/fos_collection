import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/quick_links/data/repository_impl/sso_repository_manager_impl.dart";
import "package:fos_collection/features/quick_links/presentation/bloc/quick_links_bloc.dart";
import "package:fos_collection/features/quick_links/presentation/ui/quick_links_screen.dart";
import "package:fos_collection/features/quick_links/presentation/widget/quick_links_item_widget.dart";
import "package:fos_collection/features/quick_links/quick_links_widget_keys.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockSSORepository extends Mock implements SSOAuthRepository {}

class MockUrlLanucher extends Mock implements URLLauncherHelper {}

void main() {
  late MockNavigatorObserver mockNavigatorObserver;
  late MockSSORepository mockSSORepository;
  late MockUrlLanucher mockUrlLanucher;
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    mockUrlLanucher = MockUrlLanucher();
    mockSSORepository = MockSSORepository();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets("on tap of quick link item widget", (WidgetTester tester) async {
    final QuickLinksBloc quickLinksBloc = QuickLinksBloc(
        ssoAuthRepository: mockSSORepository,
        urlLauncherHelper: mockUrlLanucher);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<QuickLinksBloc>(
        create: (_) => quickLinksBloc,
        child: QuickLinksScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(QuickLinksWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);

    final backIcon = find.byIcon(FOSIcons.back_icon);
    expect(backIcon, findsOneWidget);
    await tester.tap(backIcon);
    await tester.pumpAndSettle();

    expect(find.byType(QuickLinksItemWidget), findsWidgets);

    final ssoItem = find.byIcon(FOSIcons.up_arrow_right).at(0);
    await tester.tap(ssoItem);
    await tester.pumpAndSettle();

    final ymsItem = find.byIcon(FOSIcons.up_arrow_right).at(1);
    await tester.tap(ymsItem);
    await tester.pumpAndSettle();
  });
}
