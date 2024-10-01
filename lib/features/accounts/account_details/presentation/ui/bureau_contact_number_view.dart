import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "components/bureau_contact_number_widget.dart";
import "components/no_data_found_widget.dart";

class BureauContactNumberView extends StatelessWidget {
  final List<ContactNumberEntity>? bureauContactDetailsEntity;

  const BureauContactNumberView({Key? key, this.bureauContactDetailsEntity})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.allocatedAccountLocalization.bureauContactDetailsText,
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
      body: bureauContactDetailsEntity != null &&
              bureauContactDetailsEntity!.isNotEmpty
          ? BureauContactNumberWidget(
              contactNumberEntity: bureauContactDetailsEntity)
          : const NoDataFoundWidget(),
    );
  }

  Widget displayContactDetais(
      List<ContactNumberEntity>? bureauContactDetailsEntity) {
    if (bureauContactDetailsEntity
            ?.any((entity) => entity.phoneNumber?.isNotEmpty == true) ==
        true) {
      return BureauContactNumberWidget(
          contactNumberEntity: bureauContactDetailsEntity);
    } else {
      return NoDataFoundWidget();
    }
  }
}
