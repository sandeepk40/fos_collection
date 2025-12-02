import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";

import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/claims_widget_keys.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/user_restrictions_dialog_helper.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../bloc/add_claims_bloc.dart";

class AddClaimsScreen extends StatelessWidget {
  const AddClaimsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => AddClaimsBloc(), child: AddClaimsView());
  }
}

class AddClaimsView extends StatefulWidget {
  const AddClaimsView({super.key});

  @override
  State<AddClaimsView> createState() => _AddClaimsViewState();
}

class _AddClaimsViewState extends State<AddClaimsView> {
  late TextEditingController _customerNameController;
  late TextEditingController _applicationIdController;
  @override
  void initState() {
    _customerNameController = TextEditingController();
    _applicationIdController = TextEditingController();

    context.read<AddClaimsBloc>().add(InitAddClaimsPageEvent());
    super.initState();
  }

  @override
  void dispose() {
    _customerNameController.dispose();
    _applicationIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: AddClaimsWidgetKeys.scaffold,
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.collectionCommonLocalization.claims,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          Visibility(
            visible: false,
            child: kebabMenuButton(
                key: GlobalKey(),
                popList: [
                  context.collectionCommonLocalization.raiseATicketText,
                  context.allocatedAccountLocalization.addContactNumberText,
                  context.allocatedAccountLocalization.addAddressText
                ],
                onItemSelected: (onItemSelected) {}),
          ),
        ],
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: ClaimsConstants.kBackButton,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: BlocConsumer<AddClaimsBloc, AddClaimsPageState>(
        listener: (context, state) {
          if (state.status == AddClaimsStateStatus.loading) {
            _showLoadingPopUp();
          } else if (state.status == AddClaimsStateStatus.claimsUpdated) {
            _showClaimsSubmittedSuccessfulPopUp();
            _applicationIdController.clear();
            _customerNameController.clear();
          } else if (state.status == AddClaimsStateStatus.failure) {
            _showFailurePopup();
          } else if (state.status == AddClaimsStateStatus.closePopup) {
            Navigator.of(context, rootNavigator: true).pop("dialog");
          } else if (state.restriction != null &&
              state.restriction!.isNotEmpty) {
            List<RestrictionType> restriction = state.restriction!;
            UserRestrictionsDialogHelper.showPopUp(
                buildContext: context, restrictionType: restriction.first);
          }
        },
        builder: (context, state) {
          if (state.status == AddClaimsStateStatus.success) {
            return Padding(
              padding: const EdgeInsets.only(
                  left: Constants.kPadding20,
                  right: Constants.kPadding20,
                  top: Constants.kPadding20),
              child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Constants.kSize10),
                    boxShadow: [
                      BoxShadow(
                        color: context
                            .getColor(AppColor.primary_shadow_black)
                            .withOpacity(0.1),
                        blurRadius: Constants.kSize10,
                      ),
                    ],
                  ),
                  child: Card(
                    elevation: 0,
                    color: context.getColor(AppColor.primary_background_white),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DropdownWidget(
                            jsonKey: ClaimsConstants.kModeOfTravel,
                            labelText: context
                                .collectionCommonLocalization.modeOfTravel,
                            isMandatory: true,
                            isEditable: true,
                            dropdownItems: state.modeOfTravelList ?? [],
                            selectedItem:
                                state.addClaimsData?.modeOfTravel ?? "",
                            onDropDownSelection: (selectedValue) {
                              context.read<AddClaimsBloc>().add(
                                  updateModeOfTravelEvent(
                                      modeOfTravel: selectedValue ?? ""));
                            },
                          ),
                          DropdownWidget(
                            jsonKey: ClaimsConstants.kVisitPurpose,
                            labelText: context
                                .collectionCommonLocalization.visitPurpose,
                            isMandatory: true,
                            isEditable: true,
                            dropdownItems: state.visitPurposeList ?? [],
                            selectedItem:
                                state.addClaimsData?.visitPurpose ?? "",
                            onDropDownSelection: (selectedValue) {
                              context.read<AddClaimsBloc>().add(
                                  updateVisitPurposeEvent(
                                      visitPurpose: selectedValue ?? ""));
                            },
                          ),
                          (state.selectedVisitPurpose ==
                                  ClaimsConstants.kCustomer
                              ? SizedBox(
                                  child: Column(
                                  children: [
                                    OutlinedTextFieldWidgetV2(
                                      maxChars: kAddClaimsTextFieldMaxLength,
                                      labelText: context
                                          .collectionCommonLocalization
                                          .applicationId,
                                      hintText: context
                                          .collectionCommonLocalization
                                          .enterApplicationId,
                                      textEditingController:
                                          _applicationIdController,
                                      helperText:
                                          state.addClaimsData?.applicationId ==
                                                  ""
                                              ? context
                                                  .collectionCommonLocalization
                                                  .thisFieldIsRequired
                                              : "",
                                      helperIconData:
                                          state.addClaimsData?.applicationId ==
                                                  ""
                                              ? FOSIcons.error_icon
                                              : null,
                                      isError:
                                          state.addClaimsData?.applicationId ==
                                                  ""
                                              ? true
                                              : false,
                                      isMandatory: true,
                                      inputFormatters: <TextInputFormatter>[
                                        FilteringTextInputFormatter.allow(
                                            RegExp(ClaimsConstants
                                                .kAlphaNumericRegex)),
                                      ],
                                      onChanged: (value) async {
                                        context.read<AddClaimsBloc>().add(
                                            updateApplicationIdEvent(
                                                applicationID: value));
                                      },
                                    ),
                                    OutlinedTextFieldWidgetV2(
                                      maxChars: kAddClaimsTextFieldMaxLength,
                                      labelText: context
                                          .collectionCommonLocalization
                                          .customerName,
                                      hintText: context
                                          .collectionCommonLocalization
                                          .enterCustomerName,
                                      helperIconData:
                                          state.addClaimsData?.customerName ==
                                                  ""
                                              ? FOSIcons.error_icon
                                              : null,
                                      helperText:
                                          state.addClaimsData?.customerName ==
                                                  ""
                                              ? context
                                                  .collectionCommonLocalization
                                                  .thisFieldIsRequired
                                              : "",
                                      isError:
                                          state.addClaimsData?.customerName ==
                                                  ""
                                              ? true
                                              : false,
                                      textEditingController:
                                          _customerNameController,
                                      inputFormatters: <TextInputFormatter>[
                                        FilteringTextInputFormatter.allow(
                                            RegExp(
                                                ClaimsConstants.kAlphaRegex)),
                                      ],
                                      isMandatory: true,
                                      onChanged: (value) async {
                                        context.read<AddClaimsBloc>().add(
                                            updateCustomerNameEvent(
                                                customerName: value));
                                      },
                                    ),
                                  ],
                                ))
                              : IgnorePointer()),
                          DropdownWidget(
                            jsonKey: ClaimsConstants.kPurpose,
                            labelText:
                                context.collectionCommonLocalization.purpose,
                            isMandatory: true,
                            isEditable: true,
                            dropdownItems: state.claimsPurposeSubpurposeList
                                    ?.map((e) => e.value)
                                    .toList() ??
                                [],
                            selectedItem: state.addClaimsData?.purpose ?? "",
                            onDropDownSelection: (selectedValue) {
                              context.read<AddClaimsBloc>().add(
                                  updatePurposeEvent(
                                      purpose: selectedValue ?? "",
                                      index: state.claimsPurposeSubpurposeList
                                              ?.map((e) => e.value)
                                              .toList()
                                              .indexOf(selectedValue ?? "") ??
                                          -1));
                            },
                          ),
                          DropdownWidget(
                            jsonKey: ClaimsConstants.kSubPurpose,
                            labelText:
                                context.collectionCommonLocalization.subPurpose,
                            isMandatory: true,
                            isEditable: true,
                            dropdownItems: state.selectedIssuePosition == -1
                                ? []
                                : state
                                        .claimsPurposeSubpurposeList?[
                                            state.selectedIssuePosition ?? 0]
                                        .children
                                        ?.map((e) => e.value)
                                        .toList() ??
                                    [],
                            selectedItem: state.addClaimsData?.subPurpose ?? "",
                            onDropDownSelection: (selectedValue) {
                              context.read<AddClaimsBloc>().add(
                                  updateSubPurposeEvent(
                                      subPurpose: selectedValue ?? "",
                                      index: state
                                              .claimsPurposeSubpurposeList?[
                                                  state.selectedIssuePosition ??
                                                      0]
                                              .children
                                              ?.map((e) => e.value)
                                              .toList()
                                              .indexOf(selectedValue ?? "") ??
                                          -1));
                            },
                          ),
                          SizedBox(
                            height: Constants.kPadding20,
                          )
                        ],
                      ),
                    ),
                  )),
            );
          } else {
            return NoDataFoundWidget(
                title: context
                    .collectionCommonLocalization.facingSomeTechnicalIssue);
          }
        },
      ),
      bottomNavigationBar: BottomAppBar(
        color: context.getColor(AppColor.primary_background_white),
        child: Padding(
          padding: const EdgeInsets.all(Constants.kPadding20),
          child: BlocBuilder<AddClaimsBloc, AddClaimsPageState>(
            builder: (context, state) {
              return FilledButtonWidget(
                  title: context.collectionCommonLocalization.submitText,
                  onButtonPress: state.onSubmitButton == true
                      ? () {
                          context
                              .read<AddClaimsBloc>()
                              .add(SubmitClaimsEvent());
                        }
                      : null,
                  width: MediaQuery.of(context).size.width);
            },
          ),
        ),
      ),
    );
  }

  void _showLoadingPopUp() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return PopScope(
          onPopInvokedWithResult: (bool didPop, Object? result) => false,
          child: DialogBoxWidget(
            image: AppAsset.circular_loader,
            title: "",
            subTitle: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: context.collectionCommonLocalization.pleaseWait,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: Constants.kSize16,
                          color: context.getColor(AppColor.primary_black)),
                    ),
                  ],
                )),
          ),
        );
      },
      barrierDismissible: false,
    );
  }

  void _showClaimsSubmittedSuccessfulPopUp() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          image: AppAsset.document_success,
          title: context.collectionCommonLocalization.submittedSuccessfully,
          primaryButtonTitle: context.collectionCommonLocalization.ok,
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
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

  void _showFailurePopup() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          image: AppAsset.technical_error,
          title: context.collectionCommonLocalization.technicalError,
          primaryButtonTitle: context.collectionCommonLocalization.close,
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
          },
        );
      },
    );
  }
}
