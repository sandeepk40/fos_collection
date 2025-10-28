import "package:dls/colors/app_color.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "sme_consent_letter_image_widget.dart";
import "sme_govt_letter_image_widget.dart";
import "sme_have_you_seen_insurance_claim_form_widget.dart";
import "sme_notary_agreement_image_widget.dart";
import "sme_supervisor_visit_widget.dart";
import "sme_death_certificate_image_widget.dart";
import "package:intl/intl.dart";

import "../../../../../../../../core/collection_enums.dart";
import "../../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../../core/constants/app_route.dart";
import "../../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../../core/utils/common_utils.dart";
import "../../../../../../../../core/utils/date_time_helper.dart";
import "../../../../../../../add_contact/verify_number/presentation/ui/screens/otp_screen_add_contact.dart";
import "../../../../../../../common/add_address/presentation/ui/add_address_screen.dart";
import "../../../../../../../common/components/contact_address_widget.dart";
import "../../../../../../../common/components/contact_numbers_widget.dart";
import "../../../../../../../disposition/disposition_widget_keys.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/govt_letter_image_widget.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/notary_agreement_image_widget.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/please_mention_widget.dart";
import "../../../../../../../payment/presentation/ui/collect_payment_screen.dart";
// ignore: unused_import
import "../../../../../../../payment/presentation/ui/components/type_of_mobile_number_widget.dart";
import "../../../utils/sme_disposition_utils.dart";
import "../../bloc/sme_record_ptp_bloc.dart";
import "sme_add_comment_widget.dart";
import "sme_amount_field_widget.dart";
import "sme_fir_image_copy_widget.dart";
import "sme_followup_date_calendar_widget.dart";
import "sme_have_you_seen_collateral_widget.dart";
import "sme_have_you_seen_fir_copy_widget.dart";
import "sme_image_proof_widget.dart";
import "sme_medical_report_image_widget.dart";
import "sme_ptp_date_widget.dart";
import "sme_time_dropdown_widget.dart";
import "sme_vehicle_insurance_image_widget.dart";
import "sme_visit_proof_widget.dart";

class SmePTPWidgetList extends StatefulWidget {
  SmePTPWidgetList({
    required this.listOfControls,
    required this.state,
    this.isAllocatedUser = false,
  });

  final List<String> listOfControls;
  final SmeRecordPtpDataState state;
  final bool? isAllocatedUser;

  @override
  State<SmePTPWidgetList> createState() => _PTPWidgetListState();
}

class _PTPWidgetListState extends State<SmePTPWidgetList> {
  TypeOfMobileNumber _typeOfMobileNumber = TypeOfMobileNumber.verified;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: _getListOfWidgets(
          widget.listOfControls, context, widget.isAllocatedUser),
    );
  }

  bool _hasUnverifiedContact() {
    return widget
            .state.recordPtpEntity?.allocatedAccountEntity?.contactNumberList
            ?.any((element) => element.isUnverified ?? false) ??
        false;
  }

  List<Widget> _getListOfWidgets(List<String> listOfControls,
      BuildContext context, bool? isAllocatedUser) {
    List<Widget> widgetList = [];

    for (String control in listOfControls) {
      switch (SmeDispositionUtils.getPtpMomFieldNames(control)) {
        case PTPMoMFields.amount:
          widgetList.add(SmeAmountFieldWidget(
            key: RecordPTPWidgetKeys.amountWidgetKey,
            amount: widget.state.recordPtpEntity?.amount,
            isError: widget.state.fieldError?.amount == kAmountCanNotEmpty,
          ));
          break;
        case PTPMoMFields.haveYouSeenCollateral:
          widgetList.add(
            SmeHaveYouSeenCollateralWidget(
              key: RecordPTPWidgetKeys.haveYouSeenCollateralWidgetKey,
              state: widget.state,
            ),
          );
          break;
        case PTPMoMFields.ptpDate:
          if (widget.state.recordPtpEntity?.selectDispositionEntity?.name ==
                  kFollowUp ||
              widget.state.recordPtpEntity?.selectDispositionEntity?.name ==
                  kPromiseToPayBranch ||
              widget.state.recordPtpEntity?.selectDispositionEntity?.name ==
                  kPromiseToPay) {
            widgetList.add(SmeFollowUpDateCalenderWidget(
              calenderDate: widget.state.recordPtpEntity?.calenderDate,
              dispositionEntityName:
                  widget.state.recordPtpEntity?.selectDispositionEntity?.name ??
                      "",
            ));
          } else {
            widgetList.add(SmePTPDateWidget(
              key: RecordPTPWidgetKeys.ptpDateWidgetKey,
              dispositionName:
                  widget.state.recordPtpEntity?.selectDispositionEntity?.name,
              date: widget.state.recordPtpEntity?.date,
              ptpDateList: widget.state.recordPtpEntity?.ptpDateList,
            ));
          }
          break;
        case PTPMoMFields.time:
          DateFormat dateFormat = DateFormat("dd-MM-yyyy");
          widgetList.add(SmeTimeDropdownWidget(
            key: RecordPTPWidgetKeys.timeWidgetKey,
            selectedDate: widget.state.recordPtpEntity?.calenderDate != null
                ? dateFormat
                    .parse(widget.state.recordPtpEntity?.calenderDate ?? "")
                : DateTime.now(),
            selectedTime: widget.state.recordPtpEntity?.time,
          ));
          break;
        case PTPMoMFields.chooseAddress:
          widgetList.add(ContactAddressWidget(
            isSmeAccount: true,
            key: RecordPTPWidgetKeys.addressWidgetKey,
            addressEntity: widget
                .state.recordPtpEntity?.allocatedAccountEntity?.addressEntity,
            contactAddressText:
                widget.state.recordPtpEntity?.contactAddressText,
            onSelectedContactAddress: (selectedIndex) {
              BlocProvider.of<SmeRecordPtpBloc>(context).add(
                RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.address,
                  selectedAddressIndex: selectedIndex,
                ),
              );
            },
            onTapAddAddress: () {
              collectionGlobalNavigatorKey.currentState
                  ?.push(MaterialPageRoute(
                      settings:
                          RouteSettings(name: AppRouteNames.addAddressScreen),
                      builder: (context) {
                        return AddAddressScreen(
                          addressType: CommonUtils.getAddressTypeNotAdded(widget
                                  .state
                                  .recordPtpEntity
                                  ?.allocatedAccountEntity
                                  ?.addressEntity ??
                              []),
                          phoneNumber: CommonUtils.getPrimaryContactNumber(
                              widget
                                      .state
                                      .recordPtpEntity
                                      ?.allocatedAccountEntity
                                      ?.contactNumberList ??
                                  []),
                          hpaNumber: widget.state.recordPtpEntity
                                  ?.allocatedAccountEntity?.loanAccountNumber ??
                              "",
                          clusterId: widget.state.recordPtpEntity
                                  ?.allocatedAccountEntity?.clusterId ??
                              "",
                          email: widget.state.recordPtpEntity
                                  ?.allocatedAccountEntity?.customerEmail ??
                              "",
                        );
                      }))
                  .then((addAdressEntity) {
                if (addAdressEntity != null) {
                  context.read<SmeRecordPtpBloc>().add(
                      UpdateAddContactAddressEvent(
                          isAllocatedUser: isAllocatedUser ?? false));
                }
              });
            },
          ));
          break;
        case PTPMoMFields.addComment:
          widgetList.add(SmeAddCommentWidget(
              key: RecordPTPWidgetKeys.commentsWidgetKey,
              comments: widget.state.recordPtpEntity?.comments));
          break;
        case PTPMoMFields.pleaseMention:
          widgetList.add(PleaseMentionWidget(
              mentionText: widget.state.recordPtpEntity?.mentionText));
          break;
        case PTPMoMFields.proofOfVisitType:
          widgetList.add(SmeVisitProofWidget(state: widget.state));
          break;
        case PTPMoMFields.imageProof:
          widgetList.add(SmeImageProofWidget(
              selectedProofOfImages:
                  widget.state.recordPtpEntity?.selectedProofOfImages ?? []));
          break;
        case PTPMoMFields.haveYouSeenVehicle:
          widgetList.add(
            SmeHaveYouSeenCollateralWidget(
              key: RecordPTPWidgetKeys.haveYouSeenVehicleWidgetKey,
              state: widget.state,
            ),
          );
          break;

          if (widget.state.recordPtpEntity?.isOffline ?? false) {
            if ((widget.state.recordPtpEntity?.allocatedAccountEntity
                        ?.srVisitReqStat
                        ?.toLowerCase() ==
                    kPendingRequest.toLowerCase()) ||
                (((widget.state.recordPtpEntity?.allocatedAccountEntity
                                ?.srVisitReqStat?.isNotEmpty ??
                            false) &&
                        widget.state.recordPtpEntity?.allocatedAccountEntity
                                ?.srVisitReqStat
                                ?.toLowerCase() !=
                            kPendingRequest.toLowerCase()) &&
                    DateTimeHelper.isNotExpired(
                        currentDate: DateTime.now(),
                        futureDate: widget
                                .state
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
            if (widget.state.recordPtpEntity?.selectSubDispositionEntity
                    ?.enableSupervisorFlag ==
                true) {
              if (widget.state.recordPtpEntity?.superVisorVisitStatus ==
                      SuperVisorVisitStatusTypes.disable ||
                  widget.state.recordPtpEntity?.superVisorVisitStatus ==
                      SuperVisorVisitStatusTypes.enable) {
                widgetList.add(
                  _getSuperVisorVisitTag(
                      ignoringStatus:
                          widget.state.recordPtpEntity?.superVisorVisitStatus ==
                                  SuperVisorVisitStatusTypes.disable
                              ? true
                              : false,
                      appColor:
                          widget.state.recordPtpEntity?.superVisorVisitStatus ==
                                  SuperVisorVisitStatusTypes.disable
                              ? AppColor.primary_disabled_grey
                              : AppColor.secondary_blue,
                      selectedSupervisorVisitStatus:
                          widget.state.recordPtpEntity?.superVisorVisitStatus ==
                                  SuperVisorVisitStatusTypes.disable
                              ? true
                              : widget.state.recordPtpEntity
                                      ?.selectedSupervisorVisitStatus ??
                                  false),
                );
              }
            }
          }
          break;
        case PTPMoMFields.haveYouSeenInsuranceClaimForm:
          widgetList.add(SmeHaveYouSeenInsuranceClaimFormWidget(
            selectedInsuranceClaimFormImages: widget
                    .state.recordPtpEntity?.selectedInsuranceClaimFormImages ??
                [],
            selectedSeenInsuranceClaimOption:
                widget.state.recordPtpEntity?.selectedInsuranceClaimFormOption,
          ));
          break;
        case PTPMoMFields.haveYouSeenFIR:
          widgetList.add(SmeHaveYouSeenFIRCopyWidget(
            selectedFIRImages:
                widget.state.recordPtpEntity?.selectedFIRImages ?? [],
            selectedSeenFIROption:
                widget.state.recordPtpEntity?.selectedHaveSeenFIROption,
          ));
          break;
        case PTPMoMFields.deathCertificate:
          widgetList.add(SmeDeathCertificateImageWidget(
            state: widget.state,
          ));
          break;
        case PTPMoMFields.contactNumber:
          widgetList.add(
            ContactNumbersWidget(
              isSmeAccount: true,
              isContactVisible: widget.state.isAddNumber ?? false,
              key: RecordPTPWidgetKeys.contactNumberWidgetKey,
              hintText: context.collectionCommonLocalization.selectAContactText,
              contactNumberList: widget.state.recordPtpEntity
                      ?.allocatedAccountEntity?.contactNumberList ??
                  [],
              contactNumberText:
                  (widget.state.recordPtpEntity?.isUserHasLimitedAccess == true)
                      ? CommonUtils.getMaskedNumber(
                          widget.state.recordPtpEntity?.contactNumberText ?? "")
                      : widget.state.recordPtpEntity?.contactNumberText,
              isContactNumberMasked:
                  widget.state.recordPtpEntity?.isUserHasLimitedAccess,
              onSelectedContactNumber: (selectedIndex) {
                widget.state.recordPtpEntity?.isContactUnverified =
                    _typeOfMobileNumber == TypeOfMobileNumber.unverified
                        ? true
                        : false;
                BlocProvider.of<SmeRecordPtpBloc>(context).add(
                  RecordPtpFieldChangeEvent(
                    selectField: RecordPtpFieldSelect.contact,
                    selectedContactNumberIndex: selectedIndex,
                  ),
                );
              },
              onVerify: (ContactNumberEntity contactNumberEntity) {
                collectionGlobalNavigatorKey.currentState?.pop();
                collectionGlobalNavigatorKey.currentState?.push(
                  MaterialPageRoute(
                    settings: RouteSettings(
                        name: AppRouteNames.otpForAddContactScreen),
                    builder: (context) {
                      return OtpForAddContactScreen(
                        mobileNumber: contactNumberEntity.phoneNumber ?? "",
                        hpaNumber: widget.state.recordPtpEntity
                                ?.allocatedAccountEntity?.loanAccountNumber ??
                            "",
                        contactNumberEntity: widget.state.recordPtpEntity
                                ?.allocatedAccountEntity?.contactNumberList ??
                            [],
                        primaryAddressEntity: CommonUtils.getPrimaryAddress(
                            widget.state.recordPtpEntity?.allocatedAccountEntity
                                    ?.addressEntity ??
                                []),
                        primaryMobileNumber:
                            CommonUtils.getPrimaryContactNumber(
                          widget.state.recordPtpEntity?.allocatedAccountEntity
                                  ?.contactNumberList ??
                              [],
                        ),
                        verify: true,
                        isUnverified: false,
                      );
                    },
                  ),
                );
              },
            ),
          );
          break;
        case PTPMoMFields.vehicleInsurance:
          widgetList.add(SmeVehicleInsuranceImageWidget(
            selectedVehicleInsuranceImages:
                widget.state.recordPtpEntity?.selectedVehicleInsuranceImages ??
                    [],
          ));
          break;
        case PTPMoMFields.consentLetter:
          widgetList.add(SmeConsentLetterImageWidget(
            selectedConsentLetterImages:
                widget.state.recordPtpEntity?.selectedConsentLetterImages ?? [],
          ));
          break;
        case PTPMoMFields.medicalReport:
          widgetList.add(SmeMedicalReportImageWidget(
            selectedMedicalReportImages:
                widget.state.recordPtpEntity?.selectedMedicalReportsImages ??
                    [],
          ));
          break;
        case PTPMoMFields.fir:
          widgetList.add(Column(
            children: [
              SmeFIRImageCopyWidget(
                  selectedFIRImages:
                      widget.state.recordPtpEntity?.selectedFIRImages ?? [],
                  showDivider: true),
            ],
          ));
          break;
        case PTPMoMFields.notaryAgreement:
          widgetList.add(SmeNotaryAgreementImageWidget(
            selectedNotaryAgreementImages:
                widget.state.recordPtpEntity?.selectedNotaryAgreementImages ??
                    [],
          ));
          break;
        case PTPMoMFields.govtLetterForVehicleSeize:
          widgetList.add(SmeGovtLetterImageWidget(
            selectedGovtLetterImages:
                widget.state.recordPtpEntity?.selectedGovtLetterImages ?? [],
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
      child: SmeSuperVisorVisitWidget(
        appColor: appColor,
        selectedSupervisorVisitStatus: selectedSupervisorVisitStatus,
      ),
    );
  }
}
