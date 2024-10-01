import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "components/no_data_found_widget.dart";
import "../../domain/entities/contact_address_entity.dart";
import "components/bureau_address_widget.dart";

class BureauAddressView extends StatelessWidget {
  final List<ContactAddressEntity>? bureauAddressEntity;
  const BureauAddressView({Key? key, this.bureauAddressEntity})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.allocatedAccountLocalization.bureauAddressText,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[],
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel:
                context.collectionCommonLocalization.backButtonLabelText,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: bureauAddressEntity != null && bureauAddressEntity!.isNotEmpty
          ? BureauAddressWidget(addressEntity: bureauAddressEntity)
          : const NoDataFoundWidget(),
    );
  }
}
