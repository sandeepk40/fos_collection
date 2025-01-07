import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/payment/presentation/bloc/dynamic_qr_code_bloc.dart";

void main() {
  late DynamicQrCodeBloc dynamicQrCodeBloc;

  setUp(() => {dynamicQrCodeBloc = DynamicQrCodeBloc()});

  group("dynamic_qr_bloc testcase", () {
    test("should emit state with status loaded", () async {
      // Arrange
      // Act
      dynamicQrCodeBloc.add(DynamicQrCodeDataEvent(
          hpaNumber: "123", mobileNumber: "9876543210", amount: "12"));
      dynamicQrCodeBloc.state.copyWith();
      // Assert
      final expectedStates = [
        dynamicQrCodeBloc.state.copyWith(
            hpaNumber: "123",
            mobileNumber: "9876543210",
            amount: "12",
            dynamicQrCodeStatus: DynamicQrCodeStatus.loaded),
      ];
      expectLater(dynamicQrCodeBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
