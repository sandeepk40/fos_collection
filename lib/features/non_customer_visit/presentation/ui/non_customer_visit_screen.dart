import "dart:developer";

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
import "package:dls/widgets/drop_down/drop_down_menu_widget.dart";
import "package:dls/widgets/drop_down/drop_down_searchable_widget.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:localization/localization.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../../core/constants/non_customer_visit_widget_keys.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../collection_dashboard/presentation/ui/screens/home_screen.dart";
import "../../../common/locate_map/domain/entities/locate_map_address.dart";
import "../../../common/locate_map/presentation/ui/locate_on_map_screen.dart";
import "../../../common/master_config.dart";
import "../../../widgets/custom_dialog_box_widget.dart";
import "../../../widgets/offline_widget.dart";
import "../../non_customer_visit_constants.dart";
import "../bloc/bloc/non_customer_visit_bloc.dart";

class NonCustomerVisitPage extends StatelessWidget {
  const NonCustomerVisitPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => NonCustomerVisitBloc(),
        child: NonCustomerVisitView(),
      ),
    );
  }
}

class NonCustomerVisitView extends StatefulWidget {
  const NonCustomerVisitView({super.key});

  @override
  State<NonCustomerVisitView> createState() => _NonCustomerVisitViewState();
}

class _NonCustomerVisitViewState extends State<NonCustomerVisitView> {
  late TextEditingController hpaNumberController;
  late TextEditingController visitTypeController;
  late TextEditingController adressLine1Controller;
  late TextEditingController adressLine2Controller;
  late TextEditingController adressLine3Controller;
  late TextEditingController pincodeController;
  late TextEditingController cityVillageLocationController;
  late TextEditingController talukaController;
  late TextEditingController districtController;
  late TextEditingController stateController;
  late final NetworkConnectivityInfo _networkInfo;
  bool _isOnline = false;

  Future<void> _checkConnectivity() async {
    final status = await _networkInfo.isInternetAvailable();
    setState(() {
      _isOnline = status;
    });
  }

  @override
  void initState() {
    context.read<NonCustomerVisitBloc>().add(InitialNonCustomerVisitEvent());
    hpaNumberController = TextEditingController();
    visitTypeController = TextEditingController();
    adressLine1Controller = TextEditingController();
    adressLine2Controller = TextEditingController();
    adressLine3Controller = TextEditingController();
    pincodeController = TextEditingController();
    cityVillageLocationController = TextEditingController();
    talukaController = TextEditingController();
    districtController = TextEditingController();
    stateController = TextEditingController();
    _networkInfo = NetworkConnectivityInfo();
    _checkConnectivity();
    super.initState();
  }

  @override
  void dispose() {
    hpaNumberController.dispose();
    visitTypeController.dispose();
    adressLine1Controller.dispose();
    adressLine2Controller.dispose();
    adressLine3Controller.dispose();
    pincodeController.dispose();
    cityVillageLocationController.dispose();
    talukaController.dispose();
    districtController.dispose();
    stateController.dispose();
    super.dispose();
  }

  void _nonCustomerVisitSuccessDialogPopup({
    required bool isSuccess,
    String? errorMessage = "",
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: NonCustomerVisitWidgetKeys.successAlert,
          image:
              isSuccess ? AppAsset.document_success : AppAsset.document_failed,
          title: isSuccess
              ? context.collectionCommonLocalization.nonCustomerVisitSuccess
              : context.collectionCommonLocalization.nonCustomerVisitFailed,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: errorMessage,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black),
                  ),
            ),
          ),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.pop(context);

            collectionGlobalNavigatorKey.currentState
                ?.popUntil((route) => route.isFirst);
          },
        );
      },
      barrierDismissible: false,
    );
  }

  String buildFullAddress() {
    if (adressLine1Controller.text.trim().isEmpty) return "";
    if (adressLine2Controller.text.trim().isEmpty) return "";
    if (cityVillageLocationController.text.trim().isEmpty) return "";
    if (districtController.text.trim().isEmpty) return "";
    if (stateController.text.trim().isEmpty) return "";
    if (pincodeController.text.trim().length != 6) return "";
    return [
      adressLine1Controller.text.trim(),
      adressLine2Controller.text.trim(),
      adressLine3Controller.text.trim(),
      cityVillageLocationController.text.trim(),
      talukaController.text.trim(),
      districtController.text.trim(),
      stateController.text.trim(),
      pincodeController.text.trim(),
    ].where((e) => e.isNotEmpty).join(", ");
  }

  Future<dynamic> _branchApiCallback(
    NetworkCall call, {
    String searchString = "",
  }) async {
    return context.read<NonCustomerVisitBloc>().searchBranches(
          searchString: searchString,
        );
  }

  String getVisitLocationTypeName(String visitLocation, BuildContext context) {
    switch (visitLocation) {
      case NonCustomerVisitConstants.kPoliceStation:
        return context.collectionCommonLocalization.policeStationName;

      case NonCustomerVisitConstants.kCourt:
        return context.collectionCommonLocalization.courtName;

      case NonCustomerVisitConstants.kYard:
        return context.collectionCommonLocalization.yardName;

      case NonCustomerVisitConstants.kBranch:
        return context.collectionCommonLocalization.branchName;

      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: NonCustomerVisitWidgetKeys.scaffold,
      resizeToAvoidBottomInset: true,
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.collectionCommonLocalization.nonCustomerVisit,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
          key: NonCustomerVisitWidgetKeys.backButton,
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: Colors.black,
            semanticLabel: "backButton",
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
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
                        localStorage: Storage.localManager,
                      );
              }
            },
          ),
          Expanded(
            child:
                BlocConsumer<NonCustomerVisitBloc, NonCustomerVisitDataState>(
              listener: (context, state) {
                if (state.success == true) {
                  _nonCustomerVisitSuccessDialogPopup(isSuccess: true);
                }
                if (state.success == false) {
                  _nonCustomerVisitSuccessDialogPopup(
                    isSuccess: false,
                    errorMessage: state.errorMessage,
                  );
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
                                  vertical: Constants.kPadding12,
                                ),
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
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: Constants.kPadding20,
                                            right: Constants.kPadding20,
                                            top: Constants.kSize10,
                                          ),
                                          child: DropdownMenuWidget(
                                            key: NonCustomerVisitWidgetKeys
                                                .visitTypeKey,
                                            hintText: context
                                                .collectionCommonLocalization
                                                .visitTo,
                                            isMandatory: true,
                                            selectedItem:
                                                state.entity?.visitType ?? "",
                                            dropdownItems: MasterConfig
                                                .dataConfig
                                                .nonCustomerVisitType,
                                            width: CommonUtils.getDropDownWidth(
                                              context,
                                            ),
                                            onSelected: (selectedValue) {
                                              if (selectedValue !=
                                                  NonCustomerVisitConstants
                                                      .kBranch) {
                                                context
                                                    .read<
                                                        NonCustomerVisitBloc>()
                                                    .add(
                                                        ResetNonCustomerVisitFieldsEvent());

                                                hpaNumberController.clear();
                                                visitTypeController.clear();
                                                adressLine1Controller.clear();
                                                adressLine2Controller.clear();
                                                adressLine3Controller.clear();
                                                pincodeController.clear();
                                                cityVillageLocationController
                                                    .clear();
                                                talukaController.clear();
                                                districtController.clear();
                                                stateController.clear();

                                                context
                                                    .read<
                                                        NonCustomerVisitBloc>()
                                                    .add(
                                                      NonCustomerVisitFieldChangedEvent(
                                                        visitLocationName: "",
                                                      ),
                                                    );
                                              }
                                              context
                                                  .read<NonCustomerVisitBloc>()
                                                  .add(
                                                      ResetNonCustomerVisitFieldsEvent());

                                              hpaNumberController.clear();
                                              visitTypeController.clear();
                                              adressLine1Controller.clear();
                                              adressLine2Controller.clear();
                                              adressLine3Controller.clear();
                                              pincodeController.clear();
                                              cityVillageLocationController
                                                  .clear();
                                              talukaController.clear();
                                              districtController.clear();
                                              stateController.clear();
                                              context
                                                  .read<NonCustomerVisitBloc>()
                                                  .add(
                                                    NonCustomerVisitFieldChangedEvent(
                                                      visitType: selectedValue,
                                                    ),
                                                  );
                                            },
                                          ),
                                        ),
                                        if (state.entity?.visitType != "") ...{
                                          OutlinedTextFieldWidgetV2(
                                            key: NonCustomerVisitWidgetKeys
                                                .hpaNumberTextWidget,
                                            labelText: context
                                                .collectionCommonLocalization
                                                .hpaNumber,
                                            hintText: "",
                                            isMandatory: true,
                                            textEditingController:
                                                hpaNumberController,
                                            inputFormatters: [
                                              FilteringTextInputFormatter.allow(
                                                  RegExp(r'[a-zA-Z0-9]'))
                                            ],
                                            onChanged: (value) {
                                              context
                                                  .read<NonCustomerVisitBloc>()
                                                  .add(
                                                    NonCustomerVisitFieldChangedEvent(
                                                      loanAccountNumber: value,
                                                    ),
                                                  );
                                            },
                                          ),
                                          if (state.entity?.visitType ==
                                              NonCustomerVisitConstants
                                                  .kBranch) ...{
                                            DropDownSearchableWidget(
                                              apiCallback: _branchApiCallback,
                                              jsonKey: JsonKey.branchCode.name,
                                              isMandatory: true,
                                              labelText: context
                                                  .collectionCommonLocalization
                                                  .branchName,
                                              onDropDownSelection: (value) {
                                                context
                                                    .read<
                                                        NonCustomerVisitBloc>()
                                                    .add(
                                                      NonCustomerVisitFieldChangedEvent(
                                                        visitLocationName:
                                                            value ?? "",
                                                      ),
                                                    );
                                              },
                                              onDropDownSearch: (_) {},
                                              onChangedWithError: (
                                                isSelected,
                                                error,
                                                iconData,
                                              ) {},
                                              fieldRules: [kSearchRegXText],
                                              selectedValue: state.entity
                                                      ?.visitLocationName ??
                                                  "",
                                              isEditable: true,
                                            ),
                                          } else ...{
                                            OutlinedTextFieldWidgetV2(
                                              key: NonCustomerVisitWidgetKeys
                                                  .visitLocationTypeTextWidget,
                                              labelText:
                                                  getVisitLocationTypeName(
                                                state.entity?.visitType ?? "",
                                                context,
                                              ),
                                              hintText: "",
                                              isMandatory: true,
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .allow(
                                                        RegExp(r'[a-zA-Z0-9 ]'))
                                              ],
                                              textEditingController:
                                                  visitTypeController,
                                              onChanged: (value) {
                                                context
                                                    .read<
                                                        NonCustomerVisitBloc>()
                                                    .add(
                                                      NonCustomerVisitFieldChangedEvent(
                                                        visitLocationName:
                                                            value,
                                                      ),
                                                    );
                                              },
                                            ),
                                          },
                                          if (_isOnline == true) ...{
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal:
                                                    Constants.kPadding20,
                                                vertical: Constants.kPadding16,
                                              ),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 16,
                                                  vertical: 14,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: Color(
                                                    0xFFE6F2FF,
                                                  ), // light blue bg
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      context
                                                          .collectionCommonLocalization
                                                          .captureYourLocation,
                                                      style: AppFonts
                                                          .georamaMedium14
                                                          .copyWith(
                                                        color: Colors.black87,
                                                      ),
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        collectionGlobalNavigatorKey
                                                            .currentState
                                                            ?.push(
                                                          MaterialPageRoute(
                                                            settings:
                                                                RouteSettings(
                                                              name: AppRouteNames
                                                                  .locateOnMapScreen,
                                                            ),
                                                            builder: (context) {
                                                              return LocateOnMapScreen(
                                                                latitude: state
                                                                    .entity!
                                                                    .latitude,
                                                                longitude: state
                                                                    .entity!
                                                                    .longitude,
                                                              );
                                                            },
                                                          ),
                                                        )
                                                            .then((
                                                          locateMapAddress,
                                                        ) {
                                                          if (locateMapAddress !=
                                                              null) {
                                                            LocateMapAddress
                                                                address =
                                                                locateMapAddress;
                                                            adressLine1Controller
                                                                    .text =
                                                                address
                                                                    .addressLine1!;
                                                            adressLine2Controller
                                                                    .text =
                                                                address
                                                                    .addressLine2!;
                                                            pincodeController
                                                                    .text =
                                                                address
                                                                    .pinCode!;
                                                            cityVillageLocationController
                                                                    .text =
                                                                address.city!;
                                                            districtController
                                                                    .text =
                                                                address
                                                                    .district!;
                                                            stateController
                                                                    .text =
                                                                address.state!;
                                                            context
                                                                .read<
                                                                    NonCustomerVisitBloc>()
                                                                .add(
                                                                  NonCustomerVisitFieldChangedEvent(
                                                                    address: address
                                                                        .fullAddress
                                                                        .toString(),
                                                                    latitude:
                                                                        address
                                                                            .latitude,
                                                                    longitude:
                                                                        address
                                                                            .longitude,
                                                                  ),
                                                                );
                                                          }
                                                        });
                                                        ;
                                                      },
                                                      child: Text(
                                                        context
                                                            .collectionCommonLocalization
                                                            .locateOnMap,
                                                        style: AppFonts
                                                            .georamaMedium14
                                                            .copyWith(
                                                          color: Colors.blue,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            if (state.entity?.visitType !=
                                                NonCustomerVisitConstants
                                                    .kBranch) ...{
                                              OutlinedTextFieldWidgetV2(
                                                key: NonCustomerVisitWidgetKeys
                                                    .addressline1TextWidget,
                                                labelText: context
                                                    .collectionCommonLocalization
                                                    .addressLine1,
                                                maxChars: MasterConfig
                                                    .dataConfig
                                                    .kAddressMaxLength,
                                                hintText: "",
                                                isMandatory: true,
                                                textEditingController:
                                                    adressLine1Controller,
                                                onChanged: (value) {
                                                  adressLine1Controller.text =
                                                      value;
                                                  context
                                                      .read<
                                                          NonCustomerVisitBloc>()
                                                      .add(
                                                        NonCustomerVisitFieldChangedEvent(
                                                          address:
                                                              buildFullAddress(),
                                                        ),
                                                      );
                                                },
                                              ),
                                              OutlinedTextFieldWidgetV2(
                                                key: NonCustomerVisitWidgetKeys
                                                    .addressline2TextWidget,
                                                labelText: context
                                                    .collectionCommonLocalization
                                                    .addressLine2,
                                                hintText: "",
                                                maxChars: MasterConfig
                                                    .dataConfig
                                                    .kAddressMaxLength,
                                                isMandatory: true,
                                                textEditingController:
                                                    adressLine2Controller,
                                                onChanged: (value) {
                                                  adressLine2Controller.text =
                                                      value;
                                                  context
                                                      .read<
                                                          NonCustomerVisitBloc>()
                                                      .add(
                                                        NonCustomerVisitFieldChangedEvent(
                                                          address:
                                                              buildFullAddress(),
                                                        ),
                                                      );
                                                },
                                              ),
                                              OutlinedTextFieldWidgetV2(
                                                key: NonCustomerVisitWidgetKeys
                                                    .addressline3TextWidget,
                                                labelText: context
                                                    .collectionCommonLocalization
                                                    .addressLine3,
                                                maxChars: MasterConfig
                                                    .dataConfig
                                                    .kAddressMaxLength,
                                                hintText: "",
                                                textEditingController:
                                                    adressLine3Controller,
                                                onChanged: (value) {
                                                  adressLine3Controller.text =
                                                      value;
                                                  context
                                                      .read<
                                                          NonCustomerVisitBloc>()
                                                      .add(
                                                        NonCustomerVisitFieldChangedEvent(
                                                          address:
                                                              buildFullAddress(),
                                                        ),
                                                      );
                                                },
                                              ),
                                              OutlinedTextFieldWidgetV2(
                                                key: NonCustomerVisitWidgetKeys
                                                    .pincodeTextWidget,
                                                labelText: context
                                                    .collectionCommonLocalization
                                                    .pinCode,
                                                hintText: "",
                                                isMandatory: true,
                                                textEditingController:
                                                    pincodeController,
                                                keyBoardType:
                                                    TextInputType.number,
                                                isError: pincodeController
                                                        .text.length !=
                                                    6,
                                                helperText: pincodeController
                                                            .text.length !=
                                                        6
                                                    ? context
                                                        .collectionCommonLocalization
                                                        .pleaseEnterValidPinCode
                                                    : "",
                                                onChanged: (value) {
                                                  context
                                                      .read<
                                                          NonCustomerVisitBloc>()
                                                      .add(
                                                        NonCustomerVisitFieldChangedEvent(
                                                          address:
                                                              buildFullAddress(),
                                                        ),
                                                      );
                                                },
                                              ),
                                              OutlinedTextFieldWidgetV2(
                                                key: NonCustomerVisitWidgetKeys
                                                    .cityVillageLocationWidget,
                                                labelText: context
                                                    .collectionCommonLocalization
                                                    .cityVillageLocation,
                                                hintText: "",
                                                isMandatory: true,
                                                textEditingController:
                                                    cityVillageLocationController,
                                                onChanged: (value) {
                                                  cityVillageLocationController
                                                      .text = value;
                                                  context
                                                      .read<
                                                          NonCustomerVisitBloc>()
                                                      .add(
                                                        NonCustomerVisitFieldChangedEvent(
                                                          address:
                                                              buildFullAddress(),
                                                        ),
                                                      );
                                                },
                                              ),
                                              OutlinedTextFieldWidgetV2(
                                                key: NonCustomerVisitWidgetKeys
                                                    .talukaWidget,
                                                labelText: context
                                                    .collectionCommonLocalization
                                                    .taluka,
                                                hintText: "",
                                                textEditingController:
                                                    talukaController,
                                                onChanged: (value) {
                                                  talukaController.text = value;
                                                  context
                                                      .read<
                                                          NonCustomerVisitBloc>()
                                                      .add(
                                                        NonCustomerVisitFieldChangedEvent(
                                                          address:
                                                              buildFullAddress(),
                                                        ),
                                                      );
                                                },
                                              ),
                                              OutlinedTextFieldWidgetV2(
                                                key: NonCustomerVisitWidgetKeys
                                                    .districtTextWidget,
                                                labelText: context
                                                    .collectionCommonLocalization
                                                    .district,
                                                hintText: "",
                                                isMandatory: true,
                                                textEditingController:
                                                    districtController,
                                                onChanged: (value) {
                                                  districtController.text =
                                                      value;
                                                  context
                                                      .read<
                                                          NonCustomerVisitBloc>()
                                                      .add(
                                                        NonCustomerVisitFieldChangedEvent(
                                                          address:
                                                              buildFullAddress(),
                                                        ),
                                                      );
                                                },
                                              ),
                                              OutlinedTextFieldWidgetV2(
                                                key: NonCustomerVisitWidgetKeys
                                                    .stateTextWidget,
                                                labelText: context
                                                    .collectionCommonLocalization
                                                    .state,
                                                hintText: "",
                                                isMandatory: true,
                                                textEditingController:
                                                    stateController,
                                                onChanged: (value) {
                                                  stateController.text = value;
                                                  context
                                                      .read<
                                                          NonCustomerVisitBloc>()
                                                      .add(
                                                        NonCustomerVisitFieldChangedEvent(
                                                          address:
                                                              buildFullAddress(),
                                                        ),
                                                      );
                                                },
                                              ),
                                            },
                                          },
                                        },
                                      ],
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
                              bottom: Constants.kPadding30,
                            ),
                            child: FilledButtonWidget(
                              onButtonPress: state.isSubmitEnabled == true
                                  ? () async {
                                      context.read<NonCustomerVisitBloc>().add(
                                            SubmitNonCustomerVisitEvent(),
                                          );
                                    }
                                  : null,
                              title: context
                                  .collectionCommonLocalization.submitText,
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
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
