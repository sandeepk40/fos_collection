import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/core/extensions/enum_extensions.dart';
import 'package:fos_collection/features/accounts/domain/entities/account_listing_entity.dart';
import 'package:fos_collection/features/accounts/presentation/ui/components/account_listing_card.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:dls/theme/app_theme.dart';

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  Widget accountListingNPCBDDLCard(
      {bool isCCReferred = false,
      RiskTypeEnum risktype = RiskTypeEnum.none,
      required CaseType caseType}) {
    AccountListingEntity accountListingEntity = AccountListingEntity(
        accountName: "Rakesh Nair",
        loanAccountNumber: 'LOREM123456354',
        amount: 10000.0,
        currentDemand: 10000.0,
        riskType: RiskTypeEnum.mediumRisk,
        riskRatingText: risktype.riskTypeText,
        riskRatingColor: risktype.riskTypeColor,
        ccReffered: isCCReferred,
        openingDPD: 10,
        currentDPD: 10,
        dDate: '05 Jun 23',
        lastEmiDate: '05 Jun 23',
        caseType: caseType);
    return AccountListingCard(accountListingEntity: accountListingEntity);
  }

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          'NPC Card CCReferred',
          accountListingNPCBDDLCard(
              isCCReferred: true,
              risktype: RiskTypeEnum.mediumRisk,
              caseType: CaseType.npc),
        )
        ..addScenario(
          'NPC Card',
          accountListingNPCBDDLCard(
              risktype: RiskTypeEnum.veryLowRisk, caseType: CaseType.npc),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "account_listing_card_golden_test_npc");
    },
  );

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          'BD Card CCReferred',
          accountListingNPCBDDLCard(isCCReferred: true, caseType: CaseType.bd),
        )
        ..addScenario(
          'BD Card With RiskType and CCReferred',
          accountListingNPCBDDLCard(
              isCCReferred: true,
              risktype: RiskTypeEnum.lowRisk,
              caseType: CaseType.bd),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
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
          'BD Card',
          accountListingNPCBDDLCard(caseType: CaseType.bd),
        )
        ..addScenario(
          'BD Card With RiskType',
          accountListingNPCBDDLCard(
              risktype: RiskTypeEnum.lowRisk, caseType: CaseType.bd),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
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
          'DL Card CCReferred',
          accountListingNPCBDDLCard(isCCReferred: true, caseType: CaseType.dl),
        )
        ..addScenario(
          'DL Card With RiskType and CCReferred',
          accountListingNPCBDDLCard(
              isCCReferred: true,
              risktype: RiskTypeEnum.veryHighRisk,
              caseType: CaseType.dl),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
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
          'DL Card',
          accountListingNPCBDDLCard(caseType: CaseType.dl),
        )
        ..addScenario(
          'DL Card With RiskType',
          accountListingNPCBDDLCard(
              risktype: RiskTypeEnum.highRisk, caseType: CaseType.dl),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(
          tester, "account_listing_card_golden_test_dl_risk_type");
    },
  );

  Widget accountListingCard(
      {bool isCCReferred = false,
      RiskTypeEnum risktype = RiskTypeEnum.none,
      required CaseType caseType}) {
    AccountListingEntity accountListingEntity = AccountListingEntity(
        accountName: "Rakesh Nair",
        loanAccountNumber: 'LOREM123456354',
        amount: 10000.0,
        currentDemand: 10000.0,
        riskType: risktype,
        riskRatingText: 'Medium Risk',
        riskRatingColor: kMediumRiskColor,
        ccReffered: isCCReferred,
        openingDPD: 10,
        currentDPD: 10,
        dDate: '05 Jun 23',
        caseType: CaseType.pd);
    return AccountListingCard(accountListingEntity: accountListingEntity);
  }

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          'Pd Card With CCReferral Only',
          accountListingCard(isCCReferred: true, caseType: CaseType.pd),
        )
        ..addScenario(
          'Pd Card With CCReferred',
          accountListingCard(
              isCCReferred: true,
              risktype: RiskTypeEnum.highRisk,
              caseType: CaseType.pd),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "account_listing_card_pd_golden_test");
    },
  );

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          'SBC Card',
          accountListingCard(caseType: CaseType.sbc),
        )
        ..addScenario(
          'SBC Card With CCReferred',
          accountListingCard(
              isCCReferred: true,
              risktype: RiskTypeEnum.highRisk,
              caseType: CaseType.sbc),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "account_listing_card_sbc_golden_test");
    },
  );

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          'HBC Card',
          accountListingCard(isCCReferred: true, caseType: CaseType.hbc),
        )
        ..addScenario(
          'HBC Card With CCReferred',
          accountListingCard(
              isCCReferred: true,
              risktype: RiskTypeEnum.highRisk,
              caseType: CaseType.hbc),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "account_listing_card_hbc_golden_test");
    },
  );
}
