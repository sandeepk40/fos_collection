import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";

class LinkedLoanContactBottomSheet extends StatelessWidget {
  LinkedLoanContactBottomSheet({
    super.key,
    this.contactNumberListEntity,
    this.onCallButtonTap,
  });

  final List<ContactNumberEntity>? contactNumberListEntity;
  final Function(String? selectContact)? onCallButtonTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          vertical: Constants.kPadding16, horizontal: Constants.kPadding18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(context.collectionCommonLocalization.selectAContactText,
                  style: Theme.of(context).textTheme.displayLarge),
              Spacer(),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  FOSIcons.close,
                  color: context.getColor(AppColor.primary_shadow_black),
                  size: Constants.kSize24,
                ),
              ),
              const SizedBox(width: Constants.kSize12),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: Constants.kSize20),
            child: Divider(
              thickness: Constants.kSize1,
              color: context.getColor(AppColor.primary_light_grey1),
            ),
          ),
          Expanded(
              child: _GetContactListWidget(
                  contactNumberListEntity: contactNumberListEntity,
                  selectContactFromList: (selectedContact) {
                    if (selectedContact?.isNotEmpty ?? false) {
                      onCallButtonTap!(selectedContact);
                      Navigator.pop(context);
                    }
                  })),
        ],
      ),
    );
  }
}

class _GetContactListWidget extends StatelessWidget {
  _GetContactListWidget({
    this.contactNumberListEntity,
    this.selectContactFromList,
  });

  final List<ContactNumberEntity>? contactNumberListEntity;
  final Function(String?)? selectContactFromList;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        itemCount: contactNumberListEntity?.length,
        padding: const EdgeInsets.only(left: Constants.kPadding18),
        itemBuilder: (BuildContext context, int index) {
          ContactNumberEntity entity = contactNumberListEntity![index];
          return Padding(
            padding: EdgeInsets.only(bottom: Constants.kSize20),
            child: Column(
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        selectContactFromList!.call(entity.phoneNumber);
                      },
                      child: Icon(
                        FOSIcons.phone_icon,
                        color: context.getColor(AppColor.primary_shadow_black),
                        size: Constants.kSize18,
                      ),
                    ),
                    const SizedBox(width: Constants.kSize20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entity.type == kPrimaryNumber
                              ? "${context.allocatedAccountLocalization.primaryContactText} ${entity.contactIndex != 0 ? entity.contactIndex : ""}"
                              : "${context.allocatedAccountLocalization.alternateContactText} ${entity.contactIndex}",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: Constants.kSize10),
                        Text(
                          "${entity.phoneNumber}",
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                      ],
                    ),
                    Spacer(),
                    if (!(entity.isMainContact ?? true))
                      Icon(
                        FOSIcons.link,
                        color: context.getColor(AppColor.primary_shadow_black),
                        size: Constants.kSize24,
                      ),
                  ],
                ),
                Visibility(
                  visible: entity.isInvalidContactNumber ?? false,
                  child: Padding(
                    padding: const EdgeInsets.only(
                        top: Constants.kPadding4, left: Constants.kPadding32),
                    child: Row(
                      children: [
                        Icon(
                          Icons.warning_amber_outlined,
                          color: context.getColor(AppColor.dark_error_red),
                          size: Constants.kSize18,
                        ),
                        SizedBox(width: Constants.kSize4),
                        Text(
                            context.allocatedAccountLocalization
                                .wrongContactNumberText,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: context
                                        .getColor(AppColor.dark_error_red)))
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }
}
