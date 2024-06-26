import "package:flutter/cupertino.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_colors.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../../mock_data/mock_allocated_accounts_remote_data_source.dart";

void main() async {
  var builder;
  final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: OnlineCallRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          onlineCallApi: MockOnlineCallApi()),
      callStatusRepository: CallStatusRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          callStatusInfoApi: MockCallStatusCompletedApi()));

  setUp(
    () {
      builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1);
    },
  );

  Widget accountListingNPCBDDLCard(
      {bool isCCReferred = false,
      RiskType risktype = RiskType.none,
      required CaseType caseType}) {
    return AllocatedAccountCard(
      onTapCard: () {},
      accountName: "Rakesh Nair",
      loanAccountNumber: "LOREM123456354",
      amount: "10000.0",
      currentDemand: "10000.0",
      riskType: RiskType.mediumRisk,
      riskRatingText: risktype.riskTypeText,
      riskRatingColor: risktype.riskTypeColor,
      ccReferred: isCCReferred,
      openingDPD: "10",
      currentDPD: "10",
      dDate: "05 Jun 23",
      lastEmiDate: "05 Jun 23",
      caseType: caseType,
      contactNumberEntity: [ContactNumberEntity(phoneNumber: "1234567890")],
    );
  }

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          "NPC Card CCReferred",
          accountListingNPCBDDLCard(
              isCCReferred: true,
              risktype: RiskType.mediumRisk,
              caseType: CaseType.NPC),
        )
        ..addScenario(
          "NPC Card",
          accountListingNPCBDDLCard(
              risktype: RiskType.veryLowRisk, caseType: CaseType.NPC),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "account_listing_card_golden_test_npc");
    },
  );

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          "BD Card CCReferred",
          accountListingNPCBDDLCard(isCCReferred: true, caseType: CaseType.BD),
        )
        ..addScenario(
          "BD Card With RiskType and CCReferred",
          accountListingNPCBDDLCard(
              isCCReferred: true,
              risktype: RiskType.lowRisk,
              caseType: CaseType.BD),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(
          tester, "account_listing_card_golden_test_bd_cc_referred");
    },
  );

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          "BD Card",
          accountListingNPCBDDLCard(caseType: CaseType.BD),
        )
        ..addScenario(
          "BD Card With RiskType",
          accountListingNPCBDDLCard(
              risktype: RiskType.lowRisk, caseType: CaseType.BD),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(
          tester, "account_listing_card_golden_test_bd_risk_type");
    },
  );

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          "DL Card CCReferred",
          accountListingNPCBDDLCard(isCCReferred: true, caseType: CaseType.DL),
        )
        ..addScenario(
          "DL Card With RiskType and CCReferred",
          accountListingNPCBDDLCard(
              isCCReferred: true,
              risktype: RiskType.veryHighRisk,
              caseType: CaseType.DL),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(
          tester, "account_listing_card_golden_test_dl_cc_referred");
    },
  );

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          "DL Card",
          accountListingNPCBDDLCard(caseType: CaseType.DL),
        )
        ..addScenario(
          "DL Card With RiskType",
          accountListingNPCBDDLCard(
              risktype: RiskType.highRisk, caseType: CaseType.DL),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(
          tester, "account_listing_card_golden_test_dl_risk_type");
    },
  );

  Widget accountListingCard(
      {bool isCCReferred = false,
      RiskType risktype = RiskType.none,
      required CaseType caseType}) {
    return AllocatedAccountCard(
        onTapCard: () {},
        accountName: "Rakesh Nair",
        loanAccountNumber: "LOREM123456354",
        amount: "10000.0",
        currentDemand: "10000.0",
        riskType: risktype,
        riskRatingText: "Medium Risk",
        riskRatingColor: kMediumRiskColor,
        ccReferred: isCCReferred,
        openingDPD: "10",
        currentDPD: "10",
        dDate: "05 Jun 23",
        contactNumberEntity: [ContactNumberEntity(phoneNumber: "1234567890")],
        caseType: CaseType.PD);
  }

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          "Pd Card With CCReferral Only",
          accountListingCard(isCCReferred: true, caseType: CaseType.PD),
        )
        ..addScenario(
          "Pd Card With CCReferred",
          accountListingCard(
              isCCReferred: true,
              risktype: RiskType.highRisk,
              caseType: CaseType.PD),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "account_listing_card_pd_golden_test");
    },
  );

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          "SBC Card",
          accountListingCard(caseType: CaseType.SBC),
        )
        ..addScenario(
          "SBC Card With CCReferred",
          accountListingCard(
              isCCReferred: true,
              risktype: RiskType.highRisk,
              caseType: CaseType.SBC),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "account_listing_card_sbc_golden_test");
    },
  );

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          "HBC Card",
          accountListingCard(isCCReferred: true, caseType: CaseType.HBC),
        )
        ..addScenario(
          "HBC Card With CCReferred",
          accountListingCard(
              isCCReferred: true,
              risktype: RiskType.highRisk,
              caseType: CaseType.HBC),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "account_listing_card_hbc_golden_test");
    },
  );
}
