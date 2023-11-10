import "package:dls/assets/json_key.dart";
import "package:dls/widgets/text_field/generic_text_field_widget.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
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
import 'package:dls/widgets/drop_down/drop_down_summary_widget.dart';
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/ptp_mom/presentation/bloc/record_ptp_mom_bloc.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_contact_address_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_contact_mobile_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/mode_of_contact_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_date_component_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_time_component_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_text_field_widget.dart";
import "../../../account_details/domain/entities/address_entity.dart";
import "../../../account_details/domain/entities/contact_number_entity.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/mode_of_contact_widget.dart";
import "../../../allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "components/fc_card.dart";
import "components/mode_of_contact_widget.dart";
import "package:image_picker/image_picker.dart";

import "../../record_ptp_mom_constants.dart";
import "components/fc_card.dart";
import "components/textarea_with_character_count.dart";
import "components/image_capture_component.dart";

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
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          kRecordPtpMom,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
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
      body: Container(
        color: AppColors.primaryBackgroundWhite,
        child: Column(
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
                  padding: EdgeInsets.symmetric(vertical: Constants.kPadding12),
                  child: BlocBuilder<RecordPtpMomBloc, RecordPtpMomState>(
                    builder: (context, state) {
                      if (state is PtpMomFieldChangeState) {
                        return Wrap(
                            // to apply margin in the cross axis of the wrap
                            children: [
                              //TODO: Need to add hpa number
                              HpaNumberWidget(
                                  isFromLandingPage: widget.isFromLandingPage,
                                  hpaNumber: "7373893939393"),
                              if (state.selectModeOfContact != null) ...[
                                //state.accountDetailsEntity != null
                                RecordPtpMomFields(
                                  bloc: context.read<RecordPtpMomBloc>(),
                                  state: state,
                                )
                              ],
                            ]);
                      } else {
                        return Center(child: CircularProgressIndicator());
                      }
                    },
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: Constants.kPadding20,
                  right: Constants.kPadding20,
                  bottom: Constants.kPadding20),
              child: FilledButtonWidget(
                onButtonPress: null,
                title: kSubmit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HpaNumberWidget extends StatefulWidget {
  final bool isFromLandingPage;
  final String hpaNumber;

  HpaNumberWidget({required this.isFromLandingPage, required this.hpaNumber});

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
      editEnabled: widget.isFromLandingPage ? true : false,
      textEditingController: searchHpaNumberController,
      trailingIcon: widget.isFromLandingPage
          ? IconButton(
              icon: Icon(
                isHpaNumberCleared ? FOSIcons.search_icon : FOSIcons.cancel,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_grey),
                semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
              ),
              onPressed: () {
                if (isHpaNumberCleared &&
                    searchHpaNumberController.text.isNotEmpty) {
                  setState(() {
                    isHpaNumberCleared = false;
                  });
                  context.read<RecordPtpMomBloc>().add(OnSearchIconTapEvent(
                      accountDetailsRequestModel: AccountDetailsRequestModel(
                          hpaNumber: searchHpaNumberController.text)));
                } else {
                  setState(() {
                    isHpaNumberCleared = true;
                    searchHpaNumberController.clear();
                  });
                }
              },
            )
          : Icon(
              isHpaNumberCleared
                  ? FOSIcons.drop_down_down_arrow
                  : FOSIcons.cancel,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
            ),
    );
  }
}

class RecordPtpMomFields extends StatefulWidget {
  final RecordPtpMomBloc bloc;
  final PtpMomFieldChangeState state;

  RecordPtpMomFields({required this.bloc, required this.state});

  @override
  State<RecordPtpMomFields> createState() => _RecordPtpMomFieldsState();
}

class _RecordPtpMomFieldsState extends State<RecordPtpMomFields> {
  List<String> modeOfContact = [kCall, kVisit];

  final TextEditingController chooseAddressTextController =
      TextEditingController();
  final TextEditingController chooseContactTextController =
      TextEditingController();
  final TextEditingController addCommentTextController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    // widget.bloc.close();
    super.dispose();
  }

  void _showBottomSheetAddress(
      BuildContext context, List<AddressEntity> listAdressEntity) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kSize16),
            topRight: Radius.circular(Constants.kSize16)),
      ),
      useSafeArea: true,
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return FcContactAddressWidget(
          listAdressEntity: listAdressEntity,
          onAddressSelection: (selectedAddress, index) {
            widget.bloc.add(PtpMomFieldChangeEvent(
              selectField: PtpMomFieldSelect.address,
              selectAddressEntity: listAdressEntity[index],
            ));
            // listAdressEntity[index].isSelected = selectedAddress.isSelected;
            // setState(() {
            //   chooseAddressTextController.text =
            //       listAdressEntity[index].type.toString();
            // });
          },
        );
      },
    );
  }

  void _showBottomSheetContact(
      BuildContext context, List<ContactNumberEntity> listContactsEntity) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kSize16),
            topRight: Radius.circular(Constants.kSize16)),
      ),
      useSafeArea: true,
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return FcContactMobileWidget(
          listContactEntity: listContactsEntity,
          onContactSelection: (selectedAddress, index) {
            widget.bloc.add(PtpMomFieldChangeEvent(
              selectField: PtpMomFieldSelect.contact,
              selectContactEntity: listContactsEntity[index],
            ));
            // listContactsEntity[index].isSelected = selectedAddress.isSelected;
            // setState(() {
            //   chooseContactTextController.text =
            //       listContactsEntity[index].type.toString();
            // });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    chooseAddressTextController.text =
        widget.state.selectAddressEntity?.type.toString() ?? "";
    chooseContactTextController.text =
        widget.state.selectContactEntity?.type.toString() ?? "";

    return Wrap(
      runSpacing: Constants.kPadding8,
      children: [
        ModeOfContactWidget(
          title: "Mode of contact",
          isMandatory: true,
          radioOptions: widget.state.modeOfContact,
          selectedOption: widget.state.selectModeOfContact,
          onSelected: (selectedValue) {
            widget.bloc.add(PtpMomFieldChangeEvent(
              selectField: PtpMomFieldSelect.modeOfContact,
              selectModeOfContact: selectedValue,
            ));
          },
        ),
        if (widget.state.selectModeOfContact == kVisit) ...[
          DropdownWidget(
            dropdownItems: widget.state.personContactedEntities
                .map((e) => e.name)
                .toList(),
            selectedItem: widget.state.selectPersonContactedEntity?.name ?? "",
            labelText: "Person contacted",
            jsonKey: "FC_Person_contacted",
            isEditable: true,
            onDropDownSelection: (String? selection) {
              PersonContactedDataOfflineModelEntity? selectedValue;
              try {
                selectedValue = widget.state.personContactedEntities
                    .firstWhere((element) => element.name == selection);
              } catch (_) {}
              widget.bloc.add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.personContacted,
                selectPersonContactedEntity: selectedValue,
              ));
            },
            // onEditableChange: (bool editable) {},
            isMandatory: true,
            // isError: true,
            // helperIconData: FOSIcons.error_icon,
            // helperText: "Enter Person Contacted",
          ),
        ],
        // DropDownSummaryWidget
        DropdownWidget(
          dropdownItems:
              widget.state.dispositionEntities.map((e) => e.name).toList(),
          selectedItem: widget.state.selectDispositionEntity?.name ?? "",
          labelText: "Disposition",
          jsonKey: "FC_Disposition",
          isEditable: true,
          onDropDownSelection: (String? selection) {
            DispositionDataOfflineModelEntity? selectedValue;
            try {
              selectedValue = widget.state.dispositionEntities
                  .firstWhere((element) => element.name == selection);
            } catch (_) {}
            widget.bloc.add(PtpMomFieldChangeEvent(
              selectField: PtpMomFieldSelect.disposition,
              selectDispositionEntity: selectedValue,
            ));
          },
          // onEditableChange: (bool editable) {},
          isMandatory: true,
          // isError: true,
          // helperIconData: FOSIcons.error_icon,
          // helperText: "Enter Person Contacted",
        ),
        OutlinedTextFieldCurrencyWidget(
          prefixText: " ₹ ",
          title: "Amount",
          subtitle: "Subtitle Text",
          isMandatory: true,
          isEditable: true,
          fieldLength: 12,
          keyBoardType: TextInputType.number,
          value: "",
          jsonKey: "FC_Amount",
          labelText: "Currency",
          // isError: true,
          // helperText: "Please enter amount",
          onChanged: (value, isError, helperText) {
            double? selectedValue = double.tryParse(value.replaceAll(",", ""));
            widget.bloc.add(PtpMomFieldChangeEvent(
              selectField: PtpMomFieldSelect.amount,
              amount: selectedValue,
            ));
          },
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: Constants.kPadding20),
          child: FcDateComponentWidget(
            selectedDate: widget.state.date,
            numberOfNextCalenderDays: kNextEightDays,
            onSelected: (selectedValue) {
              widget.bloc.add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.date,
                date: selectedValue,
              ));
            },
          ),
        ),
        if (widget.state.date != null) ...[
          FcTimeComponentWidget(
            selectedDateTime: widget.state.date!,
            selectedTime: widget.state.time,
            onDropDownSelection: (selectedValue) {
              widget.bloc.add(PtpMomFieldChangeEvent(
                selectField: PtpMomFieldSelect.time,
                time: selectedValue,
              ));
            },
          ),
        ],
        GestureDetector(
          onTap: () {
            _showBottomSheetAddress(context, widget.state.addressEntities);
          },
          child: FcTextField(
            disabledBackgroundWhite: true,
            isMandatory: true,
            labelText: kChooseAddress,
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
            // isError: true,
            // helperIconData: FOSIcons.error_icon,
            // helperText: "Choose Address",
          ),
        ),
        GestureDetector(
          onTap: () {
            _showBottomSheetContact(context, widget.state.contactEntities);
          },
          child: FcTextField(
            isMandatory: true,
            labelText: kChooseNumberContacted,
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
            // isError: true,
            // helperIconData: FOSIcons.error_icon,
            // helperText: "Choose Contact",
          ),
        ),
        TextAreaWithCharacterCountWidget(
          textEditingController: addCommentTextController,
          maxLength: 50,
          maxLines: 5, // set more than 1 if textarea is required
          onSelected: (selectedValue) {
            widget.bloc.add(PtpMomFieldChangeEvent(
              selectField: PtpMomFieldSelect.comments,
              comments: selectedValue,
            ));
          },
        )
        Padding(
          padding: const EdgeInsets.all(Constants.kPadding20),
          child: ImageCaptureWidget("Vehicle Image",(){},ImageSource.gallery),
        )
      ],
    );
  }
}
