import "dart:developer";
import "dart:io";

import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/assets/json_key.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/drop_down/drop_down_menu_widget.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_date_picker_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:internet_connection_checker_plus/internet_connection_checker_plus.dart";
import "package:intl/intl.dart";
import "package:localization/localization.dart";
import "package:storage/storage_manager.dart";
import "../../../../core/components/dropdown_scroll_widget.dart";
import "../../../../core/components/no_leading_space_formatter.dart";
import "../../../../core/components/search_widget_component.dart";
import "../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/user_restrictions_dialog_helper.dart";
import "../../../add_contact/add_number/presentation/ui/screens/add_contact_screen.dart";
import "../../../add_contact/verify_number/presentation/ui/screens/otp_screen_add_contact.dart";
import "../../../common/components/contact_numbers_widget.dart";
import "../../../common/master_config.dart";
import "../../../disposition/record_ptp/presentation/ui/payment_link_screen.dart";
import "../../../widgets/custom_dialog_box_widget.dart";
import "../../../widgets/offline_widget.dart";
import "../../domain/entities/collect_payment_entity.dart";
import "../../domain/entities/collect_payment_enum.dart";
import "../../domain/entities/denomination_entity.dart";
import "../bloc/collect_payment_bloc.dart";
import "../bloc/dynamic_qr_code_bloc.dart";
import "components/denomination_widget.dart";
import "components/dynamic_qr_code_widget.dart";
import "components/transaction_widget.dart";
import "components/type_of_mobile_number_widget.dart";

enum TypeOfMobileNumber {
  verified,
  unverified,
}

class CollectPaymentScreen extends StatefulWidget {
  const CollectPaymentScreen({
    super.key,
  });

  @override
  State<CollectPaymentScreen> createState() => _CollectPaymentScreenState();
}

class _CollectPaymentScreenState extends State<CollectPaymentScreen> {
  late TextEditingController overdueAmountController;
  late TextEditingController notesAndCoinsCollectController;
  late TextEditingController receivedAmountController;
  late TextEditingController transactAmountController;
  late TextEditingController bankNameTextController;
  late TextEditingController amountToBeReturnedController;
  late TextEditingController accountHolderNameTextController;
  late TextEditingController accountNumberTextController;
  late TextEditingController confirmAccountNumberTextController;
  late TextEditingController ddChequeNumberTextController;
  late TextEditingController ifscTextController;

  TypeOfMobileNumber _typeOfMobileNumber = TypeOfMobileNumber.verified;

  @override
  void initState() {
    super.initState();
    overdueAmountController = TextEditingController();
    notesAndCoinsCollectController = TextEditingController();
    receivedAmountController = TextEditingController();
    transactAmountController = TextEditingController();
    bankNameTextController = TextEditingController();
    amountToBeReturnedController = TextEditingController();
    accountHolderNameTextController = TextEditingController();
    accountNumberTextController = TextEditingController();
    confirmAccountNumberTextController = TextEditingController();
    ddChequeNumberTextController = TextEditingController();
    ifscTextController = TextEditingController();
    //context.read<CollectPaymentBloc>().add(InitialCollectPaymentEvent());
    context.read<CollectPaymentBloc>().add(AddNewContactEvent());
  }

  @override
  void dispose() {
    overdueAmountController.dispose();
    notesAndCoinsCollectController.dispose();
    receivedAmountController.dispose();
    transactAmountController.dispose();
    amountToBeReturnedController.dispose();
    accountHolderNameTextController.dispose();
    accountNumberTextController.dispose();
    confirmAccountNumberTextController.dispose();
    ddChequeNumberTextController.dispose();
    ifscTextController.dispose();
    bankNameTextController.dispose();
    super.dispose();
  }

  void _collectPaymentSuccessDialogPopup(
      String receiptNumber, CollectPaymentDataState collectPaymentDataState) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: CollectPaymentWidgetKeys.successAlert,
          image: collectPaymentDataState.succesAlert == true
              ? AppAsset.document_success
              : AppAsset.document_failed,
          title: collectPaymentDataState.succesAlert == true
              ? collectPaymentDataState.paymentEntity!.recordPtpEntity
                      .selectSubDispositionEntity!.name
                      .contains(kDynamicQR)
                  ? context.dispositionAndDepositionLocalization
                      .momRecordedSuccessfullyText
                  : context.dispositionAndDepositionLocalization
                      .paymentReceiptGeneratedAndMOMRecordedSuccessfully
              : collectPaymentDataState.paymentEntity!.recordPtpEntity
                      .selectSubDispositionEntity!.name
                      .contains(kDynamicQR)
                  ? kPaymentFailedMessage
                  : collectPaymentDataState.showClusterLimitError == true
                      ? "${context.dispositionAndDepositionLocalization.consumedLimitCollectPaymentCashErrorText(collectPaymentDataState.allowedAmount ?? "")}"
                      : kPtpSubmitFailureMessage,
          subTitle: collectPaymentDataState.paymentEntity!.recordPtpEntity
                      .selectSubDispositionEntity!.name
                      .contains(kDynamicQR) ||
                  collectPaymentDataState.succesAlert == false
              ? null
              : RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                      text:
                          "${context.dispositionAndDepositionLocalization.receiptNumberText} $receiptNumber",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: Constants.kSize14,
                          color: context.getColor(AppColor.primary_black))),
                ),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            if (collectPaymentDataState.showClusterLimitError == null) {
              collectionGlobalNavigatorKey.currentState?.popUntil((route) {
                return route.settings.name == AppRouteNames.accountDetails ||
                    route.isFirst;
              });
            }
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
            if (collectPaymentDataState.showClusterLimitError == null) {
              collectionGlobalNavigatorKey.currentState?.popUntil((route) {
                return route.settings.name == AppRouteNames.accountDetails ||
                    route.isFirst;
              });
            }
          },
        );
      },
      barrierDismissible: false,
    );
  }

  void _showDynamicQrCodeBottomSheet(BuildContext buildContext,
      CollectPaymentDataState collectPaymentDataState) {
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
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.75,
          child: BlocProvider(
            create: (context) => DynamicQrCodeBloc()
              ..add(DynamicQrCodeDataEvent(
                  hpaNumber: (collectPaymentDataState
                              .paymentEntity
                              ?.recordPtpEntity
                              .allocatedAccountEntity
                              ?.loanAccountNumber ??
                          "")
                      .toString(),
                  mobileNumber: collectPaymentDataState
                          .paymentEntity?.recordPtpEntity.contactNumberText ??
                      "",
                  amount: (collectPaymentDataState
                              .paymentEntity!.totalTransactionAmount ??
                          0.0)
                      .toInt()
                      .toString())),
            child: DynamicQrCodeWidget(
              key: CollectPaymentWidgetKeys.dynamicQr,
              onSuccessPayment: (success) {
                buildContext
                    .read<CollectPaymentBloc>()
                    .add(SubmitCollectPaymentEvent(callRecordMomApi: true));
              },
              onFailurePayment: (error) {
                buildContext
                    .read<CollectPaymentBloc>()
                    .add(FailurePaymentEvent(errorMessage: ""));
              },
            ),
          ),
        );
      },
    );
  }

  bool _hasUnverifiedContact(CollectPaymentDataState state) {
    return state.paymentEntity?.recordPtpEntity.allocatedAccountEntity
            ?.contactNumberList
            ?.any((element) => element.isUnverified ?? false) ??
        false;
  }

  void _showNoConnectionDialog() {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return CustomDialogBoxWidget(
            title: "No Data Available.",
            image: AppAsset.technical_error,
            isCloseButtonVisible: true,
            onCloseButtonClick: () {
              Navigator.of(context).pop();
            },
          );
        });
  }

  void showCollectionLoader() {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return Container(
            key: ValueKey("k_showLoader_ImageViewWidget"),
            color: Colors.transparent,
            child: Center(
              child: ImageViewWidget(
                asset: AppAsset.circular_loader,
                height: Constants.kSize60,
                width: Constants.kSize60,
              ),
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: CollectPaymentWidgetKeys.scaffold,
      resizeToAvoidBottomInset: true,
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          kCollectPayment,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: BlocBuilder<CollectPaymentBloc, CollectPaymentDataState>(
          builder: (context, state) {
            return IconButton(
              key: ValueKey("k_back_button"),
              icon: Icon(
                FOSIcons.back_icon,
                size: Constants.kSize16,
                color: Colors.black,
                semanticLabel: "backButton",
              ),
              onPressed: state.showLoader == true
                  ? null
                  : () {
                      // var state = context.read<RecordPtpBloc>().state;
                      // if (state.selectModeOfContact?.isNotEmpty ?? false) {
                      // _onBackButtonPopup();
                      // } else {
                      Navigator.of(context).pop();
                      // }
                    },
            );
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
      body: Column(
        children: [
          FutureBuilder<bool>(
            future: CommonUtils.getNetworkStatus(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting ||
                  snapshot.hasError) {
                return const SizedBox();
              } else {
                return snapshot.requireData
                    ? const SizedBox()
                    : OfflineWidget(
                        subTitle: context.collectionCommonLocalization
                            .dataWillBeUploadedWhenYouAreOnlineText,
                        localStorage: Storage.localManager);
              }
            },
          ),
          Expanded(
            child: BlocConsumer<CollectPaymentBloc, CollectPaymentDataState>(
              listener: (context, state) {
                if (state.showMessage != null &&
                    state.showMessage!.isNotEmpty) {
                  CommonUtils.showSnackBar(
                      state.showMessage.toString(), context);
                }
                if (state.succesAlert != null) {
                  _collectPaymentSuccessDialogPopup(
                      state.paymentEntity?.paymentReceiptNumber ?? "", state);
                }
                if (state.showDynamicQrCode == true) {
                  _showDynamicQrCodeBottomSheet(context, state);
                }
                if (state.restriction != null &&
                    state.restriction!.isNotEmpty) {
                  List<RestrictionType> restriction = state.restriction!;
                  UserRestrictionsDialogHelper.showPopUp(
                      buildContext: context,
                      restrictionType: restriction.first);
                }
              },
              builder: (context, state) {
                overdueAmountController.text =
                    CommonUtils.computeTotalOverDueAmount(
                            state.paymentEntity?.recordPtpEntity)
                        .toString();
                notesAndCoinsCollectController.text =
                    "${state.paymentEntity?.totalNoteAndCoins ?? 0}";
                receivedAmountController.text =
                    "${state.paymentEntity?.totalReceivedAmount ?? 0}";
                transactAmountController.text =
                    "${state.paymentEntity?.totalTransactionAmount ?? 0}";
                amountToBeReturnedController.text =
                    "${state.paymentEntity?.amountToBeReturned ?? 0}";

                return Stack(
                  children: [
                    Container(
                      color: AppColors.primaryBackgroundWhite,
                      child: Column(
                        children: [
                          Expanded(
                            flex: 8,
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
                                child: Wrap(
                                  children: [
                                    SearchWidgetComponent(
                                      key: ValueKey(kpaymentHpa),
                                      hpaNumber: state
                                              .paymentEntity
                                              ?.recordPtpEntity
                                              .allocatedAccountEntity
                                              ?.loanAccountNumber ??
                                          "",
                                      isDisableSearch: true,
                                      label: context
                                          .collectionCommonLocalization.hpaText,
                                      isOutLinedSearchBox: true,
                                    ),
                                    GestureDetector(
                                      child: OutlinedTextFieldWidgetV2(
                                        key: CollectPaymentWidgetKeys
                                            .totalOverdueAmount,
                                        labelText: context
                                            .dispositionAndDepositionLocalization
                                            .totalOverdueAmountText,
                                        hintText: "",
                                        prefixText: kRupees,
                                        textEditingController:
                                            overdueAmountController,
                                        inputText: CommonUtils
                                                .computeTotalOverDueAmount(state
                                                    .paymentEntity
                                                    ?.recordPtpEntity)
                                            .toString(),
                                        readOnly: true,
                                        editEnabled: false,
                                        trailingIcon: Icon(
                                          FOSIcons.info_blue,
                                          color: AppColors.secondaryBlue,
                                        ),
                                      ),
                                      onTap: () {
                                        context.read<CollectPaymentBloc>().add(
                                            PaymentOverDueInfoTappedEvent());
                                      },
                                    ),
                                    if (state.showInfoView ?? false) ...[
                                      OverDueDetailWidget(
                                          recordPtpEntity: state
                                              .paymentEntity?.recordPtpEntity),
                                    ],
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: Constants.kPadding20,
                                        right: Constants.kPadding20,
                                        top: Constants.kPadding10,
                                      ),
                                      child: DropdownMenuWidget(
                                          hintText: kPaymentMode,
                                          isMandatory: true,
                                          enable: false,
                                          selectedItem: state
                                                  .paymentEntity
                                                  ?.recordPtpEntity
                                                  .selectSubDispositionEntity
                                                  ?.name ??
                                              "",
                                          errorIcon: FOSIcons.error_icon,
                                          errorText: kRequiredFieldMsg,
                                          dropdownItems: [
                                            state
                                                    .paymentEntity
                                                    ?.recordPtpEntity
                                                    .selectSubDispositionEntity
                                                    ?.name ??
                                                ""
                                          ],
                                          width: CommonUtils.getDropDownWidth(
                                              context),
                                          onSelected: (_) {}),
                                    ),
                                    Visibility(
                                      visible: _hasUnverifiedContact(state),
                                      child: TypeOfMobileNumberWidget(
                                        title: "Type of Mobile Number",
                                        radioOptions: [
                                          TypeOfMobileNumber.verified.name,
                                          TypeOfMobileNumber.unverified.name
                                        ],
                                        selectedOption:
                                            _typeOfMobileNumber.name,
                                        onSelected: (isVerifiedValue) {
                                          setState(() {
                                            if (isVerifiedValue == "verified") {
                                              _typeOfMobileNumber =
                                                  TypeOfMobileNumber.verified;
                                            } else if (isVerifiedValue ==
                                                "unverified") {
                                              _typeOfMobileNumber =
                                                  TypeOfMobileNumber.unverified;
                                            } else {
                                              _typeOfMobileNumber =
                                                  TypeOfMobileNumber.verified;
                                            }
                                            state.paymentEntity?.recordPtpEntity
                                                .contactNumberText = "";
                                            state.paymentEntity?.recordPtpEntity
                                                .selectedPhoneIndex = -1;
                                            state.isSubmitEnable = false;
                                          });
                                        },
                                      ),
                                    ),
                                    ContactNumbersWidget(
                                      isUnverified: _typeOfMobileNumber ==
                                              TypeOfMobileNumber.unverified
                                          ? true
                                          : false,
                                      isContactNumberMasked: state
                                          .paymentEntity
                                          ?.recordPtpEntity
                                          .isUserHasLimitedAccess,
                                      isContactVisible:
                                          state.addContact ?? false,
                                      hintText: kMobileNumber,
                                      jsonKey: JsonKey.paymentMobileNumber.name,
                                      contactNumberList: state
                                              .paymentEntity
                                              ?.recordPtpEntity
                                              .allocatedAccountEntity
                                              ?.contactNumberList ??
                                          [],
                                      contactNumberText: state.paymentEntity
                                          ?.recordPtpEntity.contactNumberText,
                                      onSelectedContactNumber: (selectedIndex) {
                                        state.paymentEntity?.recordPtpEntity
                                                .isContactUnverified =
                                            _typeOfMobileNumber ==
                                                    TypeOfMobileNumber
                                                        .unverified
                                                ? true
                                                : false;
                                        context.read<CollectPaymentBloc>().add(
                                              CollectPaymentFieldChangeEvent(
                                                selectField:
                                                    CollectPaymentEnum.contact,
                                                selectedContactNumberIndex:
                                                    selectedIndex,
                                              ),
                                            );
                                      },
                                      onSelectedNewNumber: () {
                                        collectionGlobalNavigatorKey
                                            .currentState
                                            ?.push(
                                              MaterialPageRoute(
                                                settings: RouteSettings(
                                                    name: AppRouteNames
                                                        .addContactScreen),
                                                builder: (context) {
                                                  return AddContactScreen(
                                                    primaryAddressEntity: CommonUtils
                                                        .getPrimaryAddress(state
                                                                .paymentEntity
                                                                ?.recordPtpEntity
                                                                .allocatedAccountEntity
                                                                ?.addressEntity ??
                                                            []),
                                                    hpaNumber: state
                                                            .paymentEntity
                                                            ?.recordPtpEntity
                                                            .allocatedAccountEntity
                                                            ?.loanAccountNumber ??
                                                        "",
                                                    contactNumberList: state
                                                            .paymentEntity
                                                            ?.recordPtpEntity
                                                            .allocatedAccountEntity
                                                            ?.contactNumberList ??
                                                        [],
                                                  );
                                                },
                                              ),
                                            )
                                            .then(
                                              (value) => setState(() {}),
                                            );
                                      },
                                      onVerify: (ContactNumberEntity
                                          contactNumberEntity) {
                                        collectionGlobalNavigatorKey
                                            .currentState
                                            ?.pop();
                                        collectionGlobalNavigatorKey
                                            .currentState
                                            ?.push(
                                          MaterialPageRoute(
                                            settings: RouteSettings(
                                                name: AppRouteNames
                                                    .otpForAddContactScreen),
                                            builder: (context) {
                                              return OtpForAddContactScreen(
                                                mobileNumber:
                                                    contactNumberEntity
                                                            .phoneNumber ??
                                                        "",
                                                hpaNumber: state
                                                        .paymentEntity
                                                        ?.recordPtpEntity
                                                        .allocatedAccountEntity
                                                        ?.loanAccountNumber ??
                                                    "",
                                                contactNumberEntity: state
                                                        .paymentEntity
                                                        ?.recordPtpEntity
                                                        .allocatedAccountEntity
                                                        ?.contactNumberList ??
                                                    [],
                                                primaryAddressEntity: CommonUtils
                                                    .getPrimaryAddress(state
                                                            .paymentEntity
                                                            ?.recordPtpEntity
                                                            .allocatedAccountEntity
                                                            ?.addressEntity ??
                                                        []),
                                                primaryMobileNumber: CommonUtils
                                                    .getPrimaryContactNumber(
                                                  state
                                                          .paymentEntity
                                                          ?.recordPtpEntity
                                                          .allocatedAccountEntity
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
                                    Padding(
                                        padding: EdgeInsets.all(
                                            Constants.kPadding10)),
                                    Padding(
                                        padding: EdgeInsets.all(
                                            Constants.kPadding10)),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: Constants.kPadding16),
                                      child: Divider(
                                        thickness: kValueOne,
                                        color: context.getColor(
                                            AppColor.primary_light_grey1),
                                      ),
                                    ),
                                    TransactionWidget(
                                      isAddButtonVisible: state.paymentEntity
                                          ?.isAddTransactionButtonVisible,
                                      dueFinonetransactionList: CommonUtils
                                          .getFinoneDueTransactionModeDropDownValue(
                                              subDisposition: state
                                                      .paymentEntity
                                                      ?.recordPtpEntity
                                                      .selectSubDispositionEntity
                                                      ?.name ??
                                                  ""),
                                      list: CommonUtils
                                          .getAutoFinTransactionModeDropDownValue(
                                              subDisposition: state
                                                      .paymentEntity
                                                      ?.recordPtpEntity
                                                      .selectSubDispositionEntity
                                                      ?.name ??
                                                  ""),
                                      finOneList: CommonUtils
                                          .getFinoneTransactionModeDropDownValue(
                                              subDisposition: state
                                                      .paymentEntity
                                                      ?.recordPtpEntity
                                                      .selectSubDispositionEntity
                                                      ?.name ??
                                                  ""),
                                      subDispostion: state
                                              .paymentEntity
                                              ?.recordPtpEntity
                                              .selectSubDispositionEntity
                                              ?.name ??
                                          "",
                                      accountType: state
                                              .paymentEntity
                                              ?.recordPtpEntity
                                              .allocatedAccountEntity
                                              ?.accountType ??
                                          "",
                                      transactionList: state
                                              .paymentEntity?.transactionList ??
                                          [],
                                      recordPtpEntity:
                                          state.paymentEntity?.recordPtpEntity,
                                      onValueChanged: () {
                                        context.read<CollectPaymentBloc>().add(
                                            CollectPaymentFieldChangeEvent(
                                                selectField: CollectPaymentEnum
                                                    .transactionList));
                                      },
                                      onDeletePressed: (value) {
                                        context.read<CollectPaymentBloc>().add(
                                            TransactionListEvent(
                                                isDelete: true, value: value));
                                        context.read<CollectPaymentBloc>().add(
                                            CollectPaymentFieldChangeEvent(
                                                selectField: CollectPaymentEnum
                                                    .transactionList,
                                                transactionList: state
                                                    .paymentEntity
                                                    ?.transactionList));
                                      },
                                      onAddPressed: (value) {
                                        context.read<CollectPaymentBloc>().add(
                                              TransactionListEvent(
                                                isAdd: true,
                                                value: value.value,
                                                listLength: value.listLength,
                                                transactionListLenth:
                                                    value.transactionListLenth,
                                              ),
                                            );
                                        context
                                            .read<CollectPaymentBloc>()
                                            .add(CollectPaymentFieldChangeEvent(
                                              selectField: CollectPaymentEnum
                                                  .denominationList,
                                              transactionList: state
                                                  .paymentEntity
                                                  ?.transactionList,
                                            ));
                                      },
                                      userInfoEntity: state.userInfoEntity,
                                    ),
                                    state
                                                .paymentEntity
                                                ?.recordPtpEntity
                                                .selectSubDispositionEntity
                                                ?.name ==
                                            kDynamicQR
                                        ? SizedBox()
                                        : Padding(
                                            padding: const EdgeInsets.only(
                                                right: Constants.kPadding16,
                                                left: Constants.kPadding16),
                                            child: Divider(
                                              thickness: kValueOne,
                                              color: context.getColor(
                                                  AppColor.primary_light_grey1),
                                            ),
                                          ),
                                    if (state.paymentEntity
                                            ?.isSourceOfFundEnable ??
                                        false) ...{
                                      DropdownScrollWidget(
                                        dropdownItems: getDropDownList(
                                            state.paymentEntity?.sourceOfFund ??
                                                []),
                                        selectedItem:
                                            state.sourceOfFundEntity?.value ??
                                                state.paymentEntity
                                                    ?.sourceOfFund?[0].value ??
                                                "",
                                        labelText: "Source of Fund",
                                        isEditable: true,
                                        onDropDownSelection: (value) {
                                          context
                                              .read<CollectPaymentBloc>()
                                              .add(SourceOfFund(
                                                  selectedSourceOfFund: value));
                                        },
                                      ),
                                      Padding(
                                          padding: EdgeInsets.all(
                                              Constants.kPadding8)),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: Constants.kPadding16),
                                        child: Divider(
                                          thickness: kValueOne,
                                          color: context.getColor(
                                              AppColor.primary_light_grey1),
                                        ),
                                      ),
                                    },
                                    if (state.paymentEntity?.recordPtpEntity
                                            .selectSubDispositionEntity?.name
                                            .contains(kCash) ==
                                        true) ...{
                                      PaymentCashWidgets(
                                        paymentEntity: state.paymentEntity,
                                        denominationList: state
                                            .paymentEntity?.denominationList,
                                        overdueAmountController:
                                            overdueAmountController,
                                        notesAndCoinsCollectController:
                                            notesAndCoinsCollectController,
                                        receivedAmountController:
                                            receivedAmountController,
                                        amountToBeReturnedController:
                                            amountToBeReturnedController,
                                        transactAmountController:
                                            transactAmountController,
                                        collectPaymentDataState: state,
                                      ),
                                    } else if (state
                                                .paymentEntity
                                                ?.recordPtpEntity
                                                .selectSubDispositionEntity
                                                ?.name
                                                .contains(kCheque) ==
                                            true ||
                                        state
                                                .paymentEntity
                                                ?.recordPtpEntity
                                                .selectSubDispositionEntity
                                                ?.name
                                                .contains(kDD) ==
                                            true) ...{
                                      DDChequeInstrumentDetailsWidgets(
                                        collectPaymentDataState: state,
                                        subDispositionType: state
                                                .paymentEntity
                                                ?.recordPtpEntity
                                                .selectSubDispositionEntity
                                                ?.name ??
                                            "",
                                        accountHolderNameTextController:
                                            accountHolderNameTextController,
                                        accountNumberTextController:
                                            accountNumberTextController,
                                        confirmAccountNumberTextController:
                                            confirmAccountNumberTextController,
                                        ddChequeNumberTextController:
                                            ddChequeNumberTextController,
                                        totalTransactAmountTextController:
                                            transactAmountController,
                                        bankNameTextController:
                                            bankNameTextController,
                                      ),
                                    }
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
                            child: BlocBuilder<CollectPaymentBloc,
                                CollectPaymentDataState>(
                              builder: (context, state) {
                                bool? isShowSubmit = state.isSubmitEnable;
                                return FilledButtonWidget(
                                  onButtonPress: isShowSubmit == true
                                      ? () async {
                                          context
                                              .read<CollectPaymentBloc>()
                                              .add(DisableSubmitButtonEvent());
                                          bool result =
                                              await InternetConnection()
                                                  .hasInternetAccess;
                                          if (result == false &&
                                              Platform.isIOS) {
                                            _showNoConnectionDialog();
                                          } else {
                                            context
                                                .read<CollectPaymentBloc>()
                                                .add(
                                                    SubmitCollectPaymentEvent());
                                          }
                                        }
                                      : null,
                                  title: context
                                      .collectionCommonLocalization.submitText,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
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
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class PaymentCashWidgets extends StatelessWidget {
  final CollectionPaymentEntity? paymentEntity;
  final List<DenominationEntity>? denominationList;
  final TextEditingController overdueAmountController;
  final TextEditingController notesAndCoinsCollectController;
  final TextEditingController receivedAmountController;
  final TextEditingController transactAmountController;
  final TextEditingController amountToBeReturnedController;
  final CollectPaymentDataState collectPaymentDataState;

  PaymentCashWidgets(
      {super.key,
      required this.paymentEntity,
      required this.denominationList,
      required this.overdueAmountController,
      required this.notesAndCoinsCollectController,
      required this.receivedAmountController,
      required this.transactAmountController,
      required this.amountToBeReturnedController,
      required this.collectPaymentDataState});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        DenominationWidget(
          denominationList: denominationList ?? [],
          onValueChanged: () {
            context.read<CollectPaymentBloc>().add(
                CollectPaymentFieldChangeEvent(
                    selectField: CollectPaymentEnum.denominationList));
          },
          onDeletePressed: (value) {
            context
                .read<CollectPaymentBloc>()
                .add(DenominationListEvent(isDelete: true, value: value));
            context
                .read<CollectPaymentBloc>()
                .add(CollectPaymentFieldChangeEvent(
                  selectField: CollectPaymentEnum.denominationList,
                  denominationList: denominationList,
                ));
          },
          onAddPressed: (value) {
            context
                .read<CollectPaymentBloc>()
                .add(DenominationListEvent(isAdd: true, value: value));
            context
                .read<CollectPaymentBloc>()
                .add(CollectPaymentFieldChangeEvent(
                  selectField: CollectPaymentEnum.denominationList,
                  denominationList: denominationList,
                ));
          },
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding16),
          child: Divider(
            thickness: kValueOne,
            color: context.getColor(AppColor.primary_light_grey1),
          ),
        ),
        OutlinedTextFieldWidgetV2(
          labelText: context
              .dispositionAndDepositionLocalization.totalNoOfNotesCoinsText,
          hintText: "",
          textEditingController: notesAndCoinsCollectController,
          readOnly: true,
          editEnabled: false,
        ),
        OutlinedTextFieldWidgetV2(
          labelText: context
              .dispositionAndDepositionLocalization.totalReceivedAmountText,
          hintText: "",
          prefixText: kRupees,
          textEditingController: receivedAmountController,
          readOnly: true,
          editEnabled: false,
          isError: (paymentEntity?.totalReceivedAmount ?? 0) <
              (paymentEntity?.totalTransactionAmount ?? 0),
          helperText: (paymentEntity?.totalReceivedAmount ?? 0) <
                      (paymentEntity?.totalTransactionAmount ?? 0) &&
                  (paymentEntity?.totalReceivedAmount ?? 0) > 0
              ? context.dispositionAndDepositionLocalization
                  .totalReceivedAmountLessErrorText
              : "",
        ),
        OutlinedTextFieldWidgetV2(
          labelText: context
              .dispositionAndDepositionLocalization.totalTransactionAmountText,
          isError: fieldErrorExist(
              collectPaymentDataState.listCollectionPaymentFieldError,
              CollectPaymentEnum.totalTransactionAmount),
          helperText: fieldErrorHelperText(
              collectPaymentDataState.listCollectionPaymentFieldError,
              CollectPaymentEnum.totalTransactionAmount),
          hintText: "",
          prefixText: kRupees,
          textEditingController: transactAmountController,
          readOnly: true,
          editEnabled: false,
        ),
        OutlinedTextFieldWidgetV2(
          labelText: context
              .dispositionAndDepositionLocalization.amountToBeReturnedText,
          hintText: "",
          prefixText: kRupees,
          textEditingController: amountToBeReturnedController,
          readOnly: true,
          editEnabled: false,
        ),
        Padding(padding: EdgeInsets.all(Constants.kPadding5)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding16),
          child: Divider(
            thickness: kValueOne,
            color: context.getColor(AppColor.primary_light_grey1),
          ),
        ),
        Padding(padding: EdgeInsets.all(Constants.kPadding15)),
      ],
    );
  }
}

List<String> getDropDownList(List<NestedConfigDropdown>? sourceOfFund) {
  return sourceOfFund?.map((element) => element.value).toList() ?? [];
}

bool fieldErrorExist(List<CollectionPaymentFieldError>? list,
    CollectPaymentEnum collectPaymentEnum) {
  bool isErrorExist = false;
  if (list == null || list.isEmpty) {
    return isErrorExist;
  }
  isErrorExist =
      list.any((item) => item.collectPaymentEnum == collectPaymentEnum);
  return isErrorExist;
}

String fieldErrorHelperText(List<CollectionPaymentFieldError>? list,
    CollectPaymentEnum collectPaymentEnum) {
  String errorMessage = "";
  if (list == null || list.isEmpty) {
    return "";
  }
  CollectionPaymentFieldError? collectionPaymentFieldError;
  try {
    collectionPaymentFieldError = list
        .firstWhere((item) => item.collectPaymentEnum == collectPaymentEnum);
  } catch (e) {
    log("Item not found in the list");
  }
  errorMessage = collectionPaymentFieldError != null
      ? collectionPaymentFieldError.errorMessage
      : "";
  return errorMessage;
}

class DDChequeInstrumentDetailsWidgets extends StatefulWidget {
  final String subDispositionType;
  final CollectPaymentDataState collectPaymentDataState;
  final TextEditingController accountHolderNameTextController;
  final TextEditingController accountNumberTextController;
  final TextEditingController confirmAccountNumberTextController;
  final TextEditingController ddChequeNumberTextController;
  final TextEditingController totalTransactAmountTextController;
  final TextEditingController bankNameTextController;

  DDChequeInstrumentDetailsWidgets({
    super.key,
    required this.subDispositionType,
    required this.collectPaymentDataState,
    required this.accountHolderNameTextController,
    required this.accountNumberTextController,
    required this.confirmAccountNumberTextController,
    required this.ddChequeNumberTextController,
    required this.totalTransactAmountTextController,
    required this.bankNameTextController,
  });

  @override
  State<DDChequeInstrumentDetailsWidgets> createState() =>
      _DDChequeInstrumentDetailsWidgetsState();
}

class _DDChequeInstrumentDetailsWidgetsState
    extends State<DDChequeInstrumentDetailsWidgets> {
  void addListenerFormFields(BuildContext context) {
    widget.accountHolderNameTextController.addListener(() {
      updateDataChangeEvent(context, CollectPaymentEnum.accountHolderName,
          widget.accountHolderNameTextController.text.toString());
    });
    widget.accountNumberTextController.addListener(() {
      updateDataChangeEvent(context, CollectPaymentEnum.accountNumber,
          widget.accountNumberTextController.text.toString());
    });
    widget.confirmAccountNumberTextController.addListener(() {
      updateDataChangeEvent(context, CollectPaymentEnum.confirmAccountNumber,
          widget.confirmAccountNumberTextController.text.toString());
    });
    widget.ddChequeNumberTextController.addListener(() {
      updateDataChangeEvent(context, CollectPaymentEnum.ddChequeNumber,
          widget.ddChequeNumberTextController.text.toString());
    });
  }

  void updateDataChangeEvent(
      BuildContext context, CollectPaymentEnum collectPaymentEnum, String value,
      {bool checkValidation = false}) {
    context.read<CollectPaymentBloc>().add(CollectPaymentFieldChangeEvent(
        selectField: collectPaymentEnum, selectedFieldValue: value));
  }

  @override
  Widget build(BuildContext context) {
    addListenerFormFields(context);
    return Wrap(
      children: [
        Padding(
          padding: const EdgeInsets.all(Constants.kPadding16),
          child: Text(
            context.dispositionAndDepositionLocalization.instrumentDetailsText,
            style: AppFonts.georamaRegular14,
          ),
        ),
        OutlinedTextFieldWidgetV2(
          isError: fieldErrorExist(
              widget.collectPaymentDataState.listCollectionPaymentFieldError,
              CollectPaymentEnum.accountHolderName),
          helperText: fieldErrorExist(
                  widget
                      .collectPaymentDataState.listCollectionPaymentFieldError,
                  CollectPaymentEnum.accountHolderName)
              ? context.allocatedAccountLocalization
                  .accountHolderNameCannotMoreThan255Digits
              : "",
          labelText: context
              .dispositionAndDepositionLocalization.accountHolderNameText,
          isMandatory: true,
          hintText: "",
          textEditingController: widget.accountHolderNameTextController,
          inputFormatters: [
            NoLeadingSpaceFormatter(),
            FilteringTextInputFormatter.allow(RegExp(kAlphaRegXText))
          ],
        ),
        OutlinedTextFieldWidgetV2(
          helperIconData: FOSIcons.error_icon,
          isError: fieldErrorExist(
              widget.collectPaymentDataState.listCollectionPaymentFieldError,
              CollectPaymentEnum.accountNumber),
          helperText: fieldErrorHelperText(
              widget.collectPaymentDataState.listCollectionPaymentFieldError,
              CollectPaymentEnum.accountNumber),
          obscureText: true,
          obscuringCharacter: kObscuringCharacterX,
          labelText:
              context.dispositionAndDepositionLocalization.accountNumberText,
          maxLines: 1,
          isMandatory: true,
          hintText: "",
          textEditingController: widget.accountNumberTextController,
          keyBoardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        OutlinedTextFieldWidgetV2(
          helperIconData: FOSIcons.error_icon,
          isError: fieldErrorExist(
              widget.collectPaymentDataState.listCollectionPaymentFieldError,
              CollectPaymentEnum.confirmAccountNumber),
          helperText: fieldErrorHelperText(
              widget.collectPaymentDataState.listCollectionPaymentFieldError,
              CollectPaymentEnum.confirmAccountNumber),
          labelText: context
              .dispositionAndDepositionLocalization.confirmAccountNumberText,
          isMandatory: true,
          hintText: "",
          textEditingController: widget.confirmAccountNumberTextController,
          keyBoardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        OutlinedTextFieldWidgetV2(
          isError: widget.subDispositionType.contains(kCheque)
              ? fieldErrorExist(
                  widget
                      .collectPaymentDataState.listCollectionPaymentFieldError,
                  CollectPaymentEnum.chequeNumber)
              : widget.subDispositionType.contains(kDD)
                  ? fieldErrorExist(
                      widget.collectPaymentDataState
                          .listCollectionPaymentFieldError,
                      CollectPaymentEnum.ddChequeNumber)
                  : false,
          helperText: widget.subDispositionType.contains(kCheque)
              ? fieldErrorHelperText(
                  widget
                      .collectPaymentDataState.listCollectionPaymentFieldError,
                  CollectPaymentEnum.chequeNumber)
              : widget.subDispositionType.contains(kDD)
                  ? fieldErrorHelperText(
                      widget.collectPaymentDataState
                          .listCollectionPaymentFieldError,
                      CollectPaymentEnum.ddChequeNumber)
                  : "",
          maxLines: 1,
          labelText: widget.subDispositionType.contains(kCheque)
              ? context.dispositionAndDepositionLocalization.chequeNumberText
              : context.dispositionAndDepositionLocalization.ddNumberText,
          isMandatory: true,
          hintText: "",
          keyBoardType: TextInputType.number,
          textEditingController: widget.ddChequeNumberTextController,
          inputFormatters: [
            widget.subDispositionType.contains(kDD)
                ? LengthLimitingTextInputFormatter(6)
                : FilteringTextInputFormatter.allow(
                    RegExp(kAlphaNumericRegXText))
          ],
        ),
        OutlinedTextFieldDatePickerWidget(
          title: widget.subDispositionType.contains(kCheque)
              ? context.dispositionAndDepositionLocalization.chequeDateText
              : context.dispositionAndDepositionLocalization.ddDateText,
          subtitle: widget.subDispositionType.contains(kCheque)
              ? context.dispositionAndDepositionLocalization.chequeDateText
              : context.dispositionAndDepositionLocalization.ddDateText,
          isMandatory: true,
          isEditable: true,
          fieldLength: 12,
          value: "",
          fieldRules: [],
          jsonKey: JsonKey.chequeDate.name,
          valRegex: "",
          onChanged: (String value) {
            DateTime selectedDate =
                DateFormat(DateFormater.dMMyyyy).parse(value);
            String formattedDate =
                DateFormat(DateFormater.ddMMyyyy).format(selectedDate);
            updateDataChangeEvent(
                context, CollectPaymentEnum.calenderDate, formattedDate);
          },
        ),
        OutlinedTextFieldWidgetWithLoader(
            collectPaymentDataState: widget.collectPaymentDataState,
            isShowLoader: false,
            onTextChangeListener: (value) {
              updateDataChangeEvent(context, CollectPaymentEnum.ifsc, value);
              if (value.length == kIfscCodeLength11) {
                context
                    .read<CollectPaymentBloc>()
                    .add(SearchIfscCodeEvent(value));
              }
            }),
        Padding(
          padding: const EdgeInsets.only(
              left: Constants.kPadding20,
              right: Constants.kPadding20,
              top: Constants.kSize2),
          child: Text(
            "${widget.collectPaymentDataState.paymentEntity?.bankName} ${widget.collectPaymentDataState.paymentEntity?.branchName}",
            style: AppFonts.georamaRegular12
                .copyWith(color: context.getColor(AppColor.primary_grey)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
              top: Constants.kPadding32,
              bottom: Constants.kPadding10,
              left: Constants.kPadding16,
              right: Constants.kPadding16),
          child: Divider(
            thickness: kValueOne,
            color: context.getColor(AppColor.primary_light_grey1),
          ),
        ),
        OutlinedTextFieldWidgetV2(
          labelText: context
              .dispositionAndDepositionLocalization.totalTransactionAmountText,
          isMandatory: true,
          hintText: "",
          prefixText: "$kRupees ",
          textEditingController: widget.totalTransactAmountTextController,
          readOnly: true,
          editEnabled: false,
        ),
      ],
    );
  }
}

class OutlinedTextFieldWidgetWithLoader extends StatefulWidget {
  final bool isShowLoader;
  final Function(String) onTextChangeListener;
  final CollectPaymentDataState collectPaymentDataState;

  OutlinedTextFieldWidgetWithLoader(
      {required this.isShowLoader,
      required this.onTextChangeListener,
      required this.collectPaymentDataState});

  @override
  State<OutlinedTextFieldWidgetWithLoader> createState() =>
      _OutlinedTextFieldWidgetWithLoaderState();
}

class _OutlinedTextFieldWidgetWithLoaderState
    extends State<OutlinedTextFieldWidgetWithLoader> {
  TextEditingController ifscTextController = TextEditingController();

  @override
  void initState() {
    super.initState();
    ifscTextController.addListener(() {
      widget.onTextChangeListener(ifscTextController.text.toString());
    });
  }

  @override
  void dispose() {
    ifscTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedTextFieldWidgetV2(
      helperIconData: FOSIcons.error_icon,
      isError: fieldErrorExist(
          widget.collectPaymentDataState.listCollectionPaymentFieldError,
          CollectPaymentEnum.ifsc),
      helperText: fieldErrorHelperText(
          widget.collectPaymentDataState.listCollectionPaymentFieldError,
          CollectPaymentEnum.ifsc),
      labelText: context.dispositionAndDepositionLocalization.ifscCodeText,
      isMandatory: true,
      maxLines: kMaxLines1,
      maxChars: kIfscCodeLength11,
      trailingIcon: widget.isShowLoader
          ? Center(
              heightFactor: 1,
              widthFactor: 1,
              child: SizedBox(
                height: Constants.kSize20,
                width: Constants.kSize20,
                child: CircularProgressIndicator(
                  strokeWidth: Constants.kSize2,
                ),
              ),
            )
          : const IgnorePointer(),
      hintText: "",
      textEditingController: ifscTextController,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(kAlphaNumericRegXText))
      ],
    );
  }
}
