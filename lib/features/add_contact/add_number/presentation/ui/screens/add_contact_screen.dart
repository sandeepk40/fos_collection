import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../../core/components/search_widget_component.dart";
import "../../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/extensions/context_extensions.dart";
import "../../../../../../core/utils/add_contact_dialog_helper.dart";
import "../../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../bloc/add_contact_bloc.dart";
import "add_contact_screen_actions.dart";

class AddContactScreen extends StatelessWidget {
  AddContactScreen({
    super.key,
    required this.hpaNumber,
    this.contactNumberList,
    this.primaryAddressEntity,
    this.addContactScreenActions,
  });

  final String hpaNumber;
  final List<ContactNumberEntity>? contactNumberList;
  final AddContactScreenActions? addContactScreenActions;
  final AddressEntity? primaryAddressEntity;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddContactBloc(),
      child: AddContactScreenView(
          addContactScreenActions:
              addContactScreenActions ?? AddContactScreenActions(),
          hpaNumber: hpaNumber,
          primaryAddressEntity: primaryAddressEntity,
          contactNumberList: contactNumberList),
    );
  }
}

class AddContactScreenView extends StatefulWidget {
  final String hpaNumber;
  final List<ContactNumberEntity>? contactNumberList;
  final AddContactScreenActions? addContactScreenActions;
  final AddressEntity? primaryAddressEntity;

  AddContactScreenView({
    required this.hpaNumber,
    this.contactNumberList,
    this.addContactScreenActions,
    this.primaryAddressEntity,
  });

  @override
  State<AddContactScreenView> createState() => _AddContactScreenViewState();
}

class _AddContactScreenViewState extends State<AddContactScreenView> {
  final maxCharForInput = 10;
  final jsonFc = "FC_Disposition";

  late TextEditingController textEditingController;

  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    textEditingController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: AddContactWidgetKeys.scaffold,
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.allocatedAccountLocalization.addContactNumberText,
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
            if (textEditingController.text.isNotEmpty) {
              AddContactDialogHelper.onBackButtonPopup(context);
            } else {
              widget.addContactScreenActions?.onBackButtonTap();
            }
          },
        ),
        trailingIcons: <Widget>[
          kebabMenuButton(
              key: GlobalKey(),
              popList: [context.collectionCommonLocalization.helpdeskText],
              onItemSelected: (onItemSelected) {
                switch (onItemSelected) {
                  case 0:
                    {
                      widget.addContactScreenActions?.openRaiseTicketScreen();
                    }
                }
              }),
        ],
      ),
      body: BlocConsumer<AddContactBloc, AddContactDataState>(
        listener: (context, state) {
          var toastMessage = state.toastMessage;
          if (toastMessage != null) {
            context.showSnackBarView(
                getToastMessage(message: toastMessage, context: context));
          }
          if (state.status == AddContactStatus.success) {
            widget.addContactScreenActions?.openOtpVerifictaionAddContactScreen(
              addContactNumberOperations:  AddContactNumberOperations.addAndVerify,
              hpaNumber: widget.hpaNumber,
              contactNumberEntity: widget.contactNumberList,
              primaryAddressEntity: widget.primaryAddressEntity,
              primaryMobileNumber: state.data?.primaryMobileNumber ?? "",
              mobileNumber: state.data?.mobileNumber ?? "",
            );
          }
          if (state.alert == AddContactAlert.noValidNumber) {
            AddContactDialogHelper.showPopupForNoValidNumber(
                context,
                context.collectionCommonLocalization
                    .noValidNumberForAuthentication,
                "");
          }
          if (state.status == AddContactStatus.failureWithoutOtp) {
            AddContactDialogHelper.showDialogForWithoutOtpValidation(
              context: context,
              image: AppAsset.document_failed,
              primaryButtonTitle: context.collectionCommonLocalization.ok,
              title: context.collectionCommonLocalization.failureText,
              subTitle: context.collectionCommonLocalization.tryAgain,
            );
          }

          if (state.status == AddContactStatus.successWithoutOtp) {
            AddContactDialogHelper.showDialogForWithoutOtpValidation(
              context: context,
              image: AppAsset.document_success,
              primaryButtonTitle: context.collectionCommonLocalization.ok,
              title: context.collectionCommonLocalization.newNumberAdded,
              subTitle: context.collectionCommonLocalization.noCommunication,
              onCloseClick: () =>
                  collectionGlobalNavigatorKey.currentState?.pop(true),
              onClickOk: () =>
                  collectionGlobalNavigatorKey.currentState?.pop(true),
            );
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              Container(
                color: AppColors.primaryBackgroundWhite,
                child: Column(children: [
                  Expanded(
                    flex: 9,
                    child: Container(
                      margin: EdgeInsets.only(
                        left: Constants.kPadding20,
                        right: Constants.kPadding20,
                        top: Constants.kPadding16,
                        bottom: Constants.kPadding40,
                      ),
                      padding:
                          EdgeInsets.symmetric(vertical: Constants.kPadding12),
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
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            SearchWidgetComponent(
                              isDisableSearch: true,
                              key: ValueKey(kpaymentHpa),
                              hpaNumber: widget.hpaNumber,
                              label:
                                  context.collectionCommonLocalization.hpaText,
                              isOutLinedSearchBox: true,
                            ),
                            DropdownWidget(
                              dropdownItems: [],
                              selectedItem:
                                  context.collectionCommonLocalization.mobile,
                              labelText: context
                                  .collectionCommonLocalization.phoneType,
                              jsonKey: jsonFc,
                              isEditable: false,
                              isRemoveFloatingOverlay: true,
                              onDropDownSelection: (String? selection) {},
                              isMandatory: true,
                            ),
                            OutlinedTextFieldWidgetV2(
                              key: AddContactWidgetKeys.numberTextField,
                              helperIconData: FOSIcons.error_icon,
                              isError: state.isNumberDuplicate ?? false,
                              helperText: state.isNumberDuplicate ?? false
                                  ? context.collectionCommonLocalization
                                      .numberAlreadyExists
                                  : "",
                              hintText: "",
                              maxChars: maxCharForInput,
                              keyBoardType: TextInputType.number,
                              labelText: context.collectionCommonLocalization
                                  .mobileContactNumber,
                              textEditingController: textEditingController,
                              isMandatory: true,
                              onChanged: (enterText) {
                                context
                                    .read<AddContactBloc>()
                                    .add(OnNumberUpdated(number: enterText));
                              },
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  Checkbox(
                                    value: state.isSaveWithoutOtp,
                                    activeColor: context
                                        .getColor(AppColor.secondary_blue),
                                    onChanged: (isChecked) {
                                      context
                                          .read<AddContactBloc>()
                                          .add(ToggleSaveWithouOtpEvent());
                                    },
                                  ),
                                  Text(
                                    context.collectionCommonLocalization
                                        .saveWithoutOTPVerification,
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                ],
                              ),
                            ),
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
                    child: BlocBuilder<AddContactBloc, AddContactDataState>(
                      builder: (context, state) {
                        bool? isShowSubmit;
                        isShowSubmit = state.data?.isSubmitEnabled;
                        return FilledButtonWidget(
                          key: AddContactWidgetKeys.verifyButton,
                          onButtonPress: isShowSubmit == true
                              ? () {
                                  context.read<AddContactBloc>().add(
                                        OnVerifyEvent(
                                          primaryAddressEntity:
                                              widget.primaryAddressEntity,
                                          hpaNumber: widget.hpaNumber,
                                          mobileNumber:
                                              state.data?.mobileNumber ?? "",
                                          contactNumberList:
                                              widget.contactNumberList,
                                        ),
                                      );
                                }
                              : null,
                          title: context.collectionCommonLocalization.proceed,
                        );
                      },
                    ),
                  ),
                ]),
              ),
              if (state.isShowLoader ?? false) ...[CustomLoadingIndicator()]
            ],
          );
        },
      ),
    );
  }

  String getToastMessage(
      {required AddContactToastMessage message,
      required BuildContext context}) {
    switch (message) {
      case AddContactToastMessage.failure:
        return context.collectionCommonLocalization.failureText;
      case AddContactToastMessage.noInternet:
        return context.collectionCommonLocalization.noInternetConnectionMessage;
      case AddContactToastMessage.noRecordFound:
        return context.collectionCommonLocalization.noDataExists;
    }
  }
}
