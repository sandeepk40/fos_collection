import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/assets/json_key.dart";
import "package:dls/assets/network_call_constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/drop_down/drop_down_menu_widget.dart";
import "package:dls/widgets/drop_down/drop_down_searchable_widget.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/components/search_widget_component.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../add_address_widget_keys.dart";
import "../../domain/entities/add_address_enums.dart";
import "../bloc/add_address_bloc.dart";
import "add_address_screen_actions.dart";
import "components/current_address_widget.dart";

class AddAddressScreen extends StatelessWidget {
  AddAddressScreen(
      {Key? key,
      this.addAddressScreenActions,
      required this.hpaNumber,
      required this.addressType,
      required this.phoneNumber});

  final String hpaNumber;
  final String phoneNumber;
  final String addressType;

  final AddAddressScreenActions? addAddressScreenActions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => AddAddressBloc(),
        child: AddAdressView(
            hpaNumber: hpaNumber,
            phoneNumber: phoneNumber,
            addressType: addressType,
            addAddressScreenActions:
                addAddressScreenActions ?? AddAddressScreenActions()),
      ),
    );
  }
}

class AddAdressView extends StatefulWidget {
  AddAdressView(
      {Key? key,
      this.addAddressScreenActions,
      required this.hpaNumber,
      required this.addressType,
      required this.phoneNumber});

  final AddAddressScreenActions? addAddressScreenActions;
  final String hpaNumber;
  final String phoneNumber;
  final String addressType;

  @override
  State<AddAdressView> createState() => _AddAdressViewState();
}

class _AddAdressViewState extends State<AddAdressView> {
  TextEditingController? textEditingControllerCity;
  TextEditingController? textEditingControllerTaluka;
  TextEditingController? textEditingControllerDistrict;
  TextEditingController? textEditingControllerState;
  TextEditingController? textEditingControllerAddressLine1;
  TextEditingController? textEditingControllerAddressLine2;
  TextEditingController? textEditingControllerAddressLine3;

  @override
  void dispose() {
    textEditingControllerCity?.dispose();
    textEditingControllerTaluka?.dispose();
    textEditingControllerDistrict?.dispose();
    textEditingControllerState?.dispose();
    textEditingControllerAddressLine1?.dispose();
    textEditingControllerAddressLine2?.dispose();
    textEditingControllerAddressLine3?.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    textEditingControllerCity = TextEditingController();
    textEditingControllerTaluka = TextEditingController();
    textEditingControllerDistrict = TextEditingController();
    textEditingControllerState = TextEditingController();
    textEditingControllerAddressLine1 = TextEditingController();
    textEditingControllerAddressLine2 = TextEditingController();
    textEditingControllerAddressLine3 = TextEditingController();
  }

  void addListenerFormFields(BuildContext context) {
    textEditingControllerAddressLine1?.addListener(() {
      widget.addAddressScreenActions?.updateFieldValueEvent(
          textEditingControllerAddressLine1?.text ?? "",
          context,
          AddAddressFields.addressLine1);
    });

    textEditingControllerAddressLine2?.addListener(() {
      widget.addAddressScreenActions?.updateFieldValueEvent(
          textEditingControllerAddressLine2?.text ?? "",
          context,
          AddAddressFields.addressLine2);
    });

    textEditingControllerAddressLine3?.addListener(() {
      widget.addAddressScreenActions?.updateFieldValueEvent(
          textEditingControllerAddressLine3?.text ?? "",
          context,
          AddAddressFields.addressLine3);
    });
  }

  Future<dynamic> apiCallback(NetworkCall apiCall,
      {String searchString = ""}) async {
    if (searchString.length > kSearchTextLength2) {
      List<String>? zipCodes = await BlocProvider.of<AddAddressBloc>(context)
          .searchZipCode(searchString: searchString);
      return zipCodes;
    } else {
      return [""];
    }
  }

  @override
  Widget build(BuildContext context) {
    addListenerFormFields(context);
    return Scaffold(
      key: AddAddressWidgetKeys.scaffold,
      resizeToAvoidBottomInset: true,
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.dispositionAndDepositionLocalization.addAddress,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
          key: AddAddressWidgetKeys.backButton,
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: Colors.black,
          ),
          onPressed: () {
            var state = context.read<AddAddressBloc>().state;
            if (state.addAddressEntity != null) {
              widget.addAddressScreenActions?.showPopUpOnBackPress(context);
            } else {
              widget.addAddressScreenActions?.onBackButtonTap();
            }
          },
        ),
        trailingIcons: <Widget>[
          FutureBuilder<bool>(
            future: CommonUtils.getNetworkStatus(),
            builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
              return kebabMenuButton(
                  key: GlobalKey(),
                  menuOptions: [
                    MenuOptionModel(
                        menuType: MenuOptions.helpDesk,
                        isEnabled: snapshot.data ?? false,
                        index: 0),
                  ],
                  popList: [],
                  onItemSelected: (onItemSelected) {
                    switch (onItemSelected) {
                      case 0:
                        {
                          widget.addAddressScreenActions
                              ?.openRaiseTicketScreen();
                        }
                        break;
                    }
                  });
            },
          ),
        ],
      ),
      body: BlocConsumer<AddAddressBloc, AddAddressDataState>(
        listener: (context, state) {
          if (state.addAddressStatus == AddAddressStatus.addAddressFailure) {
            context.showSnackBarView(
                key: AddAddressWidgetKeys.failureSnakbar,
                state.errorMessage ??
                    context.collectionCommonLocalization.failureText);
          } else if (state.addAddressStatus ==
              AddAddressStatus.addAdressSuccess) {
            widget.addAddressScreenActions
                ?.showPopUpAddressSaved(context, isAddressUpdated: true);
          }
        },
        builder: (context, state) {
          textEditingControllerCity?.text =
              state.addAddressEntity?.cityVillage ?? "";
          textEditingControllerState?.text =
              state.addAddressEntity?.state ?? "";
          textEditingControllerTaluka?.text =
              state.addAddressEntity?.taluka ?? "";
          textEditingControllerDistrict?.text =
              state.addAddressEntity?.district ?? "";

          if (state.addAddressStatus == AddAddressStatus.locateFromMap) {
            textEditingControllerAddressLine1?.text =
                state.addAddressEntity?.addressLine1 ?? "";
            textEditingControllerAddressLine2?.text =
                state.addAddressEntity?.addressLine2 ?? "";
            textEditingControllerAddressLine3?.text =
                state.addAddressEntity?.addressLine3 ?? "";
          }

          return Container(
            key: AddAddressWidgetKeys.addAddressFieldContainer,
            color: context.getColor(AppColor.primary_background_white),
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
                            bottom: Constants.kPadding20,
                          ),
                          padding: EdgeInsets.symmetric(
                              vertical: Constants.kPadding12),
                          decoration: BoxDecoration(
                            color: AppColors.primaryWhite,
                            borderRadius:
                                BorderRadius.circular(Constants.kSize10),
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
                                key: AddAddressWidgetKeys.searchWidget,
                                hpaNumber: widget.hpaNumber,
                                isDisableSearch: true,
                                label: context
                                    .collectionCommonLocalization.hpaText,
                                isOutLinedSearchBox: true,
                              ),
                              CurrentAddressWidget(
                                latitude: state.addAddressEntity?.latitiude,
                                longitude: state.addAddressEntity?.longitude,
                                isLocationSelected:
                                    (state.addAddressEntity?.isPinCodeValid ??
                                            false) &&
                                        (state.isLocateAddressFromMap ?? false),
                                address: state.addAddressEntity?.fullAddress,
                                locateOnMap: (latitude, longitude) {
                                  widget.addAddressScreenActions
                                      ?.openLocateOnMap(
                                          context, latitude, longitude);
                                },
                              ),
                              OutlinedTextFieldWidgetV2(
                                hintText: "",
                                labelText: context
                                    .collectionCommonLocalization.addressLine1,
                                textEditingController:
                                    textEditingControllerAddressLine1 ??
                                        TextEditingController(),
                                isMandatory: true,
                              ),
                              OutlinedTextFieldWidgetV2(
                                hintText: "",
                                labelText: context
                                    .collectionCommonLocalization.addressLine2,
                                textEditingController:
                                    textEditingControllerAddressLine2 ??
                                        TextEditingController(),
                                isMandatory: true,
                              ),
                              OutlinedTextFieldWidgetV2(
                                hintText: "",
                                labelText: context
                                    .collectionCommonLocalization.addressLine3,
                                textEditingController:
                                    textEditingControllerAddressLine3 ??
                                        TextEditingController(),
                              ),
                              DropDownSearchableWidget(
                                isError:
                                    (state.addAddressEntity?.isPinCodeValid ??
                                            true)
                                        ? false
                                        : true,
                                helperText:
                                    (state.addAddressEntity?.isPinCodeValid ??
                                            true)
                                        ? ""
                                        : context.collectionCommonLocalization
                                            .pleaseEnterValidPinCode,
                                fieldLength: kPincodeLength,
                                apiCallback: apiCallback,
                                jsonKey: JsonKey.pincode.name,
                                isMandatory: true,
                                labelText: context
                                    .collectionCommonLocalization.pinCode,
                                onDropDownSelection: (value) {
                                  if ((value ?? "").isNotEmpty) {
                                    widget.addAddressScreenActions
                                        ?.updatePinCodeEvent(
                                            pinCode: value ?? "",
                                            context: context,
                                            isPinCodeSelect: true,
                                            isPincodeError: false);
                                  } else {
                                    widget.addAddressScreenActions
                                        ?.updatePinCodeEvent(
                                            pinCode: value ?? "",
                                            context: context,
                                            isPinCodeSelect: false,
                                            isPincodeError: true);
                                  }
                                },
                                onDropDownSearch: (value) {
                                  widget.addAddressScreenActions
                                      ?.updatePinCodeEvent(
                                          pinCode: value ?? "",
                                          context: context,
                                          isPinCodeSelect: false,
                                          isPincodeError: false);
                                },
                                onChangedWithError:
                                    (isSelected, error, iconData) {
                                  if (error.isNotEmpty) {
                                    if (state
                                            .addAddressEntity!.pincode!.length >
                                        kSearchTextLength2) {
                                      widget.addAddressScreenActions
                                          ?.updatePinCodeEvent(
                                              pinCode: "",
                                              context: context,
                                              isPinCodeSelect: false,
                                              isPincodeError: true);
                                    }
                                  }
                                },
                                fieldRules: [kSearchRegXText],
                                selectedValue:
                                    state.addAddressEntity?.pincode ?? "",
                                isEditable: true,
                              ),
                              Padding(
                                  padding: const EdgeInsets.only(
                                      left: Constants.kPadding20,
                                      right: Constants.kPadding20,
                                      top: Constants.kSize10),
                                  child: DropdownMenuWidget(
                                    key: AddAddressWidgetKeys.cityWidgetKey,
                                    hintText: context
                                        .collectionCommonLocalization
                                        .cityVillageLocation,
                                    isMandatory: true,
                                    selectedItem:
                                        state.addAddressEntity?.cityVillage ??
                                            "",
                                    errorIcon: FOSIcons.error_icon,
                                    errorText: kRequiredFieldMsg,
                                    dropdownItems:
                                        state.addAddressEntity?.cities ?? [],
                                    width:
                                        CommonUtils.getDropDownWidth(context),
                                    onSelected: (selectedValue) {
                                      if (state.addAddressEntity?.cityVillage !=
                                          selectedValue) {
                                        widget.addAddressScreenActions
                                            ?.updateCityEvent(
                                                cityName: selectedValue,
                                                context: context,
                                                pinCode: state.addAddressEntity
                                                        ?.pincode ??
                                                    "");
                                      }
                                    },
                                  )),
                              Padding(
                                  padding: const EdgeInsets.only(
                                      left: Constants.kPadding20,
                                      right: Constants.kPadding20,
                                      top: Constants.kSize10),
                                  child: DropdownMenuWidget(
                                    key: AddAddressWidgetKeys.talukaWidgetKey,
                                    hintText: context
                                        .collectionCommonLocalization.taluka,
                                    selectedItem:
                                        state.addAddressEntity?.taluka,
                                    errorIcon: FOSIcons.error_icon,
                                    errorText: kRequiredFieldMsg,
                                    dropdownItems:
                                        state.addAddressEntity?.talukas ?? [],
                                    width:
                                        CommonUtils.getDropDownWidth(context),
                                    onSelected: (selectedValue) {
                                      widget.addAddressScreenActions
                                          ?.updateFieldValueEvent(selectedValue,
                                              context, AddAddressFields.taluka);
                                    },
                                  )),
                              OutlinedTextFieldWidgetV2(
                                isMandatory: true,
                                editEnabled: false,
                                hintText: "",
                                labelText: context
                                    .collectionCommonLocalization.district,
                                textEditingController:
                                    textEditingControllerDistrict ??
                                        TextEditingController(),
                              ),
                              OutlinedTextFieldWidgetV2(
                                isMandatory: true,
                                editEnabled: false,
                                hintText: "",
                                labelText:
                                    context.collectionCommonLocalization.state,
                                textEditingController:
                                    textEditingControllerState ??
                                        TextEditingController(),
                              ),
                              // OutlinedTextFieldWidgetV2(
                              //   isMandatory: true,
                              //   labelText: context.collectionCommonLocalization
                              //       .cityVillageLocation,
                              //   hintText: "",
                              //   onChanged: (value) {},
                              //   editEnabled: false,
                              //   textEditingController:
                              //       textEditingControllerCity ??
                              //           TextEditingController(),
                              // ),
                              // OutlinedTextFieldWidgetV2(
                              //   editEnabled: false,
                              //   hintText: "",
                              //   labelText:
                              //       context.collectionCommonLocalization.taluka,
                              //   textEditingController:
                              //       textEditingControllerTaluka ??
                              //           TextEditingController(),
                              // ),
                              // OutlinedTextFieldWidgetV2(
                              //   isMandatory: true,
                              //   editEnabled: false,
                              //   hintText: "",
                              //   labelText: context
                              //       .collectionCommonLocalization.district,
                              //   textEditingController:
                              //       textEditingControllerDistrict ??
                              //           TextEditingController(),
                              // ),
                              // OutlinedTextFieldWidgetV2(
                              //   isMandatory: true,
                              //   editEnabled: false,
                              //   hintText: "",
                              //   labelText:
                              //       context.collectionCommonLocalization.state,
                              //   textEditingController:
                              //       textEditingControllerState ??
                              //           TextEditingController(),
                              // ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: Constants.kPadding20,
                          right: Constants.kPadding20,
                          bottom: Constants.kPadding30),
                      child: FilledButtonWidget(
                        onButtonPress:
                            state.addAddressEntity?.isSubmitEnabled == true
                                ? () async {
                                    widget.addAddressScreenActions
                                        ?.submitButtonClick(
                                            context: context,
                                            addressType: widget.addressType,
                                            hpaNumber: widget.hpaNumber,
                                            phoneNumber: widget.phoneNumber);
                                  }
                                : null,
                        title: context.collectionCommonLocalization.submitText,
                      ),
                    )
                  ],
                ),
                if (state.addAddressStatus == AddAddressStatus.showloader) ...[
                  Container(
                    key: AddAddressWidgetKeys.loader,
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
}
