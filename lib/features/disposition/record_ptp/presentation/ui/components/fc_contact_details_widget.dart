import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "package:internet_connection_checker_plus/internet_connection_checker_plus.dart";

import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_colors.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/common_utils.dart";

class FcContactDetailsWidget extends StatefulWidget {
  final ContactNumberEntity contactEntity;
  final Function? onClickIcon;
  final int itemIndex;
  final ContactActionItemType? contactActionItemType;
  final bool isUnverified;
  final VoidCallback? onVerify;

  FcContactDetailsWidget({
    required this.contactEntity,
    this.onClickIcon,
    required this.itemIndex,
    this.contactActionItemType,
    this.isUnverified = false,
    this.onVerify,
  });

  @override
  State<FcContactDetailsWidget> createState() => _FcContactDetailsWidgetState();
}

class _FcContactDetailsWidgetState extends State<FcContactDetailsWidget> {
  bool hasInternet = false;
  @override
  void initState() {
    super.initState();
    _checkInternetConnection();
  }

  Future<void> _checkInternetConnection() async {
    bool result = await InternetConnection().hasInternetAccess;
    setState(() {
      hasInternet = result;
    });
  }

  Icon getContactIcon(
      BuildContext context, ContactActionItemType contactActionItemType) {
    if (ContactActionItemType.whatsApp.name == contactActionItemType.name) {
      return Icon(
        FOSIcons.whatsapp_icon,
        size: Constants.kSize20,
        color: context.getColor(
          AppColor.primary_dark_grey,
        ),
      );
    } else if (ContactActionItemType.sms.name == contactActionItemType.name) {
      return Icon(
        FOSIcons.sms,
        size: Constants.kSize20,
        color: context.getColor(
          AppColor.primary_dark_grey,
        ),
      );
    }
    return Icon(
      FOSIcons.phone_icon,
      size: Constants.kSize20,
      color: context.getColor(
        AppColor.primary_dark_grey,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.getColor(AppColor.primary_white),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: getContactIcon(
                        context,
                        widget.contactActionItemType ??
                            ContactActionItemType.call),
                    onPressed: () {
                      widget.onClickIcon?.call(widget.itemIndex);
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: Constants.kSize10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.contactEntity.contactTypeName(),
                          style: AppFonts.georamaRegular12,
                        ),
                        SizedBox(height: Constants.kSize8),
                        Text(
                          (widget.contactEntity.isMobileMasked ?? false)
                              ? CommonUtils.getMaskedNumber(
                                  widget.contactEntity.phoneNumber ?? "")
                              : widget.contactEntity.phoneNumber.toString(),
                          style: AppFonts.georamaSemiBold16,
                        ),
                        SizedBox(height: Constants.kSize5),
                        widget.contactEntity.isInvalidContactNumber ?? false
                            ? Row(
                                children: [
                                  Icon(
                                    FOSIcons.error_icon,
                                    size: Constants.kSize16,
                                    color:
                                        context.getColor(AppColor.primary_red),
                                  ),
                                  SizedBox(width: Constants.kSize10),
                                  Text(
                                    context.dispositionAndDepositionLocalization
                                        .wrongContactNumberText,
                                    style: AppFonts.georamaRegular12.copyWith(
                                      color: context.getColor(
                                        AppColor.dark_error_red,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : SizedBox(),
                      ],
                    ),
                  ),

                  // NOTE: Uncomment it
                  // contactEntity.showOptionMenu
                  //     ? Icon(FOSIcons.kebab_menu,
                  //         size: Constants.kSize16,
                  //         color: context.getColor(AppColor.primary_dark_black))
                  //     : SizedBox(),
                ],
              ),
              Visibility(
                visible: widget.isUnverified,
                child: InkWell(
                  onTap: hasInternet ? () => widget.onVerify?.call() : null,
                  child: Text(
                    "Verify",
                    style: AppFonts.georamaRegular16.copyWith(
                      fontWeight: FontWeight.w500,
                      color: context.getColor(
                        hasInternet
                            ? AppColor.secondary_blue
                            : AppColor.primary_disabled_grey,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(Constants.kSize10),
            child: Divider(
              thickness: Constants.kSize1_2,
              color: kLightGreyColor,
            ),
          )
        ],
      ),
    );
  }
}
