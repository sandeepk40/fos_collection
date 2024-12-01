import "package:dls/colors/app_color.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../../core/utils/date_time_helper.dart";
import "../../../../../common/add_address/presentation/ui/add_address_screen.dart";
import "consent_letter_image_widget.dart";
import "fir_image_copy_widget.dart";
import "govt_letter_image_widget.dart";
import "medical_report_image_widget.dart";
import "notary_agreement_image_widget.dart";
import "supervisor_visit_widget.dart";
import "vehicle_insurance_image_widget.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../disposition_widget_keys.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../../utils/disposition_utils.dart";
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
import "../../bloc/record_ptp_bloc.dart";
import "amount_field_widget.dart";
import "time_dropdown_widget.dart";
import "visit_proof_widget.dart";

class PTPWidgetList extends StatelessWidget {
  PTPWidgetList(
      {required this.listOfControls,
      required this.state,
      required this.onAddNewNumber,
      this.isAllocatedUser = false});

  final List<String> listOfControls;
  final RecordPtpDataState state;
  final Function()? onAddNewNumber;
  final bool? isAllocatedUser;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _getListOfWidgets(listOfControls, context, isAllocatedUser),
    );
  }

  List<Widget> _getListOfWidgets(List<String> listOfControls,
      BuildContext context, bool? isAllocatedUser) {
    List<Widget> widgetList = [];

    for (String control in listOfControls) {
      switch (DispositionUtils.getPtpMomFieldNames(control)) {
        case PTPMoMFields.amount:
          widgetList.add(AmountFieldWidget(
            key: RecordPTPWidgetKeys.amountWidgetKey,
            amount: state.recordPtpEntity?.amount,
            isError: state.fieldError?.amount == kAmountCanNotEmpty,
          ));
          break;
        case PTPMoMFields.ptpDate:
          if (state.recordPtpEntity?.allocatedAccountEntity?.lineOfBusiness ==
                  kBFE &&
              state.recordPtpEntity?.selectDispositionEntity?.name ==
                  kFollowUp) {
            widgetList.add(FollowUpDateCalenderWidget(
              calenderDate: state.recordPtpEntity?.calenderDate,
            ));
          } else {
            widgetList.add(PTPDateWidget(
              key: RecordPTPWidgetKeys.ptpDateWidgetKey,
              dispositionName:
                  state.recordPtpEntity?.selectDispositionEntity?.name,
              date: state.recordPtpEntity?.date,
              ptpDateList: state.recordPtpEntity?.ptpDateList,
            ));
          }
          break;
        case PTPMoMFields.time:
          widgetList.add(TimeDropdownWidget(
            key: RecordPTPWidgetKeys.timeWidgetKey,
            selectedDate: state.recordPtpEntity?.date,
            selectedTime: state.recordPtpEntity?.time,
          ));
          break;
        case PTPMoMFields.chooseAddress:
          widgetList.add(ContactAddressWidget(
            key: RecordPTPWidgetKeys.addressWidgetKey,
            addressEntity:
                state.recordPtpEntity?.allocatedAccountEntity?.addressEntity,
            contactAddressText: state.recordPtpEntity?.contactAddressText,
            onSelectedContactAddress: (selectedIndex) {
              BlocProvider.of<RecordPtpBloc>(context).add(
                RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.address,
                  selectedAddressIndex: selectedIndex,
                ),
              );
            },
            onTapAddAddress: () {
              collectionGlobalNavigatorKey.currentState
                  ?.push(MaterialPageRoute(builder: (context) {
                return AddAddressScreen(
                  addressType: CommonUtils.getAddressTypeNotAdded(state
                          .recordPtpEntity
                          ?.allocatedAccountEntity
                          ?.addressEntity ??
                      []),
                  phoneNumber: CommonUtils.getPrimaryContactNumber(state
                          .recordPtpEntity
                          ?.allocatedAccountEntity
                          ?.contactNumberList ??
                      []),
                  hpaNumber: state.recordPtpEntity?.allocatedAccountEntity
                          ?.loanAccountNumber ??
                      "",
                  clusterId: state
                          .recordPtpEntity?.allocatedAccountEntity?.clusterId ??
                      "",
                  email: state.recordPtpEntity?.allocatedAccountEntity
                          ?.customerEmail ??
                      "",
                );
              })).then((addAdressEntity) {
                if (addAdressEntity != null) {
                  context.read<RecordPtpBloc>().add(
                      UpdateAddContactAddressEvent(
                          isAllocatedUser: isAllocatedUser ?? false));
                }
              });
            },
          ));
          break;
        case PTPMoMFields.addComment:
          widgetList.add(AddCommentWidget(
              key: RecordPTPWidgetKeys.commentsWidgetKey,
              comments: state.recordPtpEntity?.comments));
          break;
        case PTPMoMFields.pleaseMention:
          widgetList.add(PleaseMentionWidget(
              mentionText: state.recordPtpEntity?.mentionText));
          break;
        case PTPMoMFields.proofOfVisitType:
          widgetList.add(VisitProofWidget(state: state));
          break;
        case PTPMoMFields.imageProof:
          widgetList.add(ImageProofWidget(
              selectedProofOfImages:
                  state.recordPtpEntity?.selectedProofOfImages ?? []));
          break;
        case PTPMoMFields.haveYouSeenVehicle:
          widgetList.add(
            HaveYouSeenVehicleWidget(
              key: RecordPTPWidgetKeys.haveYouSeenVehicleWidgetKey,
              state: state,
            ),
          );
          break;
        case PTPMoMFields.superVisorVisit:
          if (state.recordPtpEntity?.isOffline ?? false) {
            if ((state.recordPtpEntity?.allocatedAccountEntity?.srVisitReqStat
                        ?.toLowerCase() ==
                    kPendingRequest.toLowerCase()) ||
                (((state.recordPtpEntity?.allocatedAccountEntity?.srVisitReqStat
                                ?.isNotEmpty ??
                            false) &&
                        state.recordPtpEntity?.allocatedAccountEntity
                                ?.srVisitReqStat
                                ?.toLowerCase() !=
                            kPendingRequest.toLowerCase()) &&
                    DateTimeHelper.isNotExpired(
                        currentDate: DateTime.now(),
                        futureDate: state
                                .recordPtpEntity
                                ?.allocatedAccountEntity
                                ?.srVisitStatusExpDate ??
                            DateTime.now()))) {
              widgetList.add(_getSuperVisorVisitTag(
                  ignoringStatus: true,
                  appColor: AppColor.primary_disabled_grey,
                  selectedSupervisorVisitStatus: true));
            }
          } else {
            if (state.recordPtpEntity?.selectSubDispositionEntity
                    ?.enableSupervisorFlag ==
                true) {
              if (state.recordPtpEntity?.superVisorVisitStatus ==
                      SuperVisorVisitStatusTypes.disable ||
                  state.recordPtpEntity?.superVisorVisitStatus ==
                      SuperVisorVisitStatusTypes.enable) {
                widgetList.add(
                  _getSuperVisorVisitTag(
                      ignoringStatus:
                          state.recordPtpEntity?.superVisorVisitStatus ==
                                  SuperVisorVisitStatusTypes.disable
                              ? true
                              : false,
                      appColor: state.recordPtpEntity?.superVisorVisitStatus ==
                              SuperVisorVisitStatusTypes.disable
                          ? AppColor.primary_disabled_grey
                          : AppColor.secondary_blue,
                      selectedSupervisorVisitStatus:
                          state.recordPtpEntity?.superVisorVisitStatus ==
                                  SuperVisorVisitStatusTypes.disable
                              ? true
                              : state.recordPtpEntity
                                      ?.selectedSupervisorVisitStatus ??
                                  false),
                );
              }
            }
          }
          break;
        case PTPMoMFields.haveYouSeenInsuranceClaimForm:
          widgetList.add(HaveYouSeenInsuranceClaimFormWidget(
            selectedInsuranceClaimFormImages:
                state.recordPtpEntity?.selectedInsuranceClaimFormImages ?? [],
            selectedSeenInsuranceClaimOption:
                state.recordPtpEntity?.selectedInsuranceClaimFormOption,
          ));
          break;
        case PTPMoMFields.haveYouSeenFIR:
          widgetList.add(HaveYouSeenFIRCopyWidget(
            selectedFIRImages: state.recordPtpEntity?.selectedFIRImages ?? [],
            selectedSeenFIROption:
                state.recordPtpEntity?.selectedHaveSeenFIROption,
          ));
          break;
        case PTPMoMFields.deathCertificate:
          widgetList.add(DeathCertificateImageWidget(
            selectedDeathCertificateImages:
                state.recordPtpEntity?.selectedDeathCertificateImages ?? [],
          ));
          break;
        case PTPMoMFields.contactNumber:
          widgetList.add(ContactNumbersWidget(
            isContactVisible: state.isAddNumber ?? false,
            key: RecordPTPWidgetKeys.contactNumberWidgetKey,
            hintText: context.collectionCommonLocalization.selectAContactText,
            contactNumberList: state.recordPtpEntity?.allocatedAccountEntity
                    ?.contactNumberList ??
                [],
            contactNumberText:
                (state.recordPtpEntity?.isUserHasLimitedAccess == true)
                    ? CommonUtils.getMaskedNumber(
                        state.recordPtpEntity?.contactNumberText ?? "")
                    : state.recordPtpEntity?.contactNumberText,
            onSelectedNewNumber: () {
              onAddNewNumber?.call();
            },
            isContactNumberMasked:
                state.recordPtpEntity?.isUserHasLimitedAccess,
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
        case PTPMoMFields.vehicleInsurance:
          widgetList.add(VehicleInsuranceImageWidget(
            selectedVehicleInsuranceImages:
                state.recordPtpEntity?.selectedVehicleInsuranceImages ?? [],
          ));
          break;
        case PTPMoMFields.consentLetter:
          widgetList.add(ConsentLetterImageWidget(
            selectedConsentLetterImages:
                state.recordPtpEntity?.selectedConsentLetterImages ?? [],
          ));
          break;
        case PTPMoMFields.medicalReport:
          widgetList.add(MedicalReportImageWidget(
            selectedMedicalReportImages:
                state.recordPtpEntity?.selectedMedicalReportsImages ?? [],
          ));
          break;
        case PTPMoMFields.fir:
          widgetList.add(Column(
            children: [
              FIRImageCopyWidget(
                  selectedFIRImages:
                      state.recordPtpEntity?.selectedFIRImages ?? [],
                  showDivider: true),
            ],
          ));
          break;
        case PTPMoMFields.notaryAgreement:
          widgetList.add(NotaryAgreementImageWidget(
            selectedNotaryAgreementImages:
                state.recordPtpEntity?.selectedNotaryAgreementImages ?? [],
          ));
          break;
        case PTPMoMFields.govtLetterForVehicleSeize:
          widgetList.add(GovtLetterImageWidget(
            selectedGovtLetterImages:
                state.recordPtpEntity?.selectedGovtLetterImages ?? [],
          ));
          break;
        default:
          // Handle unknown control type or add more cases
          break;
      }
    }
    return widgetList;
  }

  Widget _getSuperVisorVisitTag(
      {required bool ignoringStatus,
      required AppColor appColor,
      required bool selectedSupervisorVisitStatus}) {
    return IgnorePointer(
      ignoring: ignoringStatus,
      child: SuperVisorVisitWidget(
        appColor: appColor,
        selectedSupervisorVisitStatus: selectedSupervisorVisitStatus,
      ),
    );
  }
}
