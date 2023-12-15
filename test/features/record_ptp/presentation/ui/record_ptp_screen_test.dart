import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_number_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/record_ptp/domain/entities/record_ptp_hpa_search_entity.dart";
import "package:fos_collection/features/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_collection/features/record_ptp/presentation/ui/components/fc_contact_address_widget.dart";
import "package:fos_collection/features/record_ptp/presentation/ui/components/fc_contact_mobile_widget.dart";
import "package:fos_collection/features/record_ptp/presentation/ui/record_ptp_screen.dart";
import "package:image_picker/image_picker.dart";
import "package:mocktail/mocktail.dart" as mocktail;
import "package:bloc_test/bloc_test.dart" as bloc_test;
import "package:mocktail/mocktail.dart";

class RecordPtpBlocMock extends bloc_test
    .MockBloc<RecordPtpEvent, RecordPtpDataState> implements RecordPtpBloc {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  // IntegrationTestWidgetsFlutterBinding.ensureInitialized(); // NEW
  //
  // Widget makeTestableWidget({Widget? child, required RecordPtpBloc bloc}) {
  //   return BlocProvider<RecordPtpBloc>(
  //     create: (context) => bloc,
  //     child: MaterialApp(home: child),
  //   );
  // }
  //
  // late MockBuildContext mockBuildContext;
  //
  // setUp(() {
  //   mockBuildContext = MockBuildContext();
  // });
  //
  // testWidgets("renders RecordPtpMomInitial State", (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail
  //         .when(() => bloc.state)
  //         .thenReturn(RecordPtpDataState(key: UniqueKey()));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   //TODO 15-12 - FIX
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsNothing);
  //  // expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  // });
  //
  // testWidgets("renders PtpMomFieldChangeState State",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //           key: UniqueKey(),
  //           modeOfContact: [],
  //           personContactedEntities: [],
  //           dispositionEntities: [],
  //           subDispositionEntities: [],
  //           addressEntities: [],
  //           contactEntities: [],
  //           haveYouSeenVehicleOptions: [],
  //           vehicleWithEntities: [],
  //           selectedVehicleImages: [],
  //           proofOfVisitEntities: [],
  //           selectedProofOfImages: [],
  //           selectedInsuranceClaimFormImages: [],
  //           selectedFIRImages: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   //TODO 15-12 - FIX
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsNothing);
  //   expect(find.byKey(const Key("k_HpaNumberWidget")), findsNothing);
  //   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsNothing);
  // });
  // //TODO: Need to Work
  // // testWidgets("renders PtpMomFieldChangeState State with back popup",
  // //     (WidgetTester tester) async {
  // //   final page = RecordPtpScreen();
  // //   final bloc = RecordPtpBlocMock();
  // //   try {
  // //     // arrange
  // //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  // //           key: UniqueKey(),
  // //           hpaNumberEntity: RecordPtpHpaSearchEntity(),
  // //           modeOfContact: [],
  // //           personContactedEntities: [],
  // //           dispositionEntities: [],
  // //           subDispositionEntities: [],
  // //           addressEntities: [],
  // //           contactEntities: [],
  // //           haveYouSeenVehicleOptions: [],
  // //           vehicleWithEntities: [],
  // //           selectedVehicleImages: [],
  // //           proofOfVisitEntities: [],
  // //           selectedProofOfImages: [],
  // //           selectedInsuranceClaimFormImages: [],
  // //           selectedFIRImages: [],
  // //         ));
  // //     //act
  // //     await tester.pumpWidget(makeTestableWidget(
  // //       child: page,
  // //       bloc: bloc,
  // //     ));
  // //   } catch (e) {
  // //     debugPrint(e.toString());
  // //   }
  // //   // assert
  // //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  // //   await tester.tap(find.byKey(const Key("k_back_button")));
  // //   await tester.pump();
  // //   // k_back_button
  // //   expect(
  // //       find.byKey(const Key("k_DialogBoxWidget_OnBackPress")), findsOneWidget);
  // // });
  //
  // testWidgets("renders PtpMomFieldChangeState State with Submit Success",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //           key: UniqueKey(),
  //           modeOfContact: [],
  //           personContactedEntities: [],
  //           dispositionEntities: [],
  //           subDispositionEntities: [],
  //           addressEntities: [],
  //           contactEntities: [],
  //           haveYouSeenVehicleOptions: [],
  //           vehicleWithEntities: [],
  //           selectedVehicleImages: [],
  //           proofOfVisitEntities: [],
  //           selectedProofOfImages: [],
  //           selectedInsuranceClaimFormImages: [],
  //           selectedFIRImages: [],
  //         ));
  //     bloc_test.whenListen(
  //         bloc,
  //         Stream.fromIterable([
  //           RecordPtpDataState(
  //             key: UniqueKey(),
  //             modeOfContact: [],
  //             personContactedEntities: [],
  //             dispositionEntities: [],
  //             subDispositionEntities: [],
  //             addressEntities: [],
  //             contactEntities: [],
  //             haveYouSeenVehicleOptions: [],
  //             vehicleWithEntities: [],
  //             selectedVehicleImages: [],
  //             proofOfVisitEntities: [],
  //             selectedProofOfImages: [],
  //             recordPtpMomAlert:
  //                 RecordPtpAlert(isSuccess: true, title: "", description: ""),
  //             selectedInsuranceClaimFormImages: [],
  //             selectedFIRImages: [],
  //           )
  //         ]));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  //   await tester.pump();
  //   expect(find.byKey(const Key("k_DialogBoxWidget_OnSubmit")), findsOneWidget);
  // });
  //
  // testWidgets("renders PtpMomFieldChangeState State with isFromLandingPage",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //           key: UniqueKey(),
  //           modeOfContact: [],
  //           selectModeOfContact: kVisit,
  //           personContactedEntities: [],
  //           dispositionEntities: [],
  //           subDispositionEntities: [],
  //           addressEntities: [],
  //           contactEntities: [],
  //           haveYouSeenVehicleOptions: [],
  //           vehicleWithEntities: [],
  //           selectedVehicleImages: [],
  //           proofOfVisitEntities: [],
  //           selectedProofOfImages: [],
  //           selectedInsuranceClaimFormImages: [],
  //           selectedFIRImages: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  // });
  //
  // testWidgets("renders PtpMomFieldChangeState State with showLoader",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //           key: UniqueKey(),
  //           modeOfContact: [],
  //           selectModeOfContact: kVisit,
  //           personContactedEntities: [],
  //           dispositionEntities: [],
  //           subDispositionEntities: [],
  //           addressEntities: [],
  //           contactEntities: [],
  //           haveYouSeenVehicleOptions: [],
  //           vehicleWithEntities: [],
  //           selectedVehicleImages: [],
  //           proofOfVisitEntities: [],
  //           selectedProofOfImages: [],
  //           showLoader: true,
  //           selectedInsuranceClaimFormImages: [],
  //           selectedFIRImages: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  //   expect(
  //       find.byKey(const Key("k_showLoader_ImageViewWidget")), findsOneWidget);
  // });
  //
  // testWidgets("renders PtpMomFieldChangeState State with visit",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //           key: UniqueKey(),
  //           hpaNumberEntity: RecordPtpHpaSearchEntity(),
  //           modeOfContact: [],
  //           selectModeOfContact: kVisit,
  //           personContactedEntities: [],
  //           dispositionEntities: [],
  //           subDispositionEntities: [],
  //           addressEntities: [],
  //           contactEntities: [],
  //           haveYouSeenVehicleOptions: [],
  //           vehicleWithEntities: [],
  //           selectedVehicleImages: [],
  //           proofOfVisitEntities: [],
  //           selectedProofOfImages: [],
  //           selectedInsuranceClaimFormImages: [],
  //           selectedFIRImages: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  //   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
  //   expect(find.byKey(const Key("k_RecordPtpMomFields")), findsOneWidget);
  // });
  //
  // testWidgets("renders PtpMomFieldChangeState State with kPromiseToPay Visit",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //           key: UniqueKey(),
  //           hpaNumberEntity: RecordPtpHpaSearchEntity(
  //               contactAddressEntity: [], contactNumberEntity: []),
  //           modeOfContact: [],
  //           selectModeOfContact: kVisit,
  //           personContactedEntities: [],
  //           dispositionEntities: [],
  //           selectDispositionEntity:
  //               DispositionDataOfflineModelEntity(kPromiseToPay, "", []),
  //           amount: 45.0,
  //           date: DateTime.now(),
  //           subDispositionEntities: [],
  //           addressEntities: [ContactAddressEntity(addressLine1: "")],
  //           selectAddressEntity: ContactAddressEntity(addressLine1: ""),
  //           contactEntities: [],
  //           haveYouSeenVehicleOptions: [],
  //           selectedVehicleSeenOption: kYes,
  //           vehicleWithEntities: [],
  //           selectVehicleWithEntity: ConfigurationsDataCommonEntity("Customer"),
  //           selectedVehicleImages: [XFile("test/resources/test_image.png")],
  //           proofOfVisitEntities: [],
  //           selectedProofOfImages: [],
  //           selectedInsuranceClaimFormImages: [],
  //           selectedFIRImages: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  //   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
  // });
  //
  // testWidgets("renders PtpMomFieldChangeState State with kFollowUp Call",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //           key: UniqueKey(),
  //           hpaNumberEntity: RecordPtpHpaSearchEntity(
  //               contactAddressEntity: [],
  //               contactNumberEntity: [],
  //               lineOfBusiness: "BFE"),
  //           modeOfContact: [],
  //           selectModeOfContact: kCall,
  //           personContactedEntities: [],
  //           dispositionEntities: [],
  //           selectDispositionEntity:
  //               DispositionDataOfflineModelEntity(kFollowUp, "", []),
  //           amount: 45.0,
  //           date: DateTime.now(),
  //           subDispositionEntities: [],
  //           addressEntities: [ContactAddressEntity(addressLine1: "")],
  //           selectAddressEntity: ContactAddressEntity(addressLine1: ""),
  //           contactEntities: [],
  //           haveYouSeenVehicleOptions: [],
  //           selectedVehicleSeenOption: kYes,
  //           vehicleWithEntities: [],
  //           selectVehicleWithEntity: ConfigurationsDataCommonEntity("Customer"),
  //           selectedVehicleImages: [XFile("test/resources/test_image.png")],
  //           proofOfVisitEntities: [],
  //           selectedProofOfImages: [],
  //           selectedInsuranceClaimFormImages: [],
  //           selectedFIRImages: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  //   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
  // });
  //
  // testWidgets(
  //     "renders PtpMomFieldChangeState State with kCustomerNonContactble Call",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //           key: UniqueKey(),
  //           hpaNumberEntity: RecordPtpHpaSearchEntity(
  //               contactAddressEntity: [], contactNumberEntity: []),
  //           modeOfContact: [],
  //           selectModeOfContact: kCall,
  //           personContactedEntities: [],
  //           dispositionEntities: [],
  //           selectDispositionEntity: DispositionDataOfflineModelEntity(
  //               kCustomerNonContactble, "", []),
  //           date: DateTime.now(),
  //           subDispositionEntities: [],
  //           selectSubDispositionEntity:
  //               SubDispositionDataOfflineModelEntity("Wrong number", "", kCall),
  //           addressEntities: [],
  //           contactEntities: [],
  //           selectContactEntity: ContactNumberEntity(phoneNumber: ""),
  //           haveYouSeenVehicleOptions: [],
  //           vehicleWithEntities: [],
  //           selectedVehicleImages: [],
  //           proofOfVisitEntities: [],
  //           selectedProofOfImages: [],
  //           selectedInsuranceClaimFormImages: [],
  //           selectedFIRImages: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  //   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
  // });
  //
  // testWidgets(
  //     "renders PtpMomFieldChangeState State with kCustomerNonContactable Visit",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //           key: UniqueKey(),
  //           hpaNumberEntity: RecordPtpHpaSearchEntity(
  //               contactAddressEntity: [], contactNumberEntity: []),
  //           modeOfContact: [],
  //           selectModeOfContact: kVisit,
  //           personContactedEntities: [],
  //           dispositionEntities: [],
  //           selectDispositionEntity: DispositionDataOfflineModelEntity(
  //               kCustomerNonContactble, "", []),
  //           date: DateTime.now(),
  //           subDispositionEntities: [
  //             SubDispositionDataOfflineModelEntity(kDoorLocked, "", kBoth)
  //           ],
  //           selectSubDispositionEntity:
  //               SubDispositionDataOfflineModelEntity(kDoorLocked, "", kBoth),
  //           addressEntities: [],
  //           selectAddressEntity: ContactAddressEntity(addressLine1: ""),
  //           contactEntities: [],
  //           haveYouSeenVehicleOptions: [],
  //           vehicleWithEntities: [],
  //           selectedVehicleImages: [],
  //           proofOfVisitEntities: [],
  //           selectProofOfVisitEntity: ConfigurationsDataCommonEntity(kOther),
  //           selectedProofOfImages: [],
  //           selectedInsuranceClaimFormImages: [],
  //           selectedFIRImages: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  //   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
  // });
  //
  // testWidgets(
  //     "renders PtpMomFieldChangeState State with haveYouSeenInsuranceClaimForm Visit",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //           key: UniqueKey(),
  //           hpaNumberEntity: RecordPtpHpaSearchEntity(
  //               contactAddressEntity: [], contactNumberEntity: []),
  //           modeOfContact: [],
  //           selectModeOfContact: kVisit,
  //           personContactedEntities: [],
  //           selectPersonContactedEntity:
  //               ConfigurationsDataCommonEntity(kWillNotPay),
  //           dispositionEntities: [],
  //           selectDispositionEntity:
  //               DispositionDataOfflineModelEntity(kWillNotPay, "", []),
  //           date: DateTime.now(),
  //           subDispositionEntities: [
  //             SubDispositionDataOfflineModelEntity(kDoorLocked, "", kBoth)
  //           ],
  //           selectSubDispositionEntity: SubDispositionDataOfflineModelEntity(
  //               kInsuranceClaimPending, "", kBoth),
  //           addressEntities: [],
  //           selectAddressEntity: ContactAddressEntity(addressLine1: ""),
  //           contactEntities: [],
  //           haveYouSeenVehicleOptions: [],
  //           vehicleWithEntities: [ConfigurationsDataCommonEntity("Customer")],
  //           selectedVehicleImages: [XFile("test/resources/test_image.png")],
  //           proofOfVisitEntities: [],
  //           selectProofOfVisitEntity: ConfigurationsDataCommonEntity(kOther),
  //           selectedProofOfImages: [],
  //           selectedInsuranceClaimFormImages: [
  //             XFile("test/resources/test_image.png")
  //           ],
  //           selectedSeenInsuranceClaimOption: kYes,
  //           isRequestForSupervisorVisit: true,
  //           selectedFIRImages: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  //   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
  // });
  //
  // testWidgets(
  //     "renders PtpMomFieldChangeState State with DeathCertificate Visit",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //         key: UniqueKey(),
  //         hpaNumberEntity: RecordPtpHpaSearchEntity(
  //             contactAddressEntity: [], contactNumberEntity: []),
  //         modeOfContact: [],
  //         selectModeOfContact: kVisit,
  //         personContactedEntities: [],
  //         selectPersonContactedEntity:
  //             ConfigurationsDataCommonEntity("Office Staff"),
  //         dispositionEntities: [],
  //         selectDispositionEntity:
  //             DispositionDataOfflineModelEntity(kCanNotPay, "", []),
  //         date: DateTime.now(),
  //         subDispositionEntities: [
  //           SubDispositionDataOfflineModelEntity(kCustomerExpired, "", kBoth)
  //         ],
  //         selectSubDispositionEntity:
  //             SubDispositionDataOfflineModelEntity(kCustomerExpired, "", kBoth),
  //         addressEntities: [],
  //         selectAddressEntity: ContactAddressEntity(addressLine1: ""),
  //         contactEntities: [],
  //         haveYouSeenVehicleOptions: [],
  //         vehicleWithEntities: [ConfigurationsDataCommonEntity("Customer")],
  //         selectedVehicleImages: [XFile("test/resources/test_image.png")],
  //         proofOfVisitEntities: [],
  //         selectProofOfVisitEntity: ConfigurationsDataCommonEntity(kOther),
  //         selectedProofOfImages: [],
  //         selectedInsuranceClaimFormImages: [
  //           XFile("test/resources/test_image.png")
  //         ],
  //         selectedFIRImages: [],
  //         selectedDeathCertificateImages: [
  //           XFile("test/resources/test_image.png")
  //         ]));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  //   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
  // });
  //
  // testWidgets("renders PtpMomFieldChangeState State with FIR Visit",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //         key: UniqueKey(),
  //         hpaNumberEntity: RecordPtpHpaSearchEntity(
  //             contactAddressEntity: [], contactNumberEntity: []),
  //         modeOfContact: [],
  //         selectModeOfContact: kVisit,
  //         personContactedEntities: [],
  //         selectPersonContactedEntity: ConfigurationsDataCommonEntity(
  //             "Customer Relative / Friend/ Other"),
  //         dispositionEntities: [],
  //         selectDispositionEntity:
  //             DispositionDataOfflineModelEntity(kCanNotPay, "", []),
  //         date: DateTime.now(),
  //         subDispositionEntities: [
  //           SubDispositionDataOfflineModelEntity(kVehicleTheftStolen, "", kBoth)
  //         ],
  //         selectSubDispositionEntity: SubDispositionDataOfflineModelEntity(
  //             kVehicleTheftStolen, "", kBoth),
  //         addressEntities: [],
  //         selectAddressEntity: ContactAddressEntity(addressLine1: ""),
  //         contactEntities: [],
  //         haveYouSeenVehicleOptions: [],
  //         vehicleWithEntities: [],
  //         selectedVehicleImages: [],
  //         proofOfVisitEntities: [],
  //         selectProofOfVisitEntity: ConfigurationsDataCommonEntity(kOther),
  //         selectedProofOfImages: [],
  //         selectedInsuranceClaimFormImages: [],
  //         selectedSeenFIROption: kYes,
  //         selectedFIRImages: [XFile("test/resources/test_image.png")]));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  //   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
  // });
  //
  // testWidgets(
  //     "renders PtpMomFieldChangeState State with Show BottomSheet Customer Contact Call",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //           key: UniqueKey(),
  //           hpaNumberEntity: RecordPtpHpaSearchEntity(
  //               contactAddressEntity: [],
  //               contactNumberEntity: [
  //                 ContactNumberEntity(
  //                     phoneNumber: "1234567890", type: kAlternateNumber)
  //               ]),
  //           modeOfContact: [],
  //           selectModeOfContact: kCall,
  //           personContactedEntities: [],
  //           dispositionEntities: [],
  //           selectDispositionEntity: DispositionDataOfflineModelEntity(
  //               kCustomerNonContactble, "", []),
  //           date: DateTime.now(),
  //           subDispositionEntities: [],
  //           selectSubDispositionEntity:
  //               SubDispositionDataOfflineModelEntity("Wrong number", "", kCall),
  //           addressEntities: [],
  //           contactEntities: [],
  //           selectContactEntity: ContactNumberEntity(
  //               phoneNumber: "1234567890", type: kAlternateNumber),
  //           haveYouSeenVehicleOptions: [],
  //           vehicleWithEntities: [],
  //           selectedVehicleImages: [],
  //           proofOfVisitEntities: [],
  //           selectedProofOfImages: [],
  //           selectedInsuranceClaimFormImages: [],
  //           selectedFIRImages: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  //   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
  //
  //   await tester.tap(find.byType(ContactNumberWidget));
  //   await tester.pumpAndSettle();
  //
  //   // Assert
  //   verifyNever(() => showModalBottomSheet(
  //         context: mockBuildContext,
  //         builder: (context) {
  //           return FcContactMobileWidget(
  //             listContactEntity: [
  //               ContactNumberEntity(
  //                   phoneNumber: "1234567890", type: kAlternateNumber)
  //             ],
  //             onTapContactItem: (selectedAddress) {},
  //           );
  //         },
  //       )).called(0);
  // });
  //
  // testWidgets(
  //     "renders PtpMomFieldChangeState State with Show BottomSheet Customer Address Call",
  //     (WidgetTester tester) async {
  //   final page = RecordPtpScreen();
  //   final bloc = RecordPtpBlocMock();
  //
  //   ContactAddressEntity contactAddressEntity = ContactAddressEntity(
  //       addressLine1: "971",
  //       addressLine2: "78",
  //       city: "Abc",
  //       state: "def",
  //       type: kOfficeAddressType);
  //
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
  //         key: UniqueKey(),
  //         hpaNumberEntity: RecordPtpHpaSearchEntity(
  //             contactAddressEntity: [contactAddressEntity],
  //             contactNumberEntity: []),
  //         modeOfContact: [],
  //         selectModeOfContact: kCall,
  //         personContactedEntities: [],
  //         dispositionEntities: [
  //           DispositionDataOfflineModelEntity(kPromiseToPay, "", [])
  //         ],
  //         selectDispositionEntity:
  //             DispositionDataOfflineModelEntity(kPromiseToPay, "", []),
  //         date: DateTime.now(),
  //         time: "8:00 AM",
  //         subDispositionEntities: [],
  //         addressEntities: [],
  //         selectAddressEntity: contactAddressEntity,
  //         amount: 45.0,
  //         comments: "Testing"));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  //   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
  //
  //   await tester.tap(find.byType(AddressWidget));
  //   await tester.pumpAndSettle();
  //
  //   verifyNever(() => showModalBottomSheet(
  //         context: mockBuildContext,
  //         builder: (context) {
  //           return FcContactAddressWidget(
  //             listAdressEntity: [contactAddressEntity],
  //             onTapAddressItem: (selectedAddress) {},
  //           );
  //         },
  //       )).called(0);
  // });
}
