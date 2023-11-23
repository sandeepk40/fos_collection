import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/account_details/data/model/online_call_request_model.dart";
import "package:fos_collection/features/account_details/presentation/bloc/account_details_bloc.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_colors.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/borrower_details_entity.dart";
import "custom_button.dart";
import "custom_radio_button.dart";
import "package:url_launcher/url_launcher.dart";

class BorrowerContactWidget extends StatefulWidget {
  final BorrowerDetailsEntity borrowerDetailsEntity;
  final ContactActionItemType actionItemType;

  BorrowerContactWidget(this.borrowerDetailsEntity, this.actionItemType);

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
    switch (actionItemType) {
      case ContactActionItemType.call:
        buttonText = kCallNow;
        break;
      case ContactActionItemType.sms:
        buttonText = kSMSNow;
        break;
      case ContactActionItemType.whatsApp:
        buttonText = kSMSNow;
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
              kSelectAContact,
              style: TextStyle(
                  color: context.getColor(AppColor.primary_black),
                  fontWeight: FontWeight.w600,
                  fontSize: 18),
            )),
        CustomRadioButton(
          actualValue: borrowerDetailsEntity.mobileNumber.toString(),
          label: "$kPrimaryContact\n\n${borrowerDetailsEntity.mobileNumber}",
          fontSize: 18.0,
          group: selectedValue,
          radioColor: context.getColor(AppColor.primary_black),
          textColor: context.getColor(AppColor.primary_black),
          onPressed: () => {
            setState(() {
              selectedValue = borrowerDetailsEntity.mobileNumber.toString();
            })
          },
        ),
        const Padding(
          padding: const EdgeInsets.all(10.0),
          child: Divider(
            thickness: 1,
            color: kLightGreyColor,
          ),
        ),
        CustomRadioButton(
          actualValue: borrowerDetailsEntity.altMobileNumber.toString(),
          label:
              "$kAlternateContact\n\n${borrowerDetailsEntity.altMobileNumber}",
          fontSize: 18.0,
          group: selectedValue,
          radioColor: context.getColor(AppColor.primary_black),
          textColor: context.getColor(AppColor.primary_black),
          onPressed: () => {
            setState(() {
              selectedValue = borrowerDetailsEntity.altMobileNumber.toString();
            })
          },
        ),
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
              onPressed: doAction,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> doAction() async {
    if (selectedValue == "") {
      return;
    }
    switch (actionItemType) {
      case ContactActionItemType.call:
        {
          var connectivity = NetworkConnectivityInfo();
          if (await connectivity.isConnected()) {
            context.read<AccountDetailsBloc>().add(onlineCallClickEvent(
                onlineCallRequestModel: OnlineCallRequestModel(
                  k_number: "9600506097",
                  agent_number: "9600506097",
                  caller_id: "9600506097",
                  customer_number: "9791580355",
                )));
          } else {
            var parsedUrl = Uri.parse(kPhoneCallAction + selectedValue);
            await launchUrl(parsedUrl);
          }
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
