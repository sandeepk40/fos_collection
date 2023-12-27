import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "add_comment_widget.dart";
import "../../../../../common/components/contact_address_widget.dart";
import "../../../../../common/components/contact_numbers_widget.dart";
import "death_certificate_image_widget.dart";
import "followup_date_calendar_widget.dart";
import "have_you_seen_fir_copy_widget.dart";
import "have_you_seen_insurance_claim_form_widget.dart";
import "have_you_seen_vehicle_widget.dart";
import "image_proof_widget.dart";
import "please_mention_widget.dart";
import "ptp_date_widget.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../bloc/record_ptp_bloc.dart";
import "amount_field_widget.dart";
import "time_dropdown_widget.dart";
import "visit_proof_widget.dart";

class PTPWidgetList extends StatelessWidget {
  PTPWidgetList({required this.listOfControls, required this.state});

  final List<String> listOfControls;
  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _getListOfWidgets(listOfControls, context),
    );
  }

  List<Widget> _getListOfWidgets(
      List<String> listOfControls, BuildContext context) {
    List<Widget> widgetList = [];

    for (String control in listOfControls) {
      switch (CommonUtils.getPtpMomFieldNames(control)) {
        case PTPMoMFields.amount:
          widgetList.add(AmountFieldWidget(
            amount: state.amount,
          ));
          break;
        case PTPMoMFields.ptpDate:
          if (state.allocatedAccountEntity?.lineOfBusiness == kBFE) {
            widgetList.add(FollowUpDateCalenderWidget(
              calenderDate: state.calenderDate,
            ));
          } else {
            widgetList.add(PTPDateWidget(
              dispositionName: state.selectDispositionEntity?.name,
              date: state.date,
              ptpDateList: state.ptpDateList,
            ));
          }
          break;
        case PTPMoMFields.time:
          widgetList.add(TimeDropdownWidget(
            state: state,
          ));
          break;
        case PTPMoMFields.chooseAddress:
          widgetList.add(ContactAddressWidget(
            addressEntity: state.allocatedAccountEntity?.addressEntity,
            contactAddressText: state.contactAddressText,
            onSelectedContactAddress: (selectedIndex){
              BlocProvider.of<RecordPtpBloc>(context).add(
                RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.address,
                  selectedAddressIndex: selectedIndex,
                ),
              );
            },
          ));
          break;
        case PTPMoMFields.addComment:
          widgetList.add(AddCommentWidget(comments: state.comments));
          break;
        case PTPMoMFields.pleaseMention:
          widgetList.add(PleaseMentionWidget(state: state));
          break;
        case PTPMoMFields.proofOfVisitType:
          widgetList.add(VisitProofWidget(state: state));
          break;
        case PTPMoMFields.imageProof:
          widgetList.add(ImageProofWidget(
            state: state,
          ));
          break;
        case PTPMoMFields.haveYouSeenVehicle:
          widgetList.add(
            HaveYouSeenVehicleWidget(state: state),
          );
          break;
        case PTPMoMFields.superVisorVisit:
          //widgetList.add(SuperVisorVisitWidget(state: state));
          break;
        case PTPMoMFields.haveYouSeenInsuranceClaimForm:
          widgetList.add(HaveYouSeenInsuranceClaimFormWidget(
            selectedInsuranceClaimFormImages:
                state.selectedInsuranceClaimFormImages,
            selectedSeenInsuranceClaimOption:
                state.selectedSeenInsuranceClaimOption,
          ));
          break;
        case PTPMoMFields.haveYouSeenFIR:
          widgetList.add(HaveYouSeenFIRCopyWidget(
            selectedFIRImages: state.selectedFIRImages,
            selectedSeenFIROption: state.selectedSeenFIROption,
          ));
          break;
        case PTPMoMFields.deathCertificate:
          widgetList.add(DeathCertificateImageWidget(
            selectedDeathCertificateImages:
                state.selectedDeathCertificateImages,
          ));
          break;
        case PTPMoMFields.contactNumber:
          widgetList.add(ContactNumbersWidget(
            contactNumberList:
                state.allocatedAccountEntity?.contactNumberList ?? [],
            contactNumberText: state.contactNumberText,
            onSelectedContactNumber: (selectedIndex) {
              BlocProvider.of<RecordPtpBloc>(context).add(
                RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.contact,
                  selectedContactNumberIndex: selectedIndex,
                ),
              );
            },
          ));
          break;
        default:
          // Handle unknown control type or add more cases
          break;
      }
    }
    return widgetList;
  }
}
