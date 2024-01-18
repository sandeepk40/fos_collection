import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:image_picker/image_picker.dart";
import "package:mocktail/mocktail.dart";

class MockAccountDetailsRequestModel extends Mock
    implements AccountDetailsRequestModel {}

class MockAllocatedAccountDataEntity extends Mock
    implements AllocatedAccountDataEntity {}

class MockDispositionDataOfflineModelEntity extends Mock
    implements DispositionDataOfflineModelEntity {}

class MockSubDispositionDataOfflineModelEntity extends Mock
    implements SubDispositionDataOfflineModelEntity {}

class MockConfigurationsDataCommonEntity extends Mock
    implements ConfigurationsDataCommonEntity {}

class MockXFile extends Mock implements XFile {}

void main() {
  group("RecordPtpBloc Events", () {
    test("RecordPtpMasterDataEvent should have correct props", () {
      // Arrange
      final event1 = RecordPtpMasterDataEvent();
      final event2 = RecordPtpMasterDataEvent();

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });

    test("RecordPtpHpaSearchEvent should have correct props", () {
      // Arrange
      final mockAccountDetailsRequestModel = MockAccountDetailsRequestModel();
      final event1 = RecordPtpHpaSearchEvent(
        accountDetailsRequestModel: mockAccountDetailsRequestModel,
      );
      final event2 = RecordPtpHpaSearchEvent(
        accountDetailsRequestModel: mockAccountDetailsRequestModel,
      );

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });

    test("GetAllocatedAccountEvent should have correct props", () {
      // Arrange
      final mockAllocatedAccountDataEntity = MockAllocatedAccountDataEntity();
      final event1 = GetAllocatedAccountEvent(
        allocatedAccountDataEntity: mockAllocatedAccountDataEntity,
        hpaNumber: "8172928",
        isSendPaymentLinkStatus: true,
        isCollectPaymentStatus: false,
        isAllocatedUser: true,
      );
      final event2 = GetAllocatedAccountEvent(
        allocatedAccountDataEntity: mockAllocatedAccountDataEntity,
        hpaNumber: "8172928",
        isSendPaymentLinkStatus: true,
        isCollectPaymentStatus: false,
        isAllocatedUser: true,
      );

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });

    test("RecordPtpFieldChangeEvent should have correct props", () {
      // Arrange
      final mockSelectField = RecordPtpFieldSelect.amount;
      final mockSelectDispositionEntity =
          MockDispositionDataOfflineModelEntity();
      final mockSelectSubDispositionEntity =
          MockSubDispositionDataOfflineModelEntity();
      final mockSelectPersonContactedEntity =
          MockConfigurationsDataCommonEntity();
      final mockSelectVehicleEntity = MockConfigurationsDataCommonEntity();
      final mockSelectProofOfVisitEntity = MockConfigurationsDataCommonEntity();
      final mockSelectedVehicleImages = [MockXFile()];
      final mockSelectedInsuranceClaimFormImages = [MockXFile()];
      final mockSelectedProofOfImages = [MockXFile()];
      final mockSelectedFIRImages = [MockXFile()];
      final mockSelectedDeathCertificateImages = [MockXFile()];
      final dateTime = DateTime.now();

      final event1 = RecordPtpFieldChangeEvent(
          selectField: mockSelectField,
          selectModeOfContact: "phone",
          selectDispositionEntity: mockSelectDispositionEntity,
          selectSubDispositionEntity: mockSelectSubDispositionEntity,
          selectPersonContactedEntity: mockSelectPersonContactedEntity,
          amount: 100.0,
          date: dateTime,
          time: "12:00 PM",
          selectedVehicleImages: mockSelectedVehicleImages,
          selectedInsuranceClaimFormImages:
              mockSelectedInsuranceClaimFormImages,
          selectedProofOfImages: mockSelectedProofOfImages,
          selectedFIRImages: mockSelectedFIRImages,
          selectedDeathCertificateImages: mockSelectedDeathCertificateImages,
          selectVehicleEntity: mockSelectVehicleEntity,
          selectProofOfVisitEntity: mockSelectProofOfVisitEntity);

      final event2 = RecordPtpFieldChangeEvent(
          selectField: mockSelectField,
          selectModeOfContact: "phone",
          selectDispositionEntity: mockSelectDispositionEntity,
          selectSubDispositionEntity: mockSelectSubDispositionEntity,
          selectPersonContactedEntity: mockSelectPersonContactedEntity,
          amount: 100.0,
          date: dateTime,
          time: "12:00 PM",
          selectedVehicleImages: mockSelectedVehicleImages,
          selectedInsuranceClaimFormImages:
              mockSelectedInsuranceClaimFormImages,
          selectedProofOfImages: mockSelectedProofOfImages,
          selectedFIRImages: mockSelectedFIRImages,
          selectedDeathCertificateImages: mockSelectedDeathCertificateImages,
          selectVehicleEntity: mockSelectVehicleEntity,
          selectProofOfVisitEntity: mockSelectProofOfVisitEntity);

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });

    test("RecordPtpFieldSubmitEvent should have correct props", () {
      // Arrange
      final event1 = RecordPtpFieldSubmitEvent();
      final event2 = RecordPtpFieldSubmitEvent();

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });

    test("RecordPtpGetLocationDetailsEvent should have correct props", () {
      // Arrange
      final event1 = RecordPtpGetLocationDetailsEvent();
      final event2 = RecordPtpGetLocationDetailsEvent();

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });

    test("RecordPtpCollectPaymentProceedEvent should have correct props", () {
      // Arrange
      final event1 = RecordPtpCollectPaymentProceedEvent();
      final event2 = RecordPtpCollectPaymentProceedEvent();

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });

    test("GetNetworkStatusEvent should have correct props", () {
      // Arrange
      final event1 = GetNetworkStatusEvent();
      final event2 = GetNetworkStatusEvent();

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });
  });
}
