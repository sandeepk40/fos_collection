import "package:dls/colors/app_color.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/constants/app_route.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../add_contact/verify_number/presentation/ui/screens/otp_screen_add_contact.dart";
import "../../../../../payment/presentation/ui/collect_payment_screen.dart";
import "../../../../../payment/presentation/ui/components/type_of_mobile_number_widget.dart";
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
import "surrender_letter_image_widget.dart";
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

class PTPWidgetList extends StatefulWidget {
  PTPWidgetList({
    required this.listOfControls,
    required this.state,
    required this.onAddNewNumber,
    this.isAllocatedUser = false,
  });

  final List<String> listOfControls;
  final RecordPtpDataState state;
  final Function()? onAddNewNumber;
  final bool? isAllocatedUser;

  @override
  State<PTPWidgetList> createState() => _PTPWidgetListState();
}

class _PTPWidgetListState extends State<PTPWidgetList> {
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
      switch (DispositionUtils.getPtpMomFieldNames(control)) {
        case PTPMoMFields.amount:
          widgetList.add(AmountFieldWidget(
            key: RecordPTPWidgetKeys.amountWidgetKey,
            amount: widget.state.recordPtpEntity?.amount,
            isError: widget.state.fieldError?.amount == kAmountCanNotEmpty,
          ));
          break;
        case PTPMoMFields.ptpDate:
          if (widget.state.recordPtpEntity?.allocatedAccountEntity
                      ?.lineOfBusiness ==
                  kBFE &&
              widget.state.recordPtpEntity?.selectDispositionEntity?.name ==
                  kFollowUp) {
            widgetList.add(FollowUpDateCalenderWidget(
              calenderDate: widget.state.recordPtpEntity?.calenderDate,
            ));
          } else {
            widgetList.add(PTPDateWidget(
              key: RecordPTPWidgetKeys.ptpDateWidgetKey,
              dispositionName:
                  widget.state.recordPtpEntity?.selectDispositionEntity?.name,
              date: widget.state.recordPtpEntity?.date,
              ptpDateList: widget.state.recordPtpEntity?.ptpDateList,
            ));
          }
          break;
        case PTPMoMFields.time:
          widgetList.add(TimeDropdownWidget(
            key: RecordPTPWidgetKeys.timeWidgetKey,
            selectedDate: widget.state.recordPtpEntity?.date,
            selectedTime: widget.state.recordPtpEntity?.time,
          ));
          break;
        case PTPMoMFields.chooseAddress:
          widgetList.add(ContactAddressWidget(
            key: RecordPTPWidgetKeys.addressWidgetKey,
            addressEntity: widget
                .state.recordPtpEntity?.allocatedAccountEntity?.addressEntity,
            contactAddressText:
                widget.state.recordPtpEntity?.contactAddressText,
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
                  ?.push(MaterialPageRoute(
                     settings: RouteSettings(name: AppRouteNames.addAddressScreen),
                    builder: (context) {
                return AddAddressScreen(
                  addressType: CommonUtils.getAddressTypeNotAdded(widget
                          .state
                          .recordPtpEntity
                          ?.allocatedAccountEntity
                          ?.addressEntity ??
                      []),
                  phoneNumber: CommonUtils.getPrimaryContactNumber(widget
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
                  email: widget.state.recordPtpEntity?.allocatedAccountEntity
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
              comments: widget.state.recordPtpEntity?.comments));
          break;
        case PTPMoMFields.pleaseMention:
          widgetList.add(PleaseMentionWidget(
              mentionText: widget.state.recordPtpEntity?.mentionText));
          break;
        case PTPMoMFields.proofOfVisitType:
          widgetList.add(VisitProofWidget(state: widget.state));
          break;
        case PTPMoMFields.imageProof:
          widgetList.add(ImageProofWidget(
              selectedProofOfImages:
                  widget.state.recordPtpEntity?.selectedProofOfImages ?? []));
          break;
        case PTPMoMFields.haveYouSeenVehicle:
          widgetList.add(
            HaveYouSeenVehicleWidget(
              key: RecordPTPWidgetKeys.haveYouSeenVehicleWidgetKey,
              state: widget.state,
            ),
          );
          break;
        case PTPMoMFields.superVisorVisit:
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
          widgetList.add(HaveYouSeenInsuranceClaimFormWidget(
            selectedInsuranceClaimFormImages: widget
                    .state.recordPtpEntity?.selectedInsuranceClaimFormImages ??
                [],
            selectedSeenInsuranceClaimOption:
                widget.state.recordPtpEntity?.selectedInsuranceClaimFormOption,
          ));
          break;
        case PTPMoMFields.haveYouSeenFIR:
          widgetList.add(HaveYouSeenFIRCopyWidget(
            selectedFIRImages:
                widget.state.recordPtpEntity?.selectedFIRImages ?? [],
            selectedSeenFIROption:
                widget.state.recordPtpEntity?.selectedHaveSeenFIROption,
          ));
          break;
        case PTPMoMFields.deathCertificate:
          widgetList.add(DeathCertificateImageWidget(
            selectedDeathCertificateImages:
                widget.state.recordPtpEntity?.selectedDeathCertificateImages ??
                    [],
          ));
          break;
        case PTPMoMFields.contactNumber:
          widgetList.add(
            Visibility(
              visible: _hasUnverifiedContact(),
              child: SizedBox(
                height: 8,
              ),
            ),
          );
          widgetList.add(
            Visibility(
              visible: _hasUnverifiedContact(),
              child: TypeOfMobileNumberWidget(
                title: "Type of Mobile Number",
                radioOptions: [
                  TypeOfMobileNumber.verified.name,
                  TypeOfMobileNumber.unverified.name
                ],
                selectedOption: _typeOfMobileNumber.name,
                onSelected: (mobileNumber) {
                  setState(() {
                    if (mobileNumber == "verified") {
                      _typeOfMobileNumber = TypeOfMobileNumber.verified;
                      widget.state.recordPtpEntity?.contactNumberText = null;
                    } else if (mobileNumber == "unverified") {
                      _typeOfMobileNumber = TypeOfMobileNumber.unverified;
                      widget.state.recordPtpEntity?.contactNumberText = null;
                    } else {
                      _typeOfMobileNumber = TypeOfMobileNumber.verified;
                      widget.state.recordPtpEntity?.contactNumberText = null;
                    }
                  });
                },
              ),
            ),
          );
          widgetList.add(
            ContactNumbersWidget(
              isUnverified: _typeOfMobileNumber == TypeOfMobileNumber.unverified
                  ? true
                  : false,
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
              onSelectedNewNumber: () {
                widget.onAddNewNumber?.call();
              },
              isContactNumberMasked:
                  widget.state.recordPtpEntity?.isUserHasLimitedAccess,
              onSelectedContactNumber: (selectedIndex) {
                widget.state.recordPtpEntity?.isContactUnverified =
                    _typeOfMobileNumber == TypeOfMobileNumber.unverified
                        ? true
                        : false;
                BlocProvider.of<RecordPtpBloc>(context).add(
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
                     settings: RouteSettings(name: AppRouteNames.otpForAddContactScreen),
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
          widgetList.add(VehicleInsuranceImageWidget(
            selectedVehicleInsuranceImages:
                widget.state.recordPtpEntity?.selectedVehicleInsuranceImages ??
                    [],
          ));
          break;
        case PTPMoMFields.consentLetter:
          widgetList.add(ConsentLetterImageWidget(
            selectedConsentLetterImages:
                widget.state.recordPtpEntity?.selectedConsentLetterImages ?? [],
          ));
          break;
        case PTPMoMFields.medicalReport:
          widgetList.add(MedicalReportImageWidget(
            selectedMedicalReportImages:
                widget.state.recordPtpEntity?.selectedMedicalReportsImages ??
                    [],
          ));
          break;
        case PTPMoMFields.fir:
          widgetList.add(Column(
            children: [
              FIRImageCopyWidget(
                  selectedFIRImages:
                      widget.state.recordPtpEntity?.selectedFIRImages ?? [],
                  showDivider: true),
            ],
          ));
          break;
        case PTPMoMFields.surrenderLetter:
          widgetList.add(Column(
            children: [
              SurrenderLetterImageWidget(
                  selectedSurrenderLetterImages: widget.state.recordPtpEntity
                          ?.selectedSurrenderLetterImages ??
                      [],
                  showDivider: true),
            ],
          ));
          break;
        case PTPMoMFields.notaryAgreement:
          widgetList.add(NotaryAgreementImageWidget(
            selectedNotaryAgreementImages:
                widget.state.recordPtpEntity?.selectedNotaryAgreementImages ??
                    [],
          ));
          break;
        case PTPMoMFields.govtLetterForVehicleSeize:
          widgetList.add(GovtLetterImageWidget(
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
      child: SuperVisorVisitWidget(
        appColor: appColor,
        selectedSupervisorVisitStatus: selectedSupervisorVisitStatus,
      ),
    );
  }
}
