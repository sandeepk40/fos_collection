import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/contact_action_item_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Contact Action Item Golden Test",
    (tester) async {
      builder.addScenario(
          "Contact Action Item",
          SizedBox(
            width: 80.0,
            height: 80.0,
            child: ContactActionItemWidget(
              hpaNumber: "",
              listContactNumber: [],
              iconData: FOSIcons.whatsapp_icon,
              onTap: (contactActionItemType) {},
              label: "Whatsapp",
              contactActionItemType: ContactActionItemType.whatsApp,
            ),
          ));

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "contact_action_item_golden_test");
    },
  );
}
