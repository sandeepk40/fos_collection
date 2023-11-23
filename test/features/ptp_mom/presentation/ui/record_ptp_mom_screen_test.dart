import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_number_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/ptp_mom/domain/entities/hpa_number_enity.dart";
import "package:fos_collection/features/ptp_mom/presentation/bloc/record_ptp_mom_bloc.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/record_ptp_mom_screen.dart";
import "package:image_picker/image_picker.dart";
import 'package:mocktail/mocktail.dart' as mocktail;
import 'package:bloc_test/bloc_test.dart' as bloc_test;

class RecordPtpMomBlocMock
    extends bloc_test.MockBloc<RecordPtpMomEvent, RecordPtpMomState>
    implements RecordPtpMomBloc {}

void main() {
  // IntegrationTestWidgetsFlutterBinding.ensureInitialized(); // NEW

  Widget makeTestableWidget({Widget? child, required RecordPtpMomBloc bloc}) {
    return BlocProvider<RecordPtpMomBloc>(
      create: (context) => bloc,
      child: MaterialApp(home: child),
    );
  }

  setUp(() {});

  testWidgets("renders RecordPtpMomInitial State", (WidgetTester tester) async {
    final page = RecordPtpMomScreen();
    final bloc = RecordPtpMomBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(RecordPtpMomInitial());
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
    expect(
        find.byKey(const Key("k_CircularProgressIndicator")), findsOneWidget);
  });

  testWidgets("renders PtpMomFieldChangeState State",
      (WidgetTester tester) async {
    final page = RecordPtpMomScreen();
    final bloc = RecordPtpMomBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(PtpMomFieldChangeState(
            modeOfContact: [],
            personContactedEntities: [],
            dispositionEntities: [],
            subDispositionEntities: [],
            addressEntities: [],
            contactEntities: [],
            haveYouSeenVehicleOptions: [],
            vehicleWithEntities: [],
            selectedVehicleImages: [],
            proofOfVisitEntities: [],
            selectedProofOfImages: [],
            selectedInsuranceClaimFormImages: [],
            selectedFIRImages: [],
          ));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
    expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
    expect(find.byKey(const Key("k_ModeOfContactWidget")), findsNothing);
  });

  testWidgets("renders PtpMomFieldChangeState State with back popup",
      (WidgetTester tester) async {
    final page = RecordPtpMomScreen();
    final bloc = RecordPtpMomBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(PtpMomFieldChangeState(
            hpaNumberEntity: HpaNumberEntity(),
            modeOfContact: [],
            personContactedEntities: [],
            dispositionEntities: [],
            subDispositionEntities: [],
            addressEntities: [],
            contactEntities: [],
            haveYouSeenVehicleOptions: [],
            vehicleWithEntities: [],
            selectedVehicleImages: [],
            proofOfVisitEntities: [],
            selectedProofOfImages: [],
            selectedInsuranceClaimFormImages: [],
            selectedFIRImages: [],
          ));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
    await tester.tap(find.byKey(const Key("k_back_button")));
    await tester.pump();
    // k_back_button
    expect(
        find.byKey(const Key("k_DialogBoxWidget_OnBackPress")), findsOneWidget);
  });

  testWidgets("renders PtpMomFieldChangeState State with Submit Success",
      (WidgetTester tester) async {
    final page = RecordPtpMomScreen();
    final bloc = RecordPtpMomBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(PtpMomFieldChangeState(
            modeOfContact: [],
            personContactedEntities: [],
            dispositionEntities: [],
            subDispositionEntities: [],
            addressEntities: [],
            contactEntities: [],
            haveYouSeenVehicleOptions: [],
            vehicleWithEntities: [],
            selectedVehicleImages: [],
            proofOfVisitEntities: [],
            selectedProofOfImages: [],
            selectedInsuranceClaimFormImages: [],
            selectedFIRImages: [],
          ));
      bloc_test.whenListen(
          bloc,
          Stream.fromIterable([
            PtpMomFieldChangeState(
              modeOfContact: [],
              personContactedEntities: [],
              dispositionEntities: [],
              subDispositionEntities: [],
              addressEntities: [],
              contactEntities: [],
              haveYouSeenVehicleOptions: [],
              vehicleWithEntities: [],
              selectedVehicleImages: [],
              proofOfVisitEntities: [],
              selectedProofOfImages: [],
              recordPtpMomAlert: RecordPtpMomAlert(true, "", ""),
              selectedInsuranceClaimFormImages: [],
              selectedFIRImages: [],
            )
          ]));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
    await tester.pump();
    expect(find.byKey(const Key("k_DialogBoxWidget_OnSubmit")), findsOneWidget);
  });

  testWidgets("renders PtpMomFieldChangeState State with isFromLandingPage",
      (WidgetTester tester) async {
    final page = RecordPtpMomScreen(isFromLandingPage: true);
    final bloc = RecordPtpMomBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(PtpMomFieldChangeState(
            modeOfContact: [],
            selectModeOfContact: kVisit,
            personContactedEntities: [],
            dispositionEntities: [],
            subDispositionEntities: [],
            addressEntities: [],
            contactEntities: [],
            haveYouSeenVehicleOptions: [],
            vehicleWithEntities: [],
            selectedVehicleImages: [],
            proofOfVisitEntities: [],
            selectedProofOfImages: [],
            selectedInsuranceClaimFormImages: [],
            selectedFIRImages: [],
          ));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
    expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  });

  testWidgets("renders PtpMomFieldChangeState State with showLoader",
      (WidgetTester tester) async {
    final page = RecordPtpMomScreen();
    final bloc = RecordPtpMomBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(PtpMomFieldChangeState(
            modeOfContact: [],
            selectModeOfContact: kVisit,
            personContactedEntities: [],
            dispositionEntities: [],
            subDispositionEntities: [],
            addressEntities: [],
            contactEntities: [],
            haveYouSeenVehicleOptions: [],
            vehicleWithEntities: [],
            selectedVehicleImages: [],
            proofOfVisitEntities: [],
            selectedProofOfImages: [],
            showLoader: true,
            selectedInsuranceClaimFormImages: [],
            selectedFIRImages: [],
          ));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
    expect(
        find.byKey(const Key("k_showLoader_ImageViewWidget")), findsOneWidget);
  });

  testWidgets("renders PtpMomFieldChangeState State with visit",
      (WidgetTester tester) async {
    final page = RecordPtpMomScreen();
    final bloc = RecordPtpMomBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(PtpMomFieldChangeState(
            hpaNumberEntity: HpaNumberEntity(),
            modeOfContact: [],
            selectModeOfContact: kVisit,
            personContactedEntities: [],
            dispositionEntities: [],
            subDispositionEntities: [],
            addressEntities: [],
            contactEntities: [],
            haveYouSeenVehicleOptions: [],
            vehicleWithEntities: [],
            selectedVehicleImages: [],
            proofOfVisitEntities: [],
            selectedProofOfImages: [],
            selectedInsuranceClaimFormImages: [],
            selectedFIRImages: [],
          ));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
    expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
    expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
    expect(find.byKey(const Key("k_RecordPtpMomFields")), findsOneWidget);
  });

  testWidgets("renders PtpMomFieldChangeState State with kPromiseToPay Visit",
      (WidgetTester tester) async {
    final page = RecordPtpMomScreen();
    final bloc = RecordPtpMomBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(PtpMomFieldChangeState(
            hpaNumberEntity: HpaNumberEntity(
                contactAddressEntity: [], contactNumberEntity: []),
            modeOfContact: [],
            selectModeOfContact: kVisit,
            personContactedEntities: [],
            dispositionEntities: [],
            selectDispositionEntity:
                DispositionDataOfflineModelEntity(kPromiseToPay, "",[]),
            amount: 45.0,
            date: DateTime.now(),
            subDispositionEntities: [],
            addressEntities: [ContactAddressEntity(addressLine1: "")],
            selectAddressEntity: ContactAddressEntity(addressLine1: ""),
            contactEntities: [],
            haveYouSeenVehicleOptions: [],
            selectedVehicleSeenOption: kYes,
            vehicleWithEntities: [],
            selectVehicleWithEntity:
                PTPMOMCommonDataOfflineModelEntity("Customer"),
            selectedVehicleImages: [XFile("test/resources/test_image.png")],
            proofOfVisitEntities: [],
            selectedProofOfImages: [],
            selectedInsuranceClaimFormImages: [],
            selectedFIRImages: [],
          ));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
    expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
    expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
  });

  testWidgets(
      "renders PtpMomFieldChangeState State with kCustomerNonContactble Call",
      (WidgetTester tester) async {
    final page = RecordPtpMomScreen();
    final bloc = RecordPtpMomBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(PtpMomFieldChangeState(
            hpaNumberEntity: HpaNumberEntity(
                contactAddressEntity: [], contactNumberEntity: []),
            modeOfContact: [],
            selectModeOfContact: kCall,
            personContactedEntities: [],
            dispositionEntities: [],
            selectDispositionEntity:
                DispositionDataOfflineModelEntity(kCustomerNonContactble, "",[]),
            date: DateTime.now(),
            subDispositionEntities: [],
            selectSubDispositionEntity:
                SubDispositionDataOfflineModelEntity("Wrong number", "",kCall),
            addressEntities: [],
            contactEntities: [],
            selectContactEntity: ContactNumberEntity(phoneNumber: ""),
            haveYouSeenVehicleOptions: [],
            vehicleWithEntities: [],
            selectedVehicleImages: [],
            proofOfVisitEntities: [],
            selectedProofOfImages: [],
            selectedInsuranceClaimFormImages: [],
            selectedFIRImages: [],
          ));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
    expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
    expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
  });

  testWidgets(
      "renders PtpMomFieldChangeState State with kCustomerNonContactable Visit",
      (WidgetTester tester) async {
    final page = RecordPtpMomScreen();
    final bloc = RecordPtpMomBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(PtpMomFieldChangeState(
            hpaNumberEntity: HpaNumberEntity(
                contactAddressEntity: [], contactNumberEntity: []),
            modeOfContact: [],
            selectModeOfContact: kVisit,
            personContactedEntities: [],
            dispositionEntities: [],
            selectDispositionEntity:
                DispositionDataOfflineModelEntity(kCustomerNonContactble, "",[]),
            date: DateTime.now(),
            subDispositionEntities: [
              SubDispositionDataOfflineModelEntity(kDoorLocked, kBoth,"")
            ],
            selectSubDispositionEntity:
                SubDispositionDataOfflineModelEntity(kDoorLocked, kBoth,""),
            addressEntities: [],
            selectAddressEntity: ContactAddressEntity(addressLine1: ""),
            contactEntities: [],
            haveYouSeenVehicleOptions: [],
            vehicleWithEntities: [],
            selectedVehicleImages: [],
            proofOfVisitEntities: [],
            selectProofOfVisitEntity:
                PTPMOMCommonDataOfflineModelEntity(kOther),
            selectedProofOfImages: [],
            selectedInsuranceClaimFormImages: [],
            selectedFIRImages: [],
          ));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
    expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
    expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
  });
}
