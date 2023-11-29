import "package:database/leads/leads_database_connector.dart";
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
          actualValue: borrowerDetailsEntity.isIndividual
              ? borrowerDetailsEntity.mobileNumber.toString()
              : borrowerDetailsEntity.representativeMobileNo.toString(),
          label:
              "$kPrimaryContact\n\n${borrowerDetailsEntity.isIndividual ? borrowerDetailsEntity.mobileNumber : borrowerDetailsEntity.representativeMobileNo}",
          fontSize: 18.0,
          group: selectedValue,
          radioColor: context.getColor(AppColor.primary_black),
          textColor: context.getColor(AppColor.primary_black),
          onPressed: () => {
            setState(() {
              selectedValue = borrowerDetailsEntity.isIndividual
                  ? borrowerDetailsEntity.mobileNumber.toString()
                  : borrowerDetailsEntity.representativeMobileNo.toString();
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
          actualValue: borrowerDetailsEntity.isIndividual
              ? borrowerDetailsEntity.altMobileNumber.toString()
              : borrowerDetailsEntity.officePhoneNo,
          label:
              "$kAlternateContact\n\n${borrowerDetailsEntity.isIndividual ? borrowerDetailsEntity.altMobileNumber : borrowerDetailsEntity.officePhoneNo}",
          fontSize: 18.0,
          group: selectedValue,
          radioColor: context.getColor(AppColor.primary_black),
          textColor: context.getColor(AppColor.primary_black),
          onPressed: () => {
            setState(() {
              selectedValue = borrowerDetailsEntity.isIndividual
                  ? borrowerDetailsEntity.altMobileNumber.toString()
                  : borrowerDetailsEntity.officePhoneNo.toString();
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
    LeadsDatabaseConnector _databaseConnector = LeadsDatabaseConnectorImpl(buildNumber: 1);
    var list = _databaseConnector.queryAllLeads();
    var agentnumber = list.first.mobileNumber;
    switch (actionItemType) {
      case ContactActionItemType.call:
        {
          var connectivity = NetworkConnectivityInfo();
          if (await connectivity.isConnected()) {
            if(validNumber(agentnumber) && validNumber(selectedValue)){
            context.read<AccountDetailsBloc>().add(onlineCallClickEvent(
                onlineCallRequestModel: OnlineCallRequestModel(
                  k_number: agentnumber.length == 10 ? "+91"+agentnumber : agentnumber,
                  agent_number: agentnumber.length == 10 ? "+91"+agentnumber : agentnumber,
                  caller_id: agentnumber.length == 10 ? "+91"+agentnumber : agentnumber,
                  customer_number: selectedValue.length == 10 ? "+91"+selectedValue : selectedValue,
                )));
            }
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


bool validNumber(String number){
  return number.length >= 10;
}

