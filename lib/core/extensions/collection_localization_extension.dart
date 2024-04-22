import "package:flutter/material.dart";

import "../../l10n/allocated_accounts_localizations.dart";
import "../../l10n/collection_common_localizations.dart";
import "../../l10n/disposition_deposition_localizations.dart";
import "../../l10n/helpdesk_localizations.dart";

extension AllocatedAccountLocalizationsExtension on BuildContext {
  AllocatedAccountLocalizations get allocatedAccountLocalization =>
      AllocatedAccountLocalizations.of(this);
}

extension CollectionCommonLocalizationsExtension on BuildContext {
  CollectionCommonLocalizations get collectionCommonLocalization =>
      CollectionCommonLocalizations.of(this);
}

extension DispositionAndDepositionLocalizationsExtension on BuildContext {
  DispositionAndDepositionLocalizations
      get dispositionAndDepositionLocalization =>
          DispositionAndDepositionLocalizations.of(this);
}

extension HelpdeskLocalizationsExtension on BuildContext {
  HelpDeskLocalizations get helpDeskLocalizationsEn =>
      HelpDeskLocalizations.of(this);
}
