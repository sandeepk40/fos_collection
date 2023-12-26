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
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../account_details/data/model/account_details_request_model.dart";
import "../../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../common/ptp_disposition_constants.dart";
import "../../../../common/soa/component/bloc/soa_bloc.dart";
import "../../../../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../../payment/presentation/bloc/collect_payment_bloc.dart";
import "../../../../payment/presentation/ui/collect_payment_screen.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../../domain/entities/record_ptp_enums.dart";
import "../bloc/payment_link_bloc.dart";
import "../bloc/payment_link_event.dart";
import "../bloc/record_ptp_bloc.dart";
import "components/fc_contact_address_widget.dart";
import "components/fc_contact_mobile_widget.dart";
import "components/hpa_number_widget.dart";
import "components/image_capture_component.dart";
import "components/mode_of_contact_widget.dart";
import "components/fc_date_component_widget.dart";
import "components/fc_time_component_widget.dart";
import "components/fc_text_field_widget.dart";
import "components/record_ptp_mom_field_widget.dart";
import "components/textarea_with_character_count.dart";
import "package:localization/localization.dart";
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
                                      //TODO - BALA set isHpaEnable in state and use it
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
                                      RecordPtpMomFieldWidget(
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
                          //TODO - BALA - FIX warning issue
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


