import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/nach/presentation/bloc/scan_natch_bloc.dart";
import "package:fos_collection/features/nach/presentation/ui/scan_nach_screen.dart";

void main() {
  late ScanNatchBloc scanNatchBloc;
  setUp(() => {
        scanNatchBloc = ScanNatchBloc(),
    
      });

  group('Scan Natch Bloc test', () {

    test('Natch form upload test', () async {
      // expect(Counter().value, 0);
      scanNatchBloc.add(ScanNatchUploadNachEvent([]));
      expect(0, 0);

    });

    testWidgets('MyWidget has a title and message', (tester) async {
      // Test code goes here.
      await tester.pumpWidget(const ScanNatchScreen());
    });

  });
}
