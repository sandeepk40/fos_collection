import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/view_soa_screen.dart";
import "package:fos_collection/features/common/soa/component/bloc/soa_bloc.dart";
import "package:fos_collection/features/common/soa/component/widget/soa_widget.dart";
import "package:fos_collection/features/common/soa/domain/repositories/soa_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:plugin_platform_interface/plugin_platform_interface.dart";
import "package:webview_flutter/webview_flutter.dart";
import "package:webview_flutter_platform_interface/src/platform_navigation_delegate.dart";
import "package:webview_flutter_platform_interface/src/platform_webview_controller.dart";
import "package:webview_flutter_platform_interface/src/platform_webview_cookie_manager.dart";
import "package:webview_flutter_platform_interface/src/platform_webview_widget.dart";

import "../../../../common/testable_widget_wrapper.dart";

class MockSOARepository extends Mock implements SOARepository {}

void main() {
  final String contractNo = "124355";
  final String empCode = "434";
  late MockSOARepository mockSOARepository;

  setUp(() {
    mockSOARepository = MockSOARepository();
  });

  /*
  testWidgets("View SOA Screen", (WidgetTester tester) async {
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<SOABloc>(
          create: (_) => SOABloc(soaRepository: mockSOARepository),
          child: ViewSOAScreen(
            empCode: empCode,
            contractNo: contractNo,
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(SOAWidget), findsOneWidget);
  });

  testWidgets("View SOA Screen on back pressed", (WidgetTester tester) async {
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<SOABloc>(
          create: (_) => SOABloc(soaRepository: mockSOARepository),
          child: ViewSOAScreen(
            empCode: empCode,
            contractNo: contractNo,
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(SOAWidget), findsOneWidget);
    await tester.tap(find.byIcon(FOSIcons.back_icon));
  });*/
}
