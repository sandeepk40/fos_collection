import "package:dls/assets/app_asset.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_currency_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget.dart";
import 'package:flutter/material.dart';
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
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/features/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_number_entity.dart";
import "package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/home/presentation/ui/collection_home_screen.dart";
import "package:fos_collection/features/ptp_mom/presentation/bloc/record_ptp_mom_bloc.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_card.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_contact_address_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_contact_mobile_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/image_capture_component.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/mode_of_contact_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_date_component_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_time_component_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_text_field_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/textarea_with_character_count.dart";
import "package:localization/localization.dart";

import "../../../widgets/custom_dialog_box_widget.dart";
// import "package:MF_FOS/utilities/global_variables.dart";

class RecordPtpMomScreen extends StatefulWidget {
  final bool isFromLandingPage;

  RecordPtpMomScreen({super.key, this.isFromLandingPage = false});

  @override
  State<RecordPtpMomScreen> createState() => _RecordPtpMomScreenState();
}

class _RecordPtpMomScreenState extends State<RecordPtpMomScreen> {
  @override
  void initState() {
    context.read<RecordPtpMomBloc>().add(PtpMomMasterDataEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey("k_record_ptp_mom_scaffold"),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          kRecordPtpMom,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
          key: ValueKey("k_back_button"),
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: Colors.black,
            semanticLabel: "backButton",
          ),
          onPressed: () {
            var state = context.read<RecordPtpMomBloc>().state;
            if (state.hpaNumberEntity != null) {
              _onBackButtonPopup();
            } else {
              Navigator.of(context).pop();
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
      body: BlocConsumer<RecordPtpMomBloc, PtpMomFieldChangeState>(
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
                        child: FCCard(
                          color: AppColors.primaryWhite,
                          margin: EdgeInsets.only(
                            left: Constants.kPadding20,
                            right: Constants.kPadding20,
                            top: Constants.kPadding16,
                            bottom: Constants.kPadding40,
                          ),
                          padding: EdgeInsets.symmetric(
                              vertical: Constants.kPadding12),
                          child: Stack(
                            children: [
                              Wrap(
                                  // to apply margin in the cross axis of the wrap
                                  children: [
                                    HpaNumberWidget(
                                      key: ValueKey("k_HpaNumberWidget"),
                                      isFromLandingPage:
                                          widget.isFromLandingPage,
                                      hpaNumber:
                                          state.hpaNumberEntity?.hpaNumber ??
                                              "",
                                      isSearchHpaNumber: false,
                                    ),
                                    if (state.hpaNumberEntity != null) ...[
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: Constants.kPadding20),
                                        child: ModeOfContactWidget(
                                          key:
                                              ValueKey("k_ModeOfContactWidget"),
                                          title: kModeOfContact,
                                          isMandatory: true,
                                          titleTextStyle:
                                              AppFonts.georamaRegular14,
                                          radioOptions: state.modeOfContact,
                                          selectedOption:
                                              state.selectModeOfContact,
                                          onSelected: (selectedValue) {
                                            context
                                                .read<RecordPtpMomBloc>()
                                                .add(PtpMomFieldChangeEvent(
                                                  selectField: PtpMomFieldSelect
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
                                        bloc: context.read<RecordPtpMomBloc>(),
                                        state: state,
                                      ),
                                    ],
                                  ]),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: Constants.kPadding20,
                          right: Constants.kPadding20,
                          bottom: Constants.kPadding20),
                      child: BlocBuilder<RecordPtpMomBloc, RecordPtpMomState>(
                        builder: (context, state) {
                          bool? isShowSubmit;
                          if (state is PtpMomFieldChangeState) {
                            isShowSubmit = state.isSubmitEnable;
                          }
                          return FilledButtonWidget(
                            onButtonPress: isShowSubmit == true
                                ? () {
                                    context
                                        .read<RecordPtpMomBloc>()
                                        .add(PtpMomSubmitFieldEvent());
                                  }
                                : null,
                            title: kSubmit,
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
                        height: 60,
                        width: 60,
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

  void _recordDialogPopup(RecordPtpMomAlert alert) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_OnSubmit"),
          image: alert.isSuccess
              ? AppAsset.document_success
              : AppAsset.document_failed,
          title: alert.title ?? "",
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text: alert.description ?? "",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black))),
          ),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) {
              return CollectionHomeScreen(
                  appBuildNumber: databaseSchemaVersion); // appBuildNumber
            })); //TODO: should replace with where ptp mom screen starts screen
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) {
              return CollectionHomeScreen(
                  appBuildNumber: databaseSchemaVersion); // appBuildNumber
            })); //TODO: should replace with where ptp mom screen starts screen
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
        return DialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_OnBackPress"),
          title: "Alert",
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text:
                    "You have unsaved information. Are you sure you want to go back?",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize16,
                    color: context.getColor(AppColor.primary_dark_grey))),
          ),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) {
              return CollectionHomeScreen(
                  appBuildNumber: databaseSchemaVersion); // appBuildNumber
            }));
            //TODO: should replace with where ptp mom screen starts screen
          },
          secondaryButtonTitle: getTranslated(context, "cancel"),
          onSecondaryButtonClick: () {
            Navigator.of(context).pop();
          },
        );
      },
      barrierDismissible: false,
    );
  }
}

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
      isMandatory: true,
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
                      context.read<RecordPtpMomBloc>().add(OnSearchIconTapEvent(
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
              isHpaNumberCleared
                  ? FOSIcons.drop_down_down_arrow
                  : FOSIcons.close,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
            ),
    );
  }
}

class RecordPtpMomFields extends StatelessWidget {
  final RecordPtpMomBloc bloc;
  final PtpMomFieldChangeState state;

  RecordPtpMomFields({Key? key, required this.bloc, required this.state})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: Constants.kPadding8,
      children: [
        if (state.selectModeOfContact == kVisit) ...[
          DropdownWidget(
            dropdownItems:
                state.personContactedEntities.map((e) => e.name ?? "").toList(),
            selectedItem: state.selectPersonContactedEntity?.name ?? "",
            labelText: "Person contacted",
            jsonKey: "FC_Person_contacted",
            isEditable: true,
            onDropDownSelection: (String? selection) {
              ConfigurationsDataCommonEntity? selectedValue;
              try {
                selectedValue = state.personContactedEntities
                    .firstWhere((element) => element.name == selection);
              } catch (_) {}
              bloc.add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.personContacted,
                selectPersonContactedEntity: selectedValue,
              ));
            },
            isMandatory: true,
          ),
        ],
        // DropDownSummaryWidget
        DropdownWidget(
          dropdownItems: state.dispositionEntities.map((e) => e.name).toList(),
          selectedItem: state.selectDispositionEntity?.name ?? "",
          labelText: "Disposition",
          jsonKey: "FC_Disposition",
          isEditable: (state.selectModeOfContact == kVisit &&
                  state.selectPersonContactedEntity?.name == kNoContact)
              ? false
              : true,
          onDropDownSelection: (String? selection) {
            DispositionDataOfflineModelEntity? selectedValue;
            try {
              selectedValue = state.dispositionEntities
                  .firstWhere((element) => element.name == selection);
            } catch (_) {}
            bloc.add(PtpMomFieldChangeEvent(
              selectField: PtpMomFieldSelect.disposition,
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
    return "${selectedDisposition}${(selectedContactMode.contains(kCallText) ? kCallText : kVisitText)}";
  }
}

class PTPWidgetList extends StatelessWidget {
  PTPWidgetList({required this.listOfControls, required this.state});

  final List<String> listOfControls;
  final PtpMomFieldChangeState state;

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
          widgetList.add(PTPDateWidget(
            state: state,
          ));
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

  final PtpMomFieldChangeState state;

  @override
  Widget build(BuildContext context) {
    return OutlinedTextFieldCurrencyWidget(
      prefixText: " ₹ ",
      title: kAmount,
      subtitle: "Subtitle Text",
      isMandatory: true,
      isEditable: true,
      fieldLength: 12,
      keyBoardType: TextInputType.number,
      value: state.amount != null ? "${state.amount}" : "",
      jsonKey: "FC_Amount",
      labelText: "Currency",
      // isError: true,
      // helperText: "Please enter amount",
      onChanged: (value, isError, helperText) {
        double? selectedValue = double.tryParse(value.replaceAll(",", ""));
        context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
              selectField: PtpMomFieldSelect.amount,
              amount: selectedValue,
            ));
      },
    );
  }
}

class PTPDateWidget extends StatelessWidget {
  const PTPDateWidget({super.key, required this.state});

  final PtpMomFieldChangeState state;

  @override
  Widget build(BuildContext context) {
    final bloc = context.watch<RecordPtpMomBloc>().state;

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
        numberOfNextCalenderDays: state.hpaNumberEntity?.lineOfBusiness == kBFE
            ? kNextOneMonth
            : kNextEightDays,
        isOnlyCurrentMonth:
            state.hpaNumberEntity?.lineOfBusiness == kBFE ? false : true,
        onSelected: (selectedValue) {
          context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.date,
                date: selectedValue,
              ));
        },
      ),
    );
  }
}

class AddressWidget extends StatelessWidget {
  AddressWidget({super.key, required this.state});

  final TextEditingController chooseAddressTextController =
      TextEditingController();
  final PtpMomFieldChangeState state;

  @override
  Widget build(BuildContext context) {
    chooseAddressTextController.text =
        state.selectAddressEntity?.addessTypeName().toString() ?? "";

    return GestureDetector(
      onTap: () {
        _showBottomSheetAddress(context, state.addressEntities);
      },
      child: FcTextField(
        disabledBackgroundWhite: true,
        isMandatory: true,
        labelText: (state.selectAddressEntity?.type ?? "").isNotEmpty
            ? state.selectAddressEntity?.addessTypeName() ?? kChooseAddress
            : kChooseAddress,
        hintText: "",
        readOnly: true,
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
      BuildContext buildContext, List<ContactAddressEntity> listAdressEntity) {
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
          onAddressSelection: (selectedAddress, index) {
            buildContext.read<RecordPtpMomBloc>().add(
                  PtpMomFieldChangeEvent(
                    selectField: PtpMomFieldSelect.address,
                    selectAddressEntity: listAdressEntity[index],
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
  final PtpMomFieldChangeState state;

  @override
  Widget build(BuildContext context) {
    chooseContactTextController.text =
        state.selectContactEntity?.contactTypeName().toString() ?? "";

    return GestureDetector(
      onTap: () {
        _showBottomSheetContact(context, state.contactEntities);
      },
      child: FcTextField(
        isMandatory: true,
        labelText: (state.selectContactEntity?.type ?? "").isNotEmpty
            ? state.selectContactEntity?.contactTypeName() ??
                kChooseContactNumber
            : kChooseContactNumber,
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

  void _showBottomSheetContact(
      BuildContext buildContext, List<ContactNumberEntity> listContactsEntity) {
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
          onContactSelection: (selectedAddress, index) {
            buildContext.read<RecordPtpMomBloc>().add(
                  PtpMomFieldChangeEvent(
                    selectField: PtpMomFieldSelect.contact,
                    selectContactEntity: listContactsEntity[index],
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

  final PtpMomFieldChangeState state;

  @override
  Widget build(BuildContext context) {
    return FcTimeComponentWidget(
      selectedDateTime: state.date ?? DateTime.now(),
      selectedTime: state.time,
      onDropDownSelection: (selectedValue) {
        context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
              selectField: PtpMomFieldSelect.time,
              time: selectedValue,
            ));
      },
    );
  }
}

class AddCommentWidget extends StatelessWidget {
  final PtpMomFieldChangeState state;

  AddCommentWidget({super.key, required this.state});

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
      // set more than 1 if textarea is required
      onSelected: (selectedValue) {
        context.read<RecordPtpMomBloc>().add(
              PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.comments,
                comments: selectedValue,
              ),
            );
      },
    );
  }
}

class HaveYouSeenVehicleWidget extends StatelessWidget {
  const HaveYouSeenVehicleWidget({super.key, required this.state});

  final PtpMomFieldChangeState state;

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
            context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                  selectField: PtpMomFieldSelect.haveYouSeen,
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

  final PtpMomFieldChangeState state;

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
            context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                  selectField: PtpMomFieldSelect.haveYouSeenFIR,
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

  final PtpMomFieldChangeState state;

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
            context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                  selectField: PtpMomFieldSelect.haveSeenInsuranceClaimForm,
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

  final PtpMomFieldChangeState state;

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
          context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.firImages,
                selectedFIRImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.firImages,
                selectedFIRImages: imageList,
              ));
        },
      ),
    );
  }
}

class InsuranceClaimFormImageWidget extends StatelessWidget {
  const InsuranceClaimFormImageWidget({super.key, required this.state});

  final PtpMomFieldChangeState state;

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
          context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.insuranceClaimFormImages,
                selectedInsuranceClaimFormImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.insuranceClaimFormImages,
                selectedInsuranceClaimFormImages: imageList,
              ));
        },
      ),
    );
  }
}

class VehicleWithWidget extends StatelessWidget {
  const VehicleWithWidget({super.key, required this.state});

  final PtpMomFieldChangeState state;

  @override
  Widget build(BuildContext context) {
    return DropdownWidget(
      dropdownItems:
          state.vehicleWithEntities.map((e) => e.name ?? "").toList(),
      selectedItem: state.selectVehicleWithEntity?.name ?? "",
      labelText: kVehicleWith,
      jsonKey: "FC_VehicleWith",
      isEditable: true,
      onDropDownSelection: (String? selection) {
        ConfigurationsDataCommonEntity? selectedValue;
        try {
          selectedValue = state.vehicleWithEntities
              .firstWhere((element) => element.name == selection);
        } catch (_) {}
        context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
              selectField: PtpMomFieldSelect.vehicleWith,
              selectVehicleEntity: selectedValue,
            ));
      },
      isMandatory: true,
    );
  }
}

class DeathCaptureImageWidget extends StatelessWidget {
  const DeathCaptureImageWidget({super.key, required this.state});

  final PtpMomFieldChangeState state;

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
          context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.deathCertificateImages,
                selectedDeathCertificateImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.deathCertificateImages,
                selectedDeathCertificateImages: imageList,
              ));
        },
      ),
    );
  }
}

class VehicleImageWidget extends StatelessWidget {
  const VehicleImageWidget({super.key, required this.state});

  final PtpMomFieldChangeState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: kVehicleImage,
        subTitle: kCaptureAdditionalVehicleImages,
        imageList: state.selectedVehicleImages,
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.vehicleImages,
                selectedVehicleImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.vehicleImages,
                selectedVehicleImages: imageList,
              ));
        },
      ),
    );
  }
}

class SubDispositionWidget extends StatelessWidget {
  const SubDispositionWidget({super.key, required this.state});

  final PtpMomFieldChangeState state;

  @override
  Widget build(BuildContext context) {
    return DropdownWidget(
      dropdownItems: _getSubDispositionList(),
      selectedItem: state.selectSubDispositionEntity?.name ?? "",
      labelText: kSubDisposition,
      jsonKey: "FC_Disposition",
      isEditable: true,
      onDropDownSelection: (String? selection) {
        SubDispositionDataOfflineModelEntity? selectedValue;
        try {
          selectedValue = state.subDispositionEntities
              .firstWhere((element) => element.name == selection);
        } catch (_) {}
        context.read<RecordPtpMomBloc>().add(
              PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.subDisposition,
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
    return nameList;
  }
}

class SuperVisorVisitWidget extends StatelessWidget {
  const SuperVisorVisitWidget({super.key, required this.state});

  final PtpMomFieldChangeState state;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: state.isRequestForSupervisorVisit ?? false,
        activeColor: AppColors.secondaryBlue,
        onChanged: (selectedValue) {
          context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.supervisorVisit,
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

  final PtpMomFieldChangeState state;

  @override
  Widget build(BuildContext context) {
    return DropdownWidget(
      dropdownItems:
          state.proofOfVisitEntities.map((e) => e.name ?? "").toList(),
      selectedItem: state.selectProofOfVisitEntity?.name ?? "",
      labelText: kProofOfVisitType,
      jsonKey: "FC_VisitTypeProof",
      isEditable: true,
      onDropDownSelection: (String? selection) {
        ConfigurationsDataCommonEntity? selectedValue;
        try {
          selectedValue = state.proofOfVisitEntities
              .firstWhere((element) => element.name == selection);
        } catch (_) {}
        context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
              selectField: PtpMomFieldSelect.proofOfVisit,
              selectProofOfVisitEntity: selectedValue,
            ));
      },
      isMandatory: true,
    );
    ;
  }
}

class ImageProofVisitTypeWidget extends StatelessWidget {
  const ImageProofVisitTypeWidget({super.key, required this.state});

  final PtpMomFieldChangeState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: kImageProof,
        subTitle: kCaptureAdditionalImages,
        isCameraOnly: true,
        imageList: state.selectedProofOfImages,
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.proofIfImages,
                selectedProofOfImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpMomBloc>().add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.proofIfImages,
                selectedProofOfImages: imageList,
              ));
        },
      ),
    );
  }
}

class PleaseMentionWidget extends StatelessWidget {
  final PtpMomFieldChangeState state;

  PleaseMentionWidget({super.key, required this.state});

  final TextEditingController pleaseMentionTextController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    pleaseMentionTextController.text = state.mentionText ?? "";
    return TextAreaWithCharacterCountWidget(
      inputFormat: [
        FilteringTextInputFormatter.allow(
            RegExp(AllocatedAccountsConstants.kSearchRegXText))
      ],
      textEditingController: pleaseMentionTextController,
      maxLength: kAddCommentsMaxLength,
      maxLines: kAddMentionTextMinLength,
      isMandatory: true,
      labelText: kPleaseMention,
      // set more than 1 if textarea is required
      onSelected: (selectedValue) {
        context.read<RecordPtpMomBloc>().add(
              PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.mentionText,
                mentionText: selectedValue,
              ),
            );
      },
    );
  }
}
