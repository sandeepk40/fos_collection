import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:localization/localization.dart";

import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../bloc/add_claims_bloc.dart";
// import "../../../raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
// import "../../../ticket_detail/presentation/ui/ticket_detail_screen.dart";
// import "../bloc/helpdesk_ticket_bloc.dart";
// import "components/helpdesk_ticket_widget.dart";
// import "helpdesk_ticket_actions.dart";

class AddClaimsScreen extends StatelessWidget {
  const AddClaimsScreen({super.key});
  // const AddClaimsScreen({super.key, this.helpdeskActions});
  // final HelpdeskActions? helpdeskActions;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => AddClaimsBloc(), child: AddClaimsView()
        // HelpDeskView(helpdeskActions: helpdeskActions ?? HelpdeskActions()),
        );
  }
}

class AddClaimsView extends StatefulWidget {
  // final HelpdeskActions? helpdeskActions;

  // const HelpDeskView({super.key, this.helpdeskActions});
  const AddClaimsView({super.key});

  @override
  State<AddClaimsView> createState() => _AddClaimsViewState();
}

class _AddClaimsViewState extends State<AddClaimsView> {
  TextEditingController _customerNameController = TextEditingController();

  TextEditingController _applicaitonId = TextEditingController();
  @override
  void initState() {
    context.read<AddClaimsBloc>().add(InitAddClaimsPageEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          getTranslated(context, "claims"),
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
                onItemSelected: (onItemSelected) {
                  switch (onItemSelected) {
                    case 0:
                      {
                        // widget.helpdeskActions?.onHelpDeskKebabMenuTap();
                      }
                  }
                }),
          ),
        ],
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: "backButton",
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
            _showClaimsSubmittedSuccessfullPopUp();
          } else if (state.status == AddClaimsStateStatus.failure) {
            _showFailurePopup();
          } else if (state.status == AddClaimsStateStatus.closePopup) {
            Navigator.of(context, rootNavigator: true).pop("dialog");
            //Remove later
            // Future.delayed(const Duration(seconds: 5)).then((val) {
            //   // Your logic here
            //   Navigator.of(context, rootNavigator: true).pop('dialog');
            // });
          }
        },
        builder: (context, state) {
          if (state.status == AddClaimsStateStatus.updateData ||
              state.status == AddClaimsStateStatus.success) {
            return Padding(
              padding: const EdgeInsets.only(
                  left: Constants.kPadding20,
                  right: Constants.kPadding20,
                  top: Constants.kPadding20),
              child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: context
                            .getColor(AppColor.primary_shadow_black)
                            .withOpacity(0.1),
                        blurRadius: 10,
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
                            jsonKey: "",
                            labelText: "Mode of Travel",
                            isMandatory: true,
                            isEditable: true,
                            dropdownItems: state.modeOfTravelList ?? [],
                            selectedItem:
                                state.addClaimsData?.modeOfTravel ?? "",
                            onDropDownSelection: (selectedValue) {
                              context.read<AddClaimsBloc>().add(
                                  updateModeOfTravelEvent(
                                      modeOfTravel: selectedValue ?? ""));
                              // if (documentType != null) {
                              //   widget._addNewDocumentCubit.updateDocumentType(
                              //     documentType: documentType,
                              //   );

                              //   // isEditableDocumentName = true;

                              //   widget._addNewDocumentCubit
                              //       .apiCallback(NetworkCall.FILTER_SUBCATEGORIES);

                              //   widget._addNewDocumentCubit.validateAllFields();
                            },
                          ),
                          DropdownWidget(
                            jsonKey: "",
                            labelText: "Visit Purpose",
                            isMandatory: true,
                            isEditable: true,
                            dropdownItems: state.visitPurposeList ?? [],
                            selectedItem:
                                state.addClaimsData?.visitPurpose ?? "",
                            onDropDownSelection: (selectedValue) {
                              context.read<AddClaimsBloc>().add(
                                  updateVisitPurposeEvent(
                                      visitPurpose: selectedValue ?? ""));
                              // if (documentType != null) {
                              //   widget._addNewDocumentCubit.updateDocumentType(
                              //     documentType: documentType,
                              //   );

                              //   // isEditableDocumentName = true;

                              //   widget._addNewDocumentCubit
                              //       .apiCallback(NetworkCall.FILTER_SUBCATEGORIES);

                              //   widget._addNewDocumentCubit.validateAllFields();
                              // }
                            },
                          ),
                          (state.selectedVisitPurpose == "Customer"
                              ? SizedBox(
                                  child: Column(
                                  children: [
                                    OutlinedTextFieldWidgetV2(
                                      labelText: "Application ID",
                                      hintText: "Enter Application ID",
                                      textEditingController: _applicaitonId,
                                      // maxLines: 3,
                                      // editEnabled: true,
                                      isMandatory: true,
                                      onChanged: (value) async {
                                        // await widget.apiCallback?.call(
                                        //   NetworkCall
                                        //       .DEVIATIONS_AND_CONDITIONS_REMARKS,
                                        //   accordionIndex: accordionIndex,
                                        //   value: value,
                                        // );
                                      },
                                      // maxChars: 200,
                                    ),
                                    OutlinedTextFieldWidgetV2(
                                      labelText: "Customer Name",
                                      hintText: "Enter Customer Name",
                                      textEditingController:
                                          _customerNameController,
                                      // maxLines: 3,
                                      // editEnabled: true,
                                      isMandatory: true,
                                      onChanged: (value) async {
                                        // await widget.apiCallback?.call(
                                        //   NetworkCall
                                        //       .DEVIATIONS_AND_CONDITIONS_REMARKS,
                                        //   accordionIndex: accordionIndex,
                                        //   value: value,
                                        // );
                                      },
                                      // maxChars: 200,
                                    ),
                                  ],
                                ))
                              : IgnorePointer()),
                          DropdownWidget(
                            jsonKey: "",
                            labelText: "Purpose",
                            isMandatory: true,
                            isEditable: true,
                            dropdownItems: state.claimsPurposeList ?? [],
                            selectedItem: state.addClaimsData?.purpose ?? "",
                            onDropDownSelection: (selectedValue) {
                              context.read<AddClaimsBloc>().add(
                                  updatePurposeEvent(
                                      purpose: selectedValue ?? ""));
                              // if (documentType != null) {
                              //   widget._addNewDocumentCubit.updateDocumentType(
                              //     documentType: documentType,
                              //   );

                              //   // isEditableDocumentName = true;

                              //   widget._addNewDocumentCubit
                              //       .apiCallback(NetworkCall.FILTER_SUBCATEGORIES);

                              //   widget._addNewDocumentCubit.validateAllFields();
                              // }
                            },
                          ),
                          DropdownWidget(
                            jsonKey: "",
                            labelText: "Sub Purpose",
                            isMandatory: true,
                            isEditable: true,
                            dropdownItems: state.claimsSubPurposeList ?? [],
                            selectedItem: "",
                            onDropDownSelection: (documentName) {
                              // if (documentName != null) {
                              //   widget._addNewDocumentCubit.updateDocumentName(
                              //     documentName: documentName,
                              //   );

                              //   widget._addNewDocumentCubit.validateAllFields();
                              // }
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
            return NoDataFoundWidget();
          }
        },
      ),
      bottomNavigationBar: BottomAppBar(
        color: context.getColor(AppColor.primary_background_white),
        child: Padding(
          padding: const EdgeInsets.all(Constants.kPadding20),
          child: FilledButtonWidget(
              title: "Submit",
              onButtonPress: () {
                context.read<AddClaimsBloc>().add(SubmitClaimsEvent());
              },
              width: MediaQuery.of(context).size.width),
        ),
      ),
    );
  }

  void _showLoadingPopUp() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          image: AppAsset.circular_loader,
          title: "",
          subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: getTranslated(context, "please_wait"),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: Constants.kSize16,
                        color: context.getColor(AppColor.primary_black)),
                  ),
                ],
              )),
        );
      },
      barrierDismissible: false,
    );
  }

  void _showClaimsSubmittedSuccessfullPopUp() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          image: AppAsset.document_success,
          title: "Submitted Successfully",
          primaryButtonTitle: "OK", //Add to localization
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
          title: getTranslated(context, "technical_error"),
          primaryButtonTitle: getTranslated(context, "close"),
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
          },
        );
      },
      barrierDismissible: true,
    );
  }
}
