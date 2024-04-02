/*import 'package:dls/bloc/scan_natch_bloc.dart';
import 'package:dls/widgets/scan_nach_screen.dart';*/
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import "package:fos_collection/features/nach/presentation/bloc/scan_natch_bloc.dart";
import "package:fos_collection/features/nach/presentation/ui/scan_nach_screen.dart";
import "package:image_picker/image_picker.dart";
import "package:mocktail/mocktail.dart";
/*import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';*/

//@GenerateMocks([ScanNatchBloc])
void main() {
  var scanNatchBloc;
  var xFile = XFile("test/resources/test_image.png");
  setUp(() {
    scanNatchBloc= ScanNatchBloc();


  });
  testWidgets('ScanNatchScreen renders correctly initially',
          (WidgetTester tester) async {
        final mockBloc = scanNatchBloc;
        when(mockBloc.state).thenReturn(ScanNatchState());

        await tester.pumpWidget(
          BlocProvider<ScanNatchBloc>(
            create: (context) => mockBloc,
            child: const ScanNatchScreen(),
          ),
        );

        // Assert title
        expect(find.text('scanNach'), findsOneWidget);

        // Assert button disabled initially (no images uploaded)
        final filledButton = find.widgetWithText(FilledButtonWidget, 'proceed');
        expect(filledButton, findsOneWidget);
        expect((filledButton.evaluate() as ElevatedButton).enabled, false);
      });

  testWidgets('ScanNatchScreen: proceed button enabled on image selection',
          (WidgetTester tester) async {
        final mockBloc = scanNatchBloc;
        when(mockBloc.state).thenReturn(ScanNatchState(
          selectedNachFormFile: [xFile],
          selectedBankStatementFile: [xFile],
        ));

        await tester.pumpWidget(
          BlocProvider<ScanNatchBloc>(
            create: (context) => mockBloc,
            child: const ScanNatchScreen(),
          ),
        );

        // Assert button enabled
        final filledButton = find.widgetWithText(FilledButtonWidget, 'proceed');
        expect(filledButton, findsOneWidget);
        expect((filledButton.evaluate() as ElevatedButton).enabled, true);
      });
}
