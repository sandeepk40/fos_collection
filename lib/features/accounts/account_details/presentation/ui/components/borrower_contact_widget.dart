import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_colors.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../bloc/account_details_bloc.dart";
import "../../../domain/entities/borrower_details_entity.dart";
import "../../../../../../core/components/custom_button.dart";
import "../../../../../../core/components/custom_radio_button.dart";

class BorrowerContactWidget extends StatefulWidget {
  final BorrowerDetailsEntity borrowerDetailsEntity;
  final ContactActionItemType actionItemType;
  final Function(ContactActionItemType actionItemType, String? mobileNumber)?
      onCallButtonTapped;

  BorrowerContactWidget(
      {required this.borrowerDetailsEntity,
      required this.actionItemType,
      this.onCallButtonTapped});

  @override
  BorrowerContactWidgetState createState() =>
      BorrowerContactWidgetState(borrowerDetailsEntity, actionItemType);
}

class BorrowerContactWidgetState extends State<BorrowerContactWidget> {
  final BorrowerDetailsEntity borrowerDetailsEntity;

  BorrowerContactWidgetState(this.borrowerDetailsEntity, this.actionItemType);

  String selectedValue = "";
  ContactActionItemType actionItemType;

  @override
  Widget build(BuildContext context) {
    String buttonText = "";
    String mobile_number = borrowerDetailsEntity.isIndividual
        ? borrowerDetailsEntity.mobileNumber.toString()
        : borrowerDetailsEntity.representativeMobileNo.toString();
    String alt_mobile_number = borrowerDetailsEntity.isIndividual
        ? borrowerDetailsEntity.altMobileNumber.toString()
        : borrowerDetailsEntity.officePhoneNo.toString();
    switch (actionItemType) {
      case ContactActionItemType.call:
        buttonText = context.allocatedAccountLocalization.callNowText;
        break;
      case ContactActionItemType.sms:
        buttonText = context.allocatedAccountLocalization.smsNowText;
        break;
      case ContactActionItemType.whatsApp:
        buttonText = context.allocatedAccountLocalization.whatsappNowText;
        break;
      case ContactActionItemType.location:
        // TODO: Handle this case.
        break;
      case ContactActionItemType.viewStatCard:
        // TODO: Handle this case.
        break;
      case ContactActionItemType.recordPTPMOM:
        // TODO: Handle this case.
        break;
      case ContactActionItemType.collectPayment:
        // TODO: Handle this case.
        break;
      case ContactActionItemType.paymentLink:
        // TODO: Handle this case.
        break;
    }
    return Wrap(
      children: [
        Padding(
            padding: const EdgeInsets.fromLTRB(10, 25, 10, 25),
            child: Text(
              context.collectionCommonLocalization.selectAContactText,
              style: TextStyle(
                  color: context.getColor(AppColor.primary_black),
                  fontWeight: FontWeight.w600,
                  fontSize: 18),
            )),
        CustomRadioButton(
          actualValue: mobile_number,
          label: "${context.allocatedAccountLocalization.primaryContactText}\n\n$mobile_number",
          fontSize: 18.0,
          group: selectedValue,
          radioColor: context.getColor(AppColor.primary_black),
          textColor: context.getColor(AppColor.primary_black),
          onPressed: () => {
            setState(() {
              selectedValue = mobile_number;
            })
          },
        ),
        Visibility(
            visible: borrowerDetailsEntity.contactNumbers
                    ?.firstWhere(
                        (element) => element.phoneNumber == mobile_number)
                    .isContactNumberValid ==
                true,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.warning,
                  color: AppColors.darkErrorRed,
                ),
                Text(
                  context.allocatedAccountLocalization.wrongContactNumberText,
                  style: TextStyle(
                      color: AppColors.darkErrorRed,
                      fontWeight: FontWeight.bold),
                )
              ],
            )),
        const Padding(
          padding: const EdgeInsets.all(10.0),
          child: Divider(
            thickness: 1,
            color: kLightGreyColor,
          ),
        ),
        CustomRadioButton(
          actualValue: alt_mobile_number,
          label: "${context.allocatedAccountLocalization.alternateContactText}\n\n$alt_mobile_number",
          fontSize: 18.0,
          group: selectedValue,
          radioColor: context.getColor(AppColor.primary_black),
          textColor: context.getColor(AppColor.primary_black),
          onPressed: () => {
            setState(() {
              selectedValue = alt_mobile_number;
            })
          },
        ),
        Visibility(
            visible: borrowerDetailsEntity.contactNumbers
                    ?.firstWhere(
                        (element) => element.phoneNumber == mobile_number)
                    .isContactNumberValid ==
                true,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.warning,
                  color: AppColors.darkErrorRed,
                ),
                Text(
                  context.allocatedAccountLocalization.wrongContactNumberText,
                  style: TextStyle(
                      color: AppColors.darkErrorRed,
                      fontWeight: FontWeight.bold),
                )
              ],
            )),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: SizedBox(
            width: double.infinity,
            child: CustomButton(
              borderColor: kLightGreyColor,
              label: buttonText,
              style: TextStyle(color: context.getColor(AppColor.primary_white)),
              backgroundColor: MaterialStateColor.resolveWith(
                  (states) => context.getColor(AppColor.primary_black)),
              onPressed: () {
                if (selectedValue.isNotEmpty) {
                  widget.onCallButtonTapped!(
                      widget.actionItemType, selectedValue);
                  Navigator.pop(context);
                }
              },
            ),
          ),
        ),
      ],
    );
    /* return BlocConsumer<AccountDetailsBloc, AccountDetailsState>(
        listener: (context, state) {
      if (state is SelectedCustomerNumber) {
        if (state.actionType == ContactActionItemType.call) {
          context
              .read<AccountDetailsBloc>()
              .add(OnlineCallClickEvent(customerNumber: state.customerNumber));
        }
      }
    }, builder: (context, state) {

    });*/
  }

  Future<void> doAction() async {
    if (selectedValue == "") {
      return;
    }
    switch (actionItemType) {
      case ContactActionItemType.call:
        {
          context.read<AccountDetailsBloc>().add(DecideOnlineCall(
              borrowerDetailsEntity: borrowerDetailsEntity,
              contactActionItemType: actionItemType));
        }
        break;
      case ContactActionItemType.whatsApp:
        // TODO: Handle this case.
        break;
      case ContactActionItemType.sms:
        // TODO: Handle this case.
        break;
      case ContactActionItemType.location:
        // TODO: Handle this case.
        break;
      case ContactActionItemType.viewStatCard:
        // TODO: Handle this case.
        break;
      case ContactActionItemType.recordPTPMOM:
        // TODO: Handle this case.
        break;
      case ContactActionItemType.collectPayment:
        // TODO: Handle this case.
        break;
      case ContactActionItemType.paymentLink:
        // TODO: Handle this case.
        break;
    }
  }
}
