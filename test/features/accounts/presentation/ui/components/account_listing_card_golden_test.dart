import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/features/accounts/domain/entities/account_listing_entity.dart';
import 'package:fos_collection/features/accounts/presentation/ui/components/account_listing_card.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:dls/theme/app_theme.dart';

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  Widget accountListingNPCCard() {
    AccountListingEntity accountListingEntity = AccountListingEntity(
        accountName: "Rakesh Nair",
        loanAccountNumber: 'LOREM123456354',
        amount: 10000.0,
        currentDemand: 10000.0,
        riskType: RiskTypeEnum.mediumRisk,
        riskRatingText: 'Medium Risk',
        riskRatingColor: kMediumRiskColor,
        ccReffered: false,
        openingDPD: 10,
        currentDPD: 10,
        dDate: '05 Jun 23',
        caseType: CaseType.npc);
    return AccountListingCard(accountListingEntity: accountListingEntity);
  }

  Widget accountListingNPCReferredCard() {
    AccountListingEntity accountListingEntity = AccountListingEntity(
        accountName: "Rakesh Nair",
        loanAccountNumber: 'LOREM123456354',
        amount: 10000.0,
        currentDemand: 10000.0,
        riskType: RiskTypeEnum.mediumRisk,
        riskRatingText: 'Medium Risk',
        riskRatingColor: kMediumRiskColor,
        ccReffered: true,
        openingDPD: 10,
        currentDPD: 10,
        dDate: '05 Jun 23',
        caseType: CaseType.npc);
    return AccountListingCard(accountListingEntity: accountListingEntity);
  }

  testGoldens(
    "Account Listing Card",
    (tester) async {
      builder
        ..addScenario(
          'NPC Card CCReferred',
          accountListingNPCReferredCard(),
        )
        ..addScenario(
          'NPC Card',
          accountListingNPCCard(),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "account_listing_card_golden_test");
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
