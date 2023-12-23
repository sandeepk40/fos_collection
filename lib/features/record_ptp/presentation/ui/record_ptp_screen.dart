import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/json_key.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_currency_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_date_picker_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget.dart";
import "package:flutter/material.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../account_details/data/model/account_details_request_model.dart";
import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../common/ptp_disposition_constants.dart";
import "../../../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../common/soa/component/bloc/soa_bloc.dart";
import "../../../payment/presentation/bloc/collect_payment_bloc.dart";
import "../../../payment/presentation/ui/collect_payment_screen.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../../domain/entities/record_ptp_enums.dart";
import "../bloc/payment_link_bloc.dart";
import "../bloc/payment_link_event.dart";
import "../bloc/record_ptp_bloc.dart";
import "components/fc_contact_address_widget.dart";
import "components/fc_contact_mobile_widget.dart";
import "components/image_capture_component.dart";
import "components/mode_of_contact_widget.dart";
import "components/fc_date_component_widget.dart";
import "components/fc_time_component_widget.dart";
import "components/fc_text_field_widget.dart";
import "components/textarea_with_character_count.dart";
import "package:localization/localization.dart";
import "../../../widgets/custom_dialog_box_widget.dart";
import "payment_link_screen.dart";
import "view_soa_screen.dart";
//TODO import "../../record_ptp_constants.dart";
// import "package:MF_FOS/utilities/global_variables.dart";

class RecordPtpScreen extends StatefulWidget {
  RecordPtpScreen({super.key});

  @override
  State<RecordPtpScreen> createState() => _RecordPtpScreenState();
}

class _RecordPtpScreenState extends State<RecordPtpScreen> {
  @override
  void initState() {
    super.initState();
    context.read<RecordPtpBloc>().add(RecordPtpMasterDataEvent());
    context.read<RecordPtpBloc>().add(RecordPtpGetLocationDetailsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey("k_record_ptp_mom_scaffold"),
      resizeToAvoidBottomInset: true,
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          kRecordPtpMom,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: !context.read<RecordPtpBloc>().isHpaEnable
            ? IconButton(
                key: ValueKey("k_back_button"),
                icon: Icon(
                  FOSIcons.back_icon,
                  size: Constants.kSize16,
                  color: Colors.black,
                  semanticLabel: "backButton",
                ),
                onPressed: () {
                  var state = context.read<RecordPtpBloc>().state;
                  if (state.selectModeOfContact?.isNotEmpty ?? false) {
                    _onBackButtonPopup();
                  } else {
                    if (collectionGlobalNavigatorKey.currentState!.canPop()) {
                      collectionGlobalNavigatorKey.currentState?.pop();
                    }
                  }
                },
              )
            // : IgnorePointer(),
            : IconButton(
                key: ValueKey("k_back_button"),
                icon: Icon(
                  FOSIcons.back_icon,
                  size: Constants.kSize16,
                  color: Colors.black,
                  semanticLabel: "backButton",
                ),
                onPressed: () {
                  var state = context.read<RecordPtpBloc>().state;
                  if (state.selectModeOfContact?.isNotEmpty ?? false) {
                    _onBackButtonPopup();
                  } else {
                    if (collectionGlobalNavigatorKey.currentState!.canPop()) {
                      collectionGlobalNavigatorKey.currentState?.pop();
                    }
                  }
                },
              ),
        trailingIcons: [
          IconButton(
            icon: Icon(
              FOSIcons.kebab_menu,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: "menuIcon",
            ),
            onPressed: () {},
          )
        ],
      ),
      body: BlocConsumer<RecordPtpBloc, RecordPtpDataState>(
        listener: (context, state) {
          if (state.recordPtpMomAlert != null) {
            _recordDialogPopup(state.recordPtpMomAlert!);
          }
          if (state.showMessage != null) {
            CommonUtils.showSnackBar(state.showMessage.toString(), context);
          }
        },
        builder: (context, state) {
          return Container(
            color: AppColors.primaryBackgroundWhite,
            child: Stack(
              children: [
                Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Container(
                          margin: EdgeInsets.only(
                            left: Constants.kPadding20,
                            right: Constants.kPadding20,
                            top: Constants.kPadding16,
                            bottom: Constants.kPadding40,
                          ),
                          padding: EdgeInsets.symmetric(
                              vertical: Constants.kPadding12),
                          decoration: BoxDecoration(
                            color: AppColors.primaryWhite,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                blurRadius: 10.0,
                              ),
                            ],
                          ),
                          child: Stack(
                            children: [
                              Wrap(
                                  // to apply margin in the cross axis of the wrap
                                  children: [
                                    HpaNumberWidget(
                                      key: ValueKey("k_HpaNumberWidget"),
                                      isFromLandingPage: context
                                          .read<RecordPtpBloc>()
                                          .isHpaEnable,
                                      hpaNumber: state.allocatedAccountEntity
                                              ?.loanAccountNumber ??
                                          "",
                                      isSearchHpaNumber: false,
                                    ),
                                    if (state.allocatedAccountEntity !=
                                        null) ...[
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: Constants.kPadding20),
                                        child: ModeOfContactWidget(
                                          key:
                                              ValueKey("k_ModeOfContactWidget"),
                                          isEnabled:
                                              state.isModeOfContactEnable,
                                          title: kModeOfContact,
                                          isMandatory: true,
                                          titleTextStyle:
                                              AppFonts.georamaRegular14,
                                          radioOptions: state.modeOfContact,
                                          selectedOption:
                                              state.selectModeOfContact,
                                          onSelected: (selectedValue) {
                                            context
                                                .read<RecordPtpBloc>()
                                                .add(RecordPtpFieldChangeEvent(
                                                  selectField:
                                                      RecordPtpFieldSelect
                                                          .modeOfContact,
                                                  selectModeOfContact:
                                                      selectedValue,
                                                ));
                                          },
                                        ),
                                      ),
                                    ],
                                    if (state.selectModeOfContact != null &&
                                        state.selectModeOfContact!
                                            .isNotEmpty) ...[
                                      RecordPtpMomFields(
                                        key: ValueKey("k_RecordPtpMomFields"),
                                        bloc: context.read<RecordPtpBloc>(),
                                        state: state,
                                      ),
                                    ],
                                  ]),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (state.noRecordFound) ...[
                      Image.asset(
                        context.getAsset(AppAsset.no_data_found_img),
                        package: "dls",
                      ),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            text: kNoResultsFoundFor,
                            style: AppFonts.georamaRegular16,
                            children: <InlineSpan>[
                              TextSpan(
                                text: " '${state.searchedHpaNumber}'",
                                style: AppFonts.georamaSemiBold16,
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      )
                    ],
                    Padding(
                      padding: const EdgeInsets.only(
                          left: Constants.kPadding20,
                          right: Constants.kPadding20,
                          bottom: Constants.kPadding20),
                      child: BlocBuilder<RecordPtpBloc, RecordPtpDataState>(
                        builder: (context, state) {
                          bool? isShowSubmit;
                          String? hpaNo;
                          String? contactNo;
                          String? buttonTitle;
                          String? disposition;
                          RecordPtpEntity? recordPtpEntity;
                          if (state is RecordPtpDataState) {
                            isShowSubmit = state.isSubmitEnable;
                            hpaNo = state.hpaNumberEntity?.hpaNumber;
                            ContactNumberEntity contactNumberEntity;
                            if (state.contactEntities.length > 0) {
                              contactNumberEntity = state.contactEntities
                                  .firstWhere((element) =>
                                      element.type == kPrimaryNumber);
                              contactNo = contactNumberEntity.phoneNumber;
                            }

                            disposition =
                                state.selectDispositionEntity?.name ?? "";
                            buttonTitle = CommonUtils.getRecordPTPButtonTitle(
                                state.selectDispositionEntity?.name ?? "");
                            recordPtpEntity = context
                                .read<RecordPtpBloc>()
                                .recordPtpMomEntity;
                          }
                          return FilledButtonWidget(
                            onButtonPress: isShowSubmit == true
                                ? () async {
                                    switch (buttonTitle) {
                                      case kViewSOA:
                                        collectionGlobalNavigatorKey
                                            .currentState
                                            ?.push(
                                          MaterialPageRoute(
                                            builder: (buildContext) {
                                              return MultiBlocProvider(
                                                providers: [
                                                  BlocProvider.value(
                                                      value: BlocProvider.of<
                                                              RecordPtpBloc>(
                                                          context)),
                                                  BlocProvider<SOABloc>(
                                                    create: (BuildContext
                                                            context) =>
                                                        SOABloc(),
                                                  ),
                                                ],
                                                child: ViewSOAScreen(
                                                    contractNo: hpaNo,
                                                    empCode: contactNo),
                                              );
                                            },
                                          ),
                                        );
                                        break;
                                      case kProceed:
                                        if (disposition == kSendPaymentLink) {
                                          await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  BlocProvider(
                                                create: (context) =>
                                                    PaymentLinkBloc()
                                                      ..add(InitialPaymentLinkEvent(
                                                          recordPtpEntity:
                                                              recordPtpEntity)),
                                                child: PaymentLinkScreen(),
                                              ),
                                            ),
                                          );
                                        } else if (disposition ==
                                            kCollectPayment) {
                                          collectionGlobalNavigatorKey
                                              .currentState
                                              ?.push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  BlocProvider(
                                                create: (context) =>
                                                    CollectPaymentBloc()
                                                      ..add(InitialCollectPaymentEvent(
                                                          recordPtpEntity:
                                                              recordPtpEntity)),
                                                child: CollectPaymentScreen(),
                                              ),
                                            ),
                                          );
                                        }
                                        break;
                                      default:
                                        context
                                            .read<RecordPtpBloc>()
                                            .add(RecordPtpFieldSubmitEvent());
                                        break;
                                    }
                                  }
                                : null,
                            title: buttonTitle ?? "",
                          );
                        },
                      ),
                    ),
                  ],
                ),
                if (state.showLoader == true) ...[
                  Container(
                    key: ValueKey("k_showLoader_ImageViewWidget"),
                    color: Colors.transparent,
                    child: Center(
                      child: ImageViewWidget(
                        asset: AppAsset.circular_loader,
                        height: Constants.kSize60,
                        width: Constants.kSize60,
                      ),
                    ),
                  )
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  void _recordDialogPopup(RecordPtpAlert alert) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_OnSubmit"),
          image: alert.isSuccess
              ? AppAsset.document_success
              : AppAsset.document_failed,
          title: alert.title,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text: alert.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black))),
          ),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            collectionGlobalNavigatorKey.currentState?.pop();
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
            collectionGlobalNavigatorKey.currentState?.pop();
          },
        );
      },
      barrierDismissible: false,
    );
  }

  void _onBackButtonPopup() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_OnBackPress"),
          title: kAlert,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text: kUnsavedInfoWantToGoBack,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black))),
          ),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            collectionGlobalNavigatorKey.currentState?.pop();
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
          },
        );
      },
      barrierDismissible: false,
    );
  }
}

//ignore: must_be_immutable
class HpaNumberWidget extends StatefulWidget {
  final bool isFromLandingPage;
  final String hpaNumber;
  bool isSearchHpaNumber;

  HpaNumberWidget({
    Key? key,
    required this.isFromLandingPage,
    required this.hpaNumber,
    required this.isSearchHpaNumber,
  }) : super(key: key);

  @override
  State<HpaNumberWidget> createState() => _HpaNumberWidgetState();
}

class _HpaNumberWidgetState extends State<HpaNumberWidget> {
  final TextEditingController searchHpaNumberController =
      TextEditingController();
  bool isHpaNumberCleared = true;

  @override
  Widget build(BuildContext context) {
    if (!widget.isFromLandingPage) {
      searchHpaNumberController.text = widget.hpaNumber;
    }
    return OutlinedTextFieldWidget(
      maxChars: kMaxLength15,
      isMandatory: true,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(kSearchRegXText))
      ],
      labelText: kHpa,
      hintText: kSelectHpa,
      onChanged: (value) {
        if (value.isEmpty) {
          setState(() {
            isHpaNumberCleared = true;
            widget.isSearchHpaNumber = false;
          });
        }
      },
      editEnabled: widget.isFromLandingPage ? true : false,
      textEditingController: searchHpaNumberController,
      trailingIcon: widget.isFromLandingPage
          ? Row(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.isSearchHpaNumber) ...[
                  Container(
                      width: Constants.kSize20,
                      height: Constants.kSize20,
                      child: CircularProgressIndicator())
                ],
                IconButton(
                  icon: Icon(
                    isHpaNumberCleared ? FOSIcons.search_icon : FOSIcons.close,
                    size: Constants.kSize16,
                    color: context.getColor(AppColor.primary_dark_grey),
                    semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
                  ),
                  onPressed: () {
                    if (isHpaNumberCleared &&
                        searchHpaNumberController.text.isNotEmpty) {
                      setState(() {
                        isHpaNumberCleared = false;
                        widget.isSearchHpaNumber = true;
                      });
                      context.read<RecordPtpBloc>().add(RecordPtpHpaSearchEvent(
                            accountDetailsRequestModel:
                                AccountDetailsRequestModel(
                              hpaNumber: searchHpaNumberController.text,
                            ),
                          ));
                    } else {
                      setState(() {
                        isHpaNumberCleared = true;
                        widget.isSearchHpaNumber = false;
                        searchHpaNumberController.clear();
                      });
                    }
                  },
                ),
              ],
            )
          : Icon(
              FOSIcons.close,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
            ),
    );
  }
}

class RecordPtpMomFields extends StatelessWidget {
  final RecordPtpBloc bloc;
  final RecordPtpDataState state;

  RecordPtpMomFields({Key? key, required this.bloc, required this.state})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: Constants.kPadding8,
      children: [
        if (state.selectModeOfContact == kVisit) ...[
          DropdownWidget(
            dropdownItems: _getPersonContactDropDownValues(),
            selectedItem: state.selectPersonContactedEntity?.name ?? "",
            labelText: "Person contacted",
            jsonKey: "FC_Person_contacted",
            isEditable: true,
            isRemoveFloatingOverlay: true,
            onDropDownSelection: (String? selection) {
              ConfigurationsDataCommonEntity? selectedValue;
              try {
                selectedValue = state.personContactedEntities
                    .firstWhere((element) => element.name == selection);
              } catch (_) {}
              bloc.add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.personContacted,
                selectPersonContactedEntity: selectedValue,
              ));
            },
            isMandatory: true,
          ),
        ],
        // DropDownSummaryWidget
        DropdownWidget(
          dropdownItems: _getDispositionDropDownValues(),
          selectedItem: state.selectDispositionEntity?.name ?? "",
          labelText: "Disposition",
          jsonKey: "FC_Disposition",
          isEditable: ((state.selectModeOfContact == kVisit &&
                      state.selectPersonContactedEntity?.name == kNoContact) ||
                  (state.isSendPaymentLinkStatus != null &&
                      state.isSendPaymentLinkStatus!) ||
                  (state.isCollectPaymentStatus != null &&
                      state.isCollectPaymentStatus!))
              ? false
              : true,
          isRemoveFloatingOverlay: true,
          onDropDownSelection: (String? selection) {
            DispositionDataOfflineModelEntity? selectedValue;
            try {
              selectedValue = state.dispositionEntities
                  .firstWhere((element) => element.name == selection);
            } catch (_) {}
            bloc.add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.disposition,
              selectDispositionEntity: selectedValue,
            ));
          },
          isMandatory: true,
        ),
        if (state.selectDispositionEntity?.name != null &&
            state.selectDispositionEntity?.name != kPromiseToPay &&
            state.selectDispositionEntity?.name != kPromiseToPayBranch &&
            state.selectDispositionEntity?.name != kFollowUp) ...[
          SubDispositionWidget(state: state),
        ],
        PTPWidgetList(
          listOfControls:
              (state.selectSubDispositionEntity?.name ?? "").isNotEmpty
                  ? CommonUtils.getControllerListWithSubDisposition(
                      handleDispositionChange(
                          state.selectDispositionEntity?.name ?? "",
                          state.selectModeOfContact ?? kCall),
                      state.selectSubDispositionEntity?.name ?? "",
                      state.selectProofOfVisitEntity?.name ?? "")
                  : CommonUtils.getControlsList(
                      handleDispositionChange(
                          state.selectDispositionEntity?.name ?? "",
                          state.selectModeOfContact ?? kCall),
                      state),
          state: state,
        ),
      ],
    );
  }

  String handleDispositionChange(
      String selectedDisposition, String selectedContactMode) {
    return "$selectedDisposition${(selectedContactMode.contains(kCallText) ? kCallText : kVisitText)}";
  }

  List<String> _getPersonContactDropDownValues() {
    List<String> personContactNameList =
        state.personContactedEntities.map((e) => e.name ?? "").toList();
    if (state.selectDispositionEntity?.name == kCollectPayment) {
      personContactNameList.remove(kNoContact);
    }
    return personContactNameList;
  }

  List<String> _getDispositionDropDownValues() {
    List<String> dispositionNameList =
        state.dispositionEntities.map((e) => e.name).toList();
    if (state.selectModeOfContact == kCall) {
      dispositionNameList.remove(kCollectPayment);
    }
    return dispositionNameList;
  }
}

class PTPWidgetList extends StatelessWidget {
  PTPWidgetList({required this.listOfControls, required this.state});

  final List<String> listOfControls;
  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: getListOfWidgets(listOfControls),
    );
  }

  List<Widget> getListOfWidgets(List<String> listOfControls) {
    List<Widget> widgetList = [];

    for (String control in listOfControls) {
      switch (CommonUtils.getPtpMomFieldNames(control)) {
        case PTPMoMFields.amount:
          widgetList.add(AmountFieldWidget(
            state: state,
          ));
          break;
        case PTPMoMFields.ptpDate:
          if (state.hpaNumberEntity?.lineOfBusiness == kBFE) {
            widgetList.add(PTPFollowUpDateCalenderWidget(
              state: state,
            ));
          } else {
            widgetList.add(PTPDateWidget(
              state: state,
            ));
          }
          break;
        case PTPMoMFields.time:
          widgetList.add(TimeWidget(
            state: state,
          ));
          break;
        case PTPMoMFields.chooseAddress:
          widgetList.add(AddressWidget(
            state: state,
          ));
          break;
        case PTPMoMFields.addComment:
          widgetList.add(AddCommentWidget(
            state: state,
          ));
          break;
        case PTPMoMFields.pleaseMention:
          widgetList.add(PleaseMentionWidget(state: state));
          break;
        case PTPMoMFields.proofOfVisitType:
          widgetList.add(ProofOfVisitTypeWidget(state: state));
          break;
        case PTPMoMFields.imageProof:
          widgetList.add(ImageProofVisitTypeWidget(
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
          widgetList.add(HaveYouSeenInsuranceClaimFormWidget(state: state));
          break;
        case PTPMoMFields.haveYouSeenFIR:
          widgetList.add(HaveYouSeenFIRWidget(state: state));
          break;
        case PTPMoMFields.deathCertificate:
          widgetList.add(DeathCaptureImageWidget(state: state));
          break;
        case PTPMoMFields.contactNumber:
          widgetList.add(ContactNumberWidget(
            state: state,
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

class AmountFieldWidget extends StatelessWidget {
  const AmountFieldWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return OutlinedTextFieldCurrencyWidget(
      prefixText: " ₹ ",
      title: kAmount,
      subtitle: kSubtitleText,
      isMandatory: true,
      isEditable: true,
      fieldLength: 12,
      keyBoardType: TextInputType.number,
      value: state.amount != null ? "${state.amount}" : "",
      jsonKey: "FC_Amount",
      labelText: "Currency",
      // isError: true,
      // helperText: state.fieldError?.amount ?? "",
      onChanged: (value, isError, helperText) {
        double? selectedValue = double.tryParse(value.replaceAll(",", ""));
        context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.amount,
              amount: selectedValue,
            ));
      },
    );
  }
}

class PTPDateWidget extends StatelessWidget {
  const PTPDateWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          left: Constants.kPadding20,
          right: Constants.kPadding20,
          top: Constants.kPadding20,
          bottom: Constants.kPadding10),
      child: FcDateComponentWidget(
        title: ((state.selectDispositionEntity?.name ?? "") == kFollowUp)
            ? kSelectFollowUpDate
            : kSelectPTPDate,
        selectedDate: state.date,
        dateOption: state.ptpDateList ?? [],
        onSelected: (selectedValue) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.date,
                date: selectedValue,
              ));
        },
      ),
    );
  }
}

class PTPFollowUpDateCalenderWidget extends StatelessWidget {
  const PTPFollowUpDateCalenderWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return OutlinedTextFieldDatePickerWidget(
      title: kSelectFollowUpDate,
      subtitle: kSubtitleText,
      isMandatory: true,
      isEditable: true,
      fieldLength: 12,
      value: state.calenderDate ?? "",
      fieldRules: [],
      jsonKey: JsonKey.followUpDate.name,
      valRegex: "",
      onChanged: (String value) {
        context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.calenderDate,
              calenderDate: value,
            ));
      },
    );
  }
}

class AddressWidget extends StatelessWidget {
  AddressWidget({super.key, required this.state});

  final TextEditingController chooseAddressTextController =
      TextEditingController();
  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    chooseAddressTextController.text = state.contactAddressText!;
    return GestureDetector(
      onTap: () {
        _showBottomSheetAddress(
            context, state.allocatedAccountEntity?.addressEntity);
      },
      child: FcTextField(
        disabledBackgroundWhite: true,
        isMandatory: true,
        labelText: kChooseAddress,
        hintText: "",
        editEnabled: false,
        textEditingController: chooseAddressTextController,
        trailingIcon: IconButton(
          icon: Icon(
            FOSIcons.drop_down_down_arrow,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
          ),
          onPressed: () {},
        ),
      ),
    );
  }

  void _showBottomSheetAddress(
      BuildContext buildContext, List<AddressEntity>? listAdressEntity) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kSize16),
            topRight: Radius.circular(Constants.kSize16)),
      ),
      useSafeArea: true,
      isScrollControlled: true,
      context: buildContext,
      builder: (context) {
        return FcContactAddressWidget(
          listAdressEntity: listAdressEntity,
          onTapAddressItem: (selectedIndex) {
            buildContext.read<RecordPtpBloc>().add(
                  RecordPtpFieldChangeEvent(
                    selectField: RecordPtpFieldSelect.address,
                    selectedAddressIndex: selectedIndex,
                  ),
                );
          },
        );
      },
    );
  }
}

class ContactNumberWidget extends StatelessWidget {
  ContactNumberWidget({super.key, required this.state});

  final TextEditingController chooseContactTextController =
      TextEditingController();
  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    chooseContactTextController.text = state.contactNumberText!;

    return GestureDetector(
      onTap: () {
        _showBottomSheetContact(
            context, state.allocatedAccountEntity?.contactNumberList);
      },
      child: FcTextField(
        isMandatory: true,
        labelText: kChooseContactNumber,
        hintText: "",
        readOnly: true,
        disabledBackgroundWhite: true,
        editEnabled: false,
        textEditingController: chooseContactTextController,
        trailingIcon: IconButton(
          icon: Icon(
            FOSIcons.drop_down_down_arrow,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
          ),
          onPressed: () {},
        ),
      ),
    );
  }

  void _showBottomSheetContact(BuildContext buildContext,
      List<ContactNumberEntity>? listContactsEntity) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kSize16),
            topRight: Radius.circular(Constants.kSize16)),
      ),
      useSafeArea: true,
      isScrollControlled: true,
      context: buildContext,
      builder: (context) {
        return FcContactMobileWidget(
          listContactEntity: listContactsEntity,
          onTapContactItem: (contactNumberEntity, index) {
            buildContext.read<RecordPtpBloc>().add(
                  RecordPtpFieldChangeEvent(
                    selectField: RecordPtpFieldSelect.contact,
                    selectedContactNumberIndex: index,
                  ),
                );
          },
        );
      },
    );
  }
}

class TimeWidget extends StatelessWidget {
  const TimeWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return FcTimeComponentWidget(
      selectedDateTime: state.date ?? DateTime.now(),
      selectedTime: state.time,
      onDropDownSelection: (selectedValue) {
        context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.time,
              time: selectedValue,
            ));
      },
    );
  }
}

class AddCommentWidget extends StatelessWidget {
  AddCommentWidget({super.key, required this.state});

  final RecordPtpDataState state;
  final TextEditingController addCommentTextController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    addCommentTextController.text = state.comments ?? "";

    return TextAreaWithCharacterCountWidget(
      textEditingController: addCommentTextController,
      maxLength: kAddCommentsMaxLength,
      maxLines: kAddCommentsMinLength,
      isMandatory: false,
      labelText: kAddComments,
      onSelected: (selectedValue) {
        context.read<RecordPtpBloc>().add(
              RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.comments,
                comments: selectedValue,
              ),
            );
      },
    );
  }
}

class HaveYouSeenVehicleWidget extends StatelessWidget {
  const HaveYouSeenVehicleWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding16),
          child: Divider(
            thickness: kValueOne,
            color: context.getColor(AppColor.primary_light_grey1),
          ),
        ),
        SizedBox(
          height: Constants.kPadding30,
        ),
        ModeOfContactWidget(
          title: kVehicleSeenTitle,
          titleTextStyle: AppFonts.georamaRegular14,
          isMandatory: true,
          radioOptions: [kYes, kNo],
          selectedOption: state.selectedVehicleSeenOption,
          onSelected: (selectedValue) {
            context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.haveYouSeen,
                  selectHaveSeenOption: selectedValue,
                ));
          },
        ),
        if (state.selectedVehicleSeenOption == kYes) ...[
          VehicleWithWidget(state: state),
          VehicleImageWidget(state: state)
        ],
      ],
    );
  }
}

class HaveYouSeenFIRWidget extends StatelessWidget {
  const HaveYouSeenFIRWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding16),
          child: Divider(
            thickness: kValueOne,
            color: context.getColor(AppColor.primary_light_grey1),
          ),
        ),
        SizedBox(
          height: Constants.kPadding30,
        ),
        ModeOfContactWidget(
          title: kHaveYouSeenFIR,
          titleTextStyle: AppFonts.georamaRegular14,
          isMandatory: true,
          radioOptions: [kYes, kNo],
          selectedOption: state.selectedSeenFIROption,
          onSelected: (selectedValue) {
            context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.haveYouSeenFIR,
                  selectHaveYouSeenFIROption: selectedValue,
                ));
          },
        ),
        if (state.selectedSeenFIROption == kYes) ...[
          FIRImageWidget(state: state),
        ],
      ],
    );
  }
}

class HaveYouSeenInsuranceClaimFormWidget extends StatelessWidget {
  const HaveYouSeenInsuranceClaimFormWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding16),
          child: Divider(
            thickness: kValueOne,
            color: context.getColor(AppColor.primary_light_grey1),
          ),
        ),
        SizedBox(
          height: Constants.kPadding30,
        ),
        ModeOfContactWidget(
          title: kSeenInsuranceClaimForm,
          titleTextStyle: AppFonts.georamaRegular14,
          isMandatory: true,
          radioOptions: [kYes, kNo],
          selectedOption: state.selectedSeenInsuranceClaimOption,
          onSelected: (selectedValue) {
            context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.haveSeenInsuranceClaimForm,
                  selectHaveSeenInsuranceFormOption: selectedValue,
                ));
          },
        ),
        if (state.selectedSeenInsuranceClaimOption == kYes) ...[
          InsuranceClaimFormImageWidget(
            state: state,
          )
        ],
      ],
    );
  }
}

class FIRImageWidget extends StatelessWidget {
  const FIRImageWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: kFIR,
        toolTiptext: kInsuranceImageToolTip,
        subTitle: kCaptureAdditionalImages,
        imageList: state.selectedFIRImages,
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.firImages,
                selectedFIRImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.firImages,
                selectedFIRImages: imageList,
              ));
        },
      ),
    );
  }
}

class InsuranceClaimFormImageWidget extends StatelessWidget {
  const InsuranceClaimFormImageWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: kInsuranceClaimForm,
        toolTiptext: kInsuranceImageToolTip,
        subTitle: kCaptureAdditionalImages,
        imageList: state.selectedInsuranceClaimFormImages,
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.insuranceClaimFormImages,
                selectedInsuranceClaimFormImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.insuranceClaimFormImages,
                selectedInsuranceClaimFormImages: imageList,
              ));
        },
      ),
    );
  }
}

class VehicleWithWidget extends StatelessWidget {
  const VehicleWithWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return DropdownWidget(
      dropdownItems:
          state.vehicleWithEntities.map((e) => e.name ?? "").toList(),
      selectedItem: state.selectVehicleWithEntity?.name ?? "",
      labelText: kVehicleWith,
      jsonKey: "FC_VehicleWith",
      isEditable: true,
      isRemoveFloatingOverlay: true,
      onDropDownSelection: (String? selection) {
        ConfigurationsDataCommonEntity? selectedValue;
        try {
          selectedValue = state.vehicleWithEntities
              .firstWhere((element) => element.name == selection);
        } catch (_) {}
        context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.vehicleWith,
              selectVehicleEntity: selectedValue,
            ));
      },
      isMandatory: true,
    );
  }
}

class DeathCaptureImageWidget extends StatelessWidget {
  const DeathCaptureImageWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: kDeathCertificate,
        subTitle: kCaptureAdditionalImages,
        toolTiptext: kInsuranceImageToolTip,
        imageList: state.selectedDeathCertificateImages,
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.deathCertificateImages,
                selectedDeathCertificateImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.deathCertificateImages,
                selectedDeathCertificateImages: imageList,
              ));
        },
      ),
    );
  }
}

class VehicleImageWidget extends StatelessWidget {
  const VehicleImageWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: kVehicleImage,
        subTitle: kCaptureAdditionalVehicleImages,
        toolTiptext: kVehicleTooltip,
        isCameraOnly: state.selectModeOfContact == kVisit ? true : false,
        imageList: state.selectedVehicleImages,
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.vehicleImages,
                selectedVehicleImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.vehicleImages,
                selectedVehicleImages: imageList,
              ));
        },
      ),
    );
  }
}

class SubDispositionWidget extends StatelessWidget {
  const SubDispositionWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return DropdownWidget(
      dropdownItems: _getSubDispositionList(),
      selectedItem: state.selectSubDispositionEntity?.name ?? "",
      labelText: kSubDisposition,
      jsonKey: "FC_SubDisposition",
      isEditable: (state.selectDispositionEntity?.name == kSendPaymentLink)
          ? false
          : true,
      isRemoveFloatingOverlay: true,
      helperText: (state.selectSubDispositionEntity?.name == kCash &&
              (state.hpaNumberEntity?.currentDemand ?? 0) >=
                  DispositionConfig.kDailyCashCollectionLimit)
          ? DispositionConfig.kDailyCashLimitErrorMessage
          : "",
      isError: (state.selectSubDispositionEntity?.name == kCash &&
              (state.hpaNumberEntity?.currentDemand ?? 0) >=
                  DispositionConfig.kDailyCashCollectionLimit)
          ? true
          : false,
      onDropDownSelection: (String? selection) {
        SubDispositionDataOfflineModelEntity? selectedValue;
        try {
          selectedValue = state.subDispositionEntities
              .firstWhere((element) => element.name == selection);
        } catch (_) {}
        context.read<RecordPtpBloc>().add(
              RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.subDisposition,
                selectSubDispositionEntity: selectedValue,
              ),
            );
      },
      isMandatory: true,
    );
  }

  List<String> _getSubDispositionList() {
    List<SubDispositionDataOfflineModelEntity> subDispositionList = state
        .dispositionEntities
        .where((element) => element.name == state.selectDispositionEntity?.name)
        .map((e) => e.subDispositionDataEntity)
        .expand((list) => list)
        .toList();
    List<String> nameList = subDispositionList
        .where((element) => element.contactMode == state.selectModeOfContact)
        .map((e) => e.name)
        .toList();
    if ((state.selectDispositionEntity?.name == kWillNotPay ||
            state.selectDispositionEntity?.name == kCanNotPay) &&
        (state.hpaNumberEntity?.contractStatus == kDL)) {
      nameList.remove(kVehicleSeized);
      nameList.remove(kVehicleTheftStolen);
      nameList.remove(kVehicleAccident);
      nameList.remove(kInsuranceClaimPending);
      nameList.remove(kInsuranceClaimRejected);
      if (state.selectDispositionEntity?.name == kCanNotPay) {
        nameList.remove(kTakeLegalAction);
        nameList.remove(kStartEarlyRepossession);
      }
    }
    if (((state.selectDispositionEntity?.name == kWillNotPay ||
            state.selectDispositionEntity?.name == kCanNotPay) &&
        (state.hpaNumberEntity?.repoStatus == "R"))) {
      nameList.remove(kTakeLegalAction);
      nameList.remove(kVehicleSeized);
      nameList.remove(kVehicleTheftStolen);
      nameList.remove(kVehicleAccident);
      nameList.remove(kInsuranceClaimPending);
      nameList.remove(kInsuranceClaimRejected);
      if (state.selectDispositionEntity?.name == kWillNotPay) {
        nameList.remove(kStartEarlyRepossession);
      }
    }

    if (state.selectDispositionEntity?.name == kWillNotPay &&
        state.hpaNumberEntity?.legalInitiated == true) {
      nameList.remove(kTakeLegalAction);
    }

    if (state.hpaNumberEntity?.isCustomerVehicleTracebleStatus == false &&
        state.selectDispositionEntity?.name == kCustomerNonContactble) {
      nameList.remove(kCustomerNotTrackableAndVehicleTraceable);
      nameList.remove(kCustomerAndVehicleNotTraceable);
    }
    nameList.sort();
    return nameList;
  }
}

class SuperVisorVisitWidget extends StatelessWidget {
  const SuperVisorVisitWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: state.isRequestForSupervisorVisit ?? false,
        activeColor: AppColors.secondaryBlue,
        onChanged: (selectedValue) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.supervisorVisit,
                isSupervisorVisit: selectedValue,
              ));
        },
      ),
      title: Text(
        kRequestSuperVisorVisit,
        style: AppFonts.georamaRegular14,
      ),
    );
  }
}

class ProofOfVisitTypeWidget extends StatelessWidget {
  const ProofOfVisitTypeWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return DropdownWidget(
      dropdownItems:
          state.proofOfVisitEntities.map((e) => e.name ?? "").toList(),
      selectedItem: state.selectProofOfVisitEntity?.name ?? "",
      labelText: kProofOfVisitType,
      jsonKey: "FC_VisitTypeProof",
      isEditable: true,
      isRemoveFloatingOverlay: true,
      onDropDownSelection: (String? selection) {
        ConfigurationsDataCommonEntity? selectedValue;
        try {
          selectedValue = state.proofOfVisitEntities
              .firstWhere((element) => element.name == selection);
        } catch (_) {}
        context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.proofOfVisit,
              selectProofOfVisitEntity: selectedValue,
            ));
      },
      isMandatory: true,
    );
  }
}

class ImageProofVisitTypeWidget extends StatelessWidget {
  const ImageProofVisitTypeWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: kImageProof,
        subTitle: kCaptureAdditionalImages,
        isCameraOnly: true,
        isImageMandatory: true,
        imageList: state.selectedProofOfImages,
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.proofIfImages,
                selectedProofOfImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.proofIfImages,
                selectedProofOfImages: imageList,
              ));
        },
      ),
    );
  }
}

class PleaseMentionWidget extends StatelessWidget {
  final RecordPtpDataState state;

  PleaseMentionWidget({super.key, required this.state});

  final TextEditingController pleaseMentionTextController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    pleaseMentionTextController.text = state.mentionText ?? "";
    return TextAreaWithCharacterCountWidget(
      inputFormat: [
        FilteringTextInputFormatter.allow(
            RegExp(AllocatedAccountsConstants.kAlphaNumericRegXText))
      ],
      textEditingController: pleaseMentionTextController,
      maxLength: kPleaseMentionedMaxLength,
      maxLines: kAddMentionTextMinLength,
      isMandatory: true,
      labelText: kPleaseMention,
      // set more than 1 if textarea is required
      onSelected: (selectedValue) {
        context.read<RecordPtpBloc>().add(
              RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.mentionText,
                mentionText: selectedValue,
              ),
            );
      },
    );
  }
}
