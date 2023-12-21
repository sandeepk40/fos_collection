import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../core/constants/app_colors.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../features/account_details/presentation/ui/components/custom_button.dart";
import "../../features/account_details/presentation/ui/components/custom_radio_button.dart";
import "../entity/contact_number_entity.dart";

class ContactListBottomSheet extends StatelessWidget {
  ContactListBottomSheet(
      {super.key,
      this.contactNumberListEntity,
      this.onCallButtonTap,
      this.selectedContactNumberNotifier,
      this.selectedContactNumber = "",
      this.id = ""});

  final List<ContactNumberEntity>? contactNumberListEntity;
  final Function(String? selectContact)? onCallButtonTap;
  late ValueNotifier<String>? selectedContactNumberNotifier;
  String? selectedContactNumber;
  String? id;
  @override
  Widget build(BuildContext context) {
    selectedContactNumberNotifier = ValueNotifier<String>("");
    return ValueListenableBuilder<String>(
        valueListenable: selectedContactNumberNotifier!,
        builder: (context, value, child) {
          return SingleChildScrollView(
            child: Wrap(
              children: [
                Padding(
                    padding: EdgeInsets.fromLTRB(
                        Constants.kSize10,
                        Constants.kSize24,
                        Constants.kSize10,
                        Constants.kSize24),
                    child: Text(
                      kSelectAContact,
                      style: TextStyle(
                          color: context.getColor(AppColor.primary_black),
                          fontWeight: FontWeight.w600,
                          fontSize: Constants.kSize18),
                    )),
                ListView.builder(
                    shrinkWrap: true,
                    itemCount: contactNumberListEntity?.length,
                    itemBuilder: (BuildContext context, int index) {
                      ContactNumberEntity entity =
                          contactNumberListEntity![index];
                      return Wrap(
                        children: [
                          CustomRadioButton(
                            isSubtitleVisible:
                                entity.isContactNumberValid == true,
                            subTitleWidget: Padding(
                              padding: const EdgeInsets.only(
                                  top: Constants.kPadding12),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.warning,
                                    color: AppColors.darkErrorRed,
                                  ),
                                  Text(
                                    kWrongContactNumber,
                                    style: TextStyle(
                                        color: AppColors.darkErrorRed,
                                        fontWeight: FontWeight.bold),
                                  )
                                ],
                              ),
                            ),
                            actualValue: entity.id?.toString() ?? "",
                            label: entity.type == kPrimaryNumber
                                ? "$kPrimaryContact\n\n${entity.phoneNumber}"
                                : "$kAlternateContact\n\n${entity.phoneNumber}",
                            fontSize: Constants.kSize18,
                            group: id ?? "",
                            radioColor:
                                context.getColor(AppColor.primary_black),
                            textColor: context.getColor(AppColor.primary_black),
                            onPressed: () => {
                              selectedContactNumberNotifier?.value =
                                  entity.id?.toString() ?? "",
                              selectedContactNumber = entity.phoneNumber!,
                              id = entity.id?.toString() ?? ""
                            },
                          ),
                          const Padding(
                            padding: const EdgeInsets.all(Constants.kSize10),
                            child: Divider(
                              thickness: Constants.kSize1,
                              color: kLightGreyColor,
                            ),
                          ),
                        ],
                      );
                    }),
                Padding(
                  padding: const EdgeInsets.all(Constants.kSize10),
                  child: SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      borderColor: kLightGreyColor,
                      label: kCallNow,
                      style: TextStyle(
                          color: context.getColor(AppColor.primary_white)),
                      backgroundColor: MaterialStateColor.resolveWith(
                          (states) => context.getColor(AppColor.primary_black)),
                      onPressed: () {
                        if (selectedContactNumber?.isNotEmpty == true) {
                          onCallButtonTap!(selectedContactNumber);
                          Navigator.pop(context);
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }
}
