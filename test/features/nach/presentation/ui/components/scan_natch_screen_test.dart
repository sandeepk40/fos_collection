import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/nach/presentation/bloc/scan_natch_bloc.dart";
import "package:fos_collection/features/nach/presentation/ui/scan_nach_screen.dart";

void main() {
  late ScanNatchBloc scanNatchBloc;
  setUp(() => {
        scanNatchBloc = ScanNatchBloc(),
      });

  group("Scan Natch Screen test", () {
    // test("Natch form upload test", () async {
    //   // expect(Counter().value, 0);
    //   scanNatchBloc.add(ScanNatchUploadNachEvent([]));
    //   expect(0, 0);
    // });
    //
    // testWidgets("Natch form upload test", (tester) async {
    //   // Test code goes here.
    //   await tester.pumpWidget(ScanNatchView());
    //   final uploadNachForm = find.text("Upload NACH form");
    //   final nachForm = find.text("NACH Form");
    //   final uploadBankStatementCancelledCheque =
    //       find.text("Upload Bank Statement/Cancelled Cheque");
    //   final bankStatementCancelledCheque =
    //       find.text("Bank Statement/Cancelled Cheque");
    //   final proceed = find.text("Proceed");
    //
    //   // Use the `findsOneWidget` matcher provided by flutter_test to verify
    //   // that the Text widgets appear exactly once in the widget tree.
    //   expect(uploadNachForm, findsOneWidget);
    //   expect(nachForm, findsOneWidget);
    //   expect(uploadBankStatementCancelledCheque, findsOneWidget);
    //   expect(bankStatementCancelledCheque, findsOneWidget);
    //   expect(proceed, findsOneWidget);
    // });
  });
}
