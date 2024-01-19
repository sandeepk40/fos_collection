import "package:dls/assets/app_asset.dart";
import "package:flutter/foundation.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";

void main() {
  group("RecordPtpDataState", () {
    test("copyWith should create a new instance with updated values", () {
      // Arrange
      final originalState = RecordPtpDataState(
        ptpMomState: RecordPtpStateStatus.initial,
        recordPtpEntity: RecordPtpEntity(),
        fieldError: PtpMomFieldError(),
        showLoader: false,
        showMessage: "Hello",
        recordPtpMomAlert: RecordPtpAlert(
            image: AppAsset.document_failed,
            title: kPtpFailure,
            description: kPtpFailure),
        collectPaymentScreenNavigation: true,
        isUnDepositedPayments: true,
        unDepositedPaymentsErrMsg: "Error",
        stateCounter: 42,
        restriction: [RestrictionType.autoTimeZone, RestrictionType.gps],
        key: UniqueKey(),
      );

      // Act
      final updatedState = originalState.copyWith(
        ptpMomState: RecordPtpStateStatus.loading,
        showLoader: true,
        showMessage: "Updated",
        collectPaymentScreenNavigation: false,
        isUnDepositedPayments: false,
        unDepositedPaymentsErrMsg: "Some thing wrong",
        stateCounter: 99,
        restriction: [RestrictionType.network],
        key: UniqueKey(),
      );

      // Assert
      expect(updatedState.ptpMomState, equals(RecordPtpStateStatus.loading));
      expect(updatedState.showLoader, equals(true));
      expect(updatedState.showMessage, equals("Updated"));
      expect(updatedState.collectPaymentScreenNavigation, equals(false));
      expect(updatedState.isUnDepositedPayments, equals(false));
      expect(updatedState.unDepositedPaymentsErrMsg, equals("Some thing wrong"));
      expect(updatedState.stateCounter, equals(99));
      expect(updatedState.restriction, equals([RestrictionType.network]));
      expect(updatedState.key, isNot(equals(originalState.key)));
    });

    test("copyWith should handle null values correctly", () {
      // Arrange
      final originalState = RecordPtpDataState();

      // Act
      final updatedState = originalState.copyWith(
        ptpMomState: RecordPtpStateStatus.updateField,
        recordPtpEntity: RecordPtpEntity(),
        fieldError: PtpMomFieldError(),
        showLoader: true,
        showMessage: null,
        recordPtpMomAlert: RecordPtpAlert(
            image: AppAsset.document_failed,
            title: kPtpFailure,
            description: kPtpFailure),
        collectPaymentScreenNavigation: true,
        isUnDepositedPayments: false,
        unDepositedPaymentsErrMsg: "Error",
        restriction: null,
        key: UniqueKey(),
      );

      // Assert
      expect(updatedState.ptpMomState, equals(RecordPtpStateStatus.updateField));
      expect(updatedState.showLoader, equals(true));
      expect(updatedState.showMessage, isNull);
      expect(updatedState.restriction, isNull);
      expect(updatedState.key, isNot(equals(originalState.key)));
    });

    test("props should reflect equality correctly", () {
      // Arrange
      final state1 = RecordPtpDataState(
        ptpMomState: RecordPtpStateStatus.loading,
        recordPtpEntity: RecordPtpEntity(),
      );
      final state2 = RecordPtpDataState(
        ptpMomState: RecordPtpStateStatus.loading,
        recordPtpEntity: RecordPtpEntity(),
      );

      // Act & Assert
      expect(state1.props, equals(state2.props));
      expect(state1, equals(state2));
    });

  });
}
