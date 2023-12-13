import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart";

import "../../../../../core/constants/app_colors.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../account_details/presentation/ui/components/custom_button.dart";
import "../../../../account_details/presentation/ui/components/custom_radio_button.dart";
import "../../bloc/allocated_accounts_bloc.dart";

class ContactListBottomSheet extends StatefulWidget {
  const ContactListBottomSheet({super.key, this.contactNumberListEntity});

  final List<ContactNumberEntity>? contactNumberListEntity;

  @override
  State<ContactListBottomSheet> createState() => _ContactListBottomSheetState();
}

class _ContactListBottomSheetState extends State<ContactListBottomSheet> {
  String selectedContactNumberType = "";
  String selectedContactNumber = "";
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
            padding: EdgeInsets.fromLTRB(Constants.kSize10, Constants.kSize24,
                Constants.kSize10, Constants.kSize24),
            child: Text(
              kSelectAContact,
              style: TextStyle(
                  color: context.getColor(AppColor.primary_black),
                  fontWeight: FontWeight.w600,
                  fontSize: Constants.kSize18),
            )),
        Expanded(
          child: ListView.builder(
              shrinkWrap: true,
              itemCount: widget.contactNumberListEntity?.length,
              itemBuilder: (BuildContext context, int index) {
                ContactNumberEntity entity =
                    widget.contactNumberListEntity![index];
                return Wrap(
                  children: [
                    CustomRadioButton(
                      actualValue: entity.primaryBorrowerContactNumberType,
                      label:  entity.primaryBorrowerContactNumberType ==
                          kPrimaryNumber
                          ? "$kPrimaryContact\n\n${entity.contactNumber}"
                          : "$kAlternateContact\n\n${entity.contactNumber}",
                      fontSize: Constants.kSize18,
                      group: selectedContactNumberType,
                      radioColor: context.getColor(AppColor.primary_black),
                      textColor: context.getColor(AppColor.primary_black),
                      onPressed: () => {
                        setState(() {
                          selectedContactNumberType =
                              entity.primaryBorrowerContactNumberType!;
                          selectedContactNumber = entity.contactNumber!;
                        })
                      },
                    ),
                    Visibility(
                        visible: entity.invalidContactNumber == true,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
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
                        )),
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
        ),
        Padding(
          padding: const EdgeInsets.all(Constants.kSize10),
          child: SizedBox(
            width: double.infinity,
            child: CustomButton(
              borderColor: kLightGreyColor,
              label: kCallNow,
              style: TextStyle(color: context.getColor(AppColor.primary_white)),
              backgroundColor: MaterialStateColor.resolveWith(
                  (states) => context.getColor(AppColor.primary_black)),
              onPressed: () {
                if (selectedContactNumber.isNotEmpty) {
                  context.read<AllocatedAccountsBloc>().add(
                      OnlineOfflineContactsCallEvent(
                          selectedContactNumber: selectedContactNumber));
                  Navigator.pop(context);
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
