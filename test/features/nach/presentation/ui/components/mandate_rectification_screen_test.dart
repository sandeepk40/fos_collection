import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/nach/presentation/bloc/mandate_rectification_bloc.dart";
import "package:fos_collection/features/nach/presentation/ui/mandate_rectification_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late MockNavigatorObserver mockNavigatorObserver;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets("Mandate Rectification Screen with Data",
      (WidgetTester tester) async {
    final MandateRectificationBloc mandateRectificationBloc =
        MandateRectificationBloc();

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<MandateRectificationBloc>(
        create: (_) =>
            mandateRectificationBloc..add(MandateRectificationInitialEvent()),
        child: MandateRectificationScreen(
          borrowerCoBorrowersMap: {},
          listContactNumber: [],
          listContactAddresses: [],
          hpaNumber: "123",
          isIndividual: true,
          installmentAmount: 12,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(MandateRectificationView), findsWidgets);
  });

  testWidgets("Mandate Rectification Screen on card select",
      (WidgetTester tester) async {
    final MandateRectificationBloc mandateRectificationBloc =
        MandateRectificationBloc();

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<MandateRectificationBloc>(
        create: (_) =>
            mandateRectificationBloc..add(MandateRectificationInitialEvent()),
        child: MandateRectificationScreen(
          borrowerCoBorrowersMap: {},
          listContactNumber: [],
          listContactAddresses: [],
          hpaNumber: "123",
          isIndividual: true,
          installmentAmount: 12,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final proceedButton = find.byType(OutlinedButtonWidget).first;
    expect(proceedButton, findsOneWidget);
    await tester.tap(proceedButton);
  });
}
