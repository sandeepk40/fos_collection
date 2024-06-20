import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/date_time_helper.dart";
import "../../../../disposition_widget_keys.dart";
import "../../../domain/entities/disposition_history_details_entity.dart";
import "../../../domain/entities/disposition_history_field_data.dart";
import "disposition_history_details_field_widget.dart";

class DispositionHistoryDetails extends StatelessWidget {
  final DispositionHistoryDetailsEntity ptpMomHistoryDetailsEntity;

  const DispositionHistoryDetails({
    Key? key,
    required this.ptpMomHistoryDetailsEntity,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(Constants.kPadding20),
        child: Container(
          decoration: BoxDecoration(
            color: context.getColor(AppColor.primary_white),
            borderRadius: BorderRadius.circular(Constants.kSize10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.13),
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(0, 0),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(Constants.kSize20),
            child: Column(
              key: DispositionHistoryDetailsWidgetKeys.ptpfields,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: getHistoryDetailsWidgets(context),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> getHistoryDetailsWidgets(BuildContext context) {
    List<Widget> widgets = [];
    widgets.add(Text(
      "${context.dispositionAndDepositionLocalization.hpa}: ${ptpMomHistoryDetailsEntity.hpaNumber}",
      style: AppFonts.georamaMedium14,
    ));
    widgets.add(Padding(
      padding: const EdgeInsets.only(top: Constants.kSize4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              "${context.dispositionAndDepositionLocalization.modeOfContactText}: ${ptpMomHistoryDetailsEntity.modeOfContact.toLowerCase() == kVisit.toLowerCase() ? kVisit : kCall}",
              style: AppFonts.georamaRegular12,
            ),
          ),
          Text(
            "${DateTimeHelper.changeDateFormatPtpMomHistory(ptpMomHistoryDetailsEntity.createdDate)}",
            style:
                AppFonts.georamaRegular12.copyWith(fontSize: Constants.kSize10),
          ),
        ],
      ),
    ));
    widgets.add(
      Padding(
        padding: const EdgeInsets.only(top: Constants.kSize20),
        child: Divider(thickness: 1, color: AppColors.primaryLightGrey1),
      ),
    );
    for (DispositionHistoryFieldData ptpMomHistoryFieldData
        in ptpMomHistoryDetailsEntity.fieldsData) {
      if (ptpMomHistoryFieldData.attachmentEnity != null &&
          ptpMomHistoryFieldData.attachmentEnity!.isNotEmpty) {
        widgets.add(DispositionHistoryDetailsFieldWidget(
            attachments: ptpMomHistoryFieldData.attachmentEnity,
            fieldKey:
                getFieldTitle(context, ptpMomHistoryFieldData.title) ?? ""));
      } else {
        widgets.add(DispositionHistoryDetailsFieldWidget(
            fieldValue: ptpMomHistoryFieldData.titleValue != null &&
                    ptpMomHistoryFieldData.titleValue is bool
                ? ptpMomHistoryFieldData.titleValue as bool == true
                    ? context.dispositionAndDepositionLocalization.yes
                    : context.dispositionAndDepositionLocalization.no
                : ptpMomHistoryFieldData.titleValue != null &&
                        (ptpMomHistoryFieldData.titleValue as String).isNotEmpty
                    ? ptpMomHistoryFieldData.titleValue
                    : context.dispositionAndDepositionLocalization.na,
            fieldKey:
                getFieldTitle(context, ptpMomHistoryFieldData.title) ?? ""));
      }
    }
    return widgets;
  }

  String? getFieldTitle(BuildContext context, String control) {
    switch (control) {
      case kPersonContacted:
        return context.dispositionAndDepositionLocalization.personContacted;
      case kDisposition:
        return context.dispositionAndDepositionLocalization.disposition;
      case kSubDisposition:
        return context
            .dispositionAndDepositionLocalization.subDispositionHistoryDetails;
      case kAmount:
        return context.dispositionAndDepositionLocalization.ptpAmount;
      case kPtpDate:
        return context.dispositionAndDepositionLocalization.ptpDate;
      case kFollowUpDate:
        return context.dispositionAndDepositionLocalization.followUpDate;
      case kTime:
        return context.dispositionAndDepositionLocalization.ptpTime;
      case kChooseAddress:
        return context.dispositionAndDepositionLocalization.addressVisited;
      case kAddComments:
        return context.dispositionAndDepositionLocalization.comments;
      case kCustomerCriticallyIll:
        return context.dispositionAndDepositionLocalization.medicalReportText;
      case kCustomerHasSubleasedTheVehicle:
        return context.dispositionAndDepositionLocalization.notaryAgreementText;
      case kVehicleSeizedByGovt:
        return context
            .dispositionAndDepositionLocalization.govtLetterForVehicleSeizeText;
      case kVehicleInsurance:
        return context.dispositionAndDepositionLocalization.insuranceImage;
      case kRequestSuperVisorVisit:
        return context
            .dispositionAndDepositionLocalization.requestForSupervisorVisit;
      case kVehicleWith:
        return context.dispositionAndDepositionLocalization.vehicleWithText;
      case kHaveYouSeenVehicle:
        return context
            .dispositionAndDepositionLocalization.haveYouSeenTheVehicleText;
      case kVehicleImage:
        return context.dispositionAndDepositionLocalization.vehicleImageText;
      case kConatctNumber:
        return context.dispositionAndDepositionLocalization.numberContacted;
      case kPleaseMention:
        return context.dispositionAndDepositionLocalization.pleaseMentionText;
      case kImageProof:
        return context.dispositionAndDepositionLocalization.imageProofText;
      case kProofOfVisitType:
        return context.dispositionAndDepositionLocalization.proofOfVisitText;
      case kSeenInsuranceClaimForm:
        return context.dispositionAndDepositionLocalization
            .haveYouSeenTheInsuranceClaimFormText;
      case kInsuranceImage:
        return context.dispositionAndDepositionLocalization.insuranceImage;
      case kFirImage:
        return context.dispositionAndDepositionLocalization.firImage;
      case kHaveYouSeenFIR:
        return context
            .dispositionAndDepositionLocalization.haveYouSeenTheFIRText;
      case kDeathCertificateText:
        return context.dispositionAndDepositionLocalization.deathCertificate;
      case kInsuranceClaimImage:
        return context
            .dispositionAndDepositionLocalization.insuranceClaimFormImage;
      default:
        return "";
    }
  }
}
