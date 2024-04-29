import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../../core/components/search_widget_component.dart";
import "../../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/extensions/context_extensions.dart";
import "../../../../../../core/utils/add_contact_dialog_helper.dart";
import "../../../../../../core/utils/user_restrictions_dialog_helper.dart";
import "../../../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../verify_number/presentation/ui/screens/otp_screen_add_contact.dart";
import "../../bloc/add_contact_bloc.dart";

class AddContactScreen extends StatelessWidget {
  AddContactScreen({
    super.key,
    required this.isSearched,
    this.hpaNumber,
    this.contactNumberList,
  });

  final String? hpaNumber;
  final bool isSearched;
  final List<ContactNumberEntity>? contactNumberList;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => AddContactBloc(),
        child: AddContactScreenView(isSearched: isSearched,hpaNumber: hpaNumber,contactNumberList: contactNumberList));
  }


}
class AddContactScreenView extends StatelessWidget {
  final String? hpaNumber;
  final bool isSearched;
  final List<ContactNumberEntity>? contactNumberList;
  final maxCharForInput=10;
  final jsonFc="FC_Disposition";

  TextEditingController textEditingController = TextEditingController();

  AddContactScreenView({
    required this.isSearched,
    this.hpaNumber,
    this.contactNumberList,
  });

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
                  if (collectionGlobalNavigatorKey.currentState!.canPop()) {
                    collectionGlobalNavigatorKey.currentState?.pop();
                  }
                }
              },
            ),
            trailingIcons: <Widget>[
              kebabMenuButton(
                  key: GlobalKey(),
                  popList: [
                    context.collectionCommonLocalization.raiseATicketText
                  ],
                  onItemSelected: (onItemSelected) {
                    switch (onItemSelected) {
                      case 0:
                        {
                          collectionGlobalNavigatorKey.currentState
                              ?.push(MaterialPageRoute(builder: (context) {
                            return RaiseATicketScreen();
                          }));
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
                  collectionGlobalNavigatorKey.currentState
                      ?.push(MaterialPageRoute(builder: (context) {
                    return OtpForAddContactScreen(
                        primaryMobileNumber: state.data?.primaryMobileNumber??"",
                        mobileNumber: state.data?.mobileNumber ?? "");
                  }));
                }

                if (state.alert == AddContactAlert.noValidNumber) {
                  UserRestrictionsDialogHelper.showPopupForMoreScreen(
                      context,
                       context.collectionCommonLocalization.noValidNumberForAuthentication,
                      "");
                }
              }, builder: (context, state) {
            return Stack(children: [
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
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              SearchWidgetComponent(
                                key: ValueKey(kpaymentHpa),
                                hpaNumber: isSearched?hpaNumber??"":state.data?.searchedHpaNumber??"",
                                onClickSearchIcon: (value) {
                                  context
                                      .read<AddContactBloc>()
                                      .add(OnHpaNumberSearchEvent(
                                    allocatedAccountsReqEntity:
                                    AllocatedAccountsReqEntity(
                                        searchText: value),
                                  ));
                                },
                                isDisableSearch: isSearched,
                                label: context
                                    .collectionCommonLocalization.hpaText,
                                isOutLinedSearchBox: true,
                              ),
                              DropdownWidget(
                                dropdownItems: [],
                                selectedItem: context.collectionCommonLocalization.mobile,
                                labelText: context.collectionCommonLocalization.phoneType,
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
                                    ? context.collectionCommonLocalization.numberAlreadyExists
                                    : "",
                                hintText: "",
                                maxChars: maxCharForInput,
                                keyBoardType: TextInputType.number,
                                labelText: context.collectionCommonLocalization.mobileContactNumber,
                                textEditingController: textEditingController,
                                isMandatory: true,
                                onChanged: (enterText) {
                                  context
                                      .read<AddContactBloc>()
                                      .add(OnNumberUpdated(number: enterText));
                                },
                              )
                            ],
                          ),
                        )),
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
                            context
                                .read<AddContactBloc>()
                                .add(OnVerifyEvent(contactNumberList:contactNumberList));
                          }
                              : null,
                          title: context.collectionCommonLocalization.verify,
                        );
                      },
                    ),
                  ),
                ]),
              ),
              if (state.isShowLoader == true) ...[CustomLoadingIndicator()]
            ]);
          }),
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