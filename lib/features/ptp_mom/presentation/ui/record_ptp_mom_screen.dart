import "package:dls/assets/json_key.dart";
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
import "package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/ptp_mom/presentation/bloc/record_ptp_mom_bloc.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_contact_address_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_contact_mobile_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/mode_of_contact_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/record_ptp_date_component_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/record_ptp_time_component_widget.dart";

import "../../record_ptp_mom_constants.dart";
import "components/fc_card.dart";

class RecordPtpMomScreen extends StatefulWidget {
  final AccountDetailsEntity? accountDetailsEntity;
  final bool isFromLandingPage;

  RecordPtpMomScreen(
      {super.key, this.accountDetailsEntity, this.isFromLandingPage = true});

  @override
  State<RecordPtpMomScreen> createState() => _RecordPtpMomScreenState();
}

class _RecordPtpMomScreenState extends State<RecordPtpMomScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          RecordPtpMomConstants.kRecordPTPMOM,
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
                  child: Wrap(
                    // to apply margin in the cross axis of the wrap
                    children: [
                      HpaNumberWidget(
                          isFromLandingPage: widget.isFromLandingPage),
                      widget.isFromLandingPage
                          ? BlocBuilder<RecordPtpMomBloc, RecordPtpMomState>(
                              builder: (context, state) {
                                if (state
                                    is RecordPtpAccountDetailsCompletedState) {
                                  return RecordPtpMomFields(
                                      accountDetailsEntity:
                                          state.accountDetailsEntity);
                                } else {
                                  return Expanded(
                                    child: SizedBox(),
                                  );
                                }
                              },
                            )
                          : RecordPtpMomFields(
                              accountDetailsEntity:
                                  widget.accountDetailsEntity),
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
              child: FilledButtonWidget(
                onButtonPress: null,
                title: RecordPtpMomConstants.kSubmit,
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

  HpaNumberWidget({required this.isFromLandingPage});

  @override
  State<HpaNumberWidget> createState() => _HpaNumberWidgetState();
}

class _HpaNumberWidgetState extends State<HpaNumberWidget> {
  final TextEditingController searchHpaNumberController =
      TextEditingController();
  bool isHpaNumberCleared = true;

  @override
  Widget build(BuildContext context) {
    if (!widget.isFromLandingPage) searchHpaNumberController.text = "364674848";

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
  final AccountDetailsEntity? accountDetailsEntity;

  RecordPtpMomFields({required this.accountDetailsEntity});

  @override
  State<RecordPtpMomFields> createState() => _RecordPtpMomFieldsState();
}

class _RecordPtpMomFieldsState extends State<RecordPtpMomFields> {
  List<AddressEntity> listRecordPtpAdressEntity = [];
  List<ContactEntity> listContacts = [];
  List<String> modeOfContact = [kCall, kVisit];

  final TextEditingController chooseAddressTextController =
      TextEditingController();
  final TextEditingController chooseContactTextController =
      TextEditingController();
  final TextEditingController addCommentTextController =
      TextEditingController();

  List<ContactEntity> getContactsList() {
    if (listContacts.isEmpty) {
      ContactEntity contactEntity;
      contactEntity = ContactEntity();
      contactEntity.type = "Mobile number";
      contactEntity.phoneNumber = "9769576841";
      contactEntity.isSelected = false;
      contactEntity.isNumberValid = true;
      listContacts.add(contactEntity);

      contactEntity = ContactEntity();
      contactEntity.type = "Alternate mobile no.";
      contactEntity.phoneNumber = "9769576841";
      contactEntity.isSelected = false;
      contactEntity.isNumberValid = true;
      listContacts.add(contactEntity);

      contactEntity = ContactEntity();
      contactEntity.type = "Office landline";
      contactEntity.phoneNumber = "9769576841";
      contactEntity.isSelected = false;
      contactEntity.isNumberValid = false;
      listContacts.add(contactEntity);
    }
    return listContacts;
  }

  List<AddressEntity> getAddressList() {
    if (listRecordPtpAdressEntity.isEmpty) {
      AddressEntity recordPtpMomAddressEntity;
      recordPtpMomAddressEntity = AddressEntity();
      recordPtpMomAddressEntity.type = "Permanent address";
      recordPtpMomAddressEntity.addressLine1 = "345-B, 2/7, Shanti Mahal Bldg.";
      recordPtpMomAddressEntity.addressLine2 =
          "S.K Marg,Palghar, Maharashtra 401404";
      recordPtpMomAddressEntity.isSelected = true;
      recordPtpMomAddressEntity.isAddressValid = true;
      listRecordPtpAdressEntity.add(recordPtpMomAddressEntity);

      recordPtpMomAddressEntity = AddressEntity();
      recordPtpMomAddressEntity.type = "Current address";
      recordPtpMomAddressEntity.addressLine1 = "345-B, 2/7, Shanti Mahal Bldg.";
      recordPtpMomAddressEntity.addressLine2 =
          "S.K Marg,Palghar, Maharashtra 401404";
      recordPtpMomAddressEntity.isSelected = false;
      recordPtpMomAddressEntity.isAddressValid = true;
      listRecordPtpAdressEntity.add(recordPtpMomAddressEntity);

      recordPtpMomAddressEntity = AddressEntity();
      recordPtpMomAddressEntity.type = "Office address";
      recordPtpMomAddressEntity.addressLine1 = "345-B, 2/7, Shanti Mahal Bldg.";
      recordPtpMomAddressEntity.addressLine2 =
          "S.K Marg,Palghar, Maharashtra 401404";
      recordPtpMomAddressEntity.isSelected = false;
      recordPtpMomAddressEntity.isAddressValid = false;
      recordPtpMomAddressEntity.showOptionMenu = true;
      listRecordPtpAdressEntity.add(recordPtpMomAddressEntity);

      recordPtpMomAddressEntity = AddressEntity();
      recordPtpMomAddressEntity.type = "Permanent address";
      recordPtpMomAddressEntity.addressLine1 = "345-B, 2/7, Shanti Mahal Bldg.";
      recordPtpMomAddressEntity.addressLine2 =
          "S.K Marg,Palghar, Maharashtra 401404";
      recordPtpMomAddressEntity.isSelected = false;
      recordPtpMomAddressEntity.isAddressValid = true;
      listRecordPtpAdressEntity.add(recordPtpMomAddressEntity);
    }
    return listRecordPtpAdressEntity;
  }

  Future? _showBottomSheetAddress(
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
            listAdressEntity[index].isSelected = selectedAddress.isSelected;
            setState(() {
              chooseAddressTextController.text =
                  listAdressEntity[index].type.toString();
            });
          },
        );
      },
    );
  }

  Future? _showBottomSheetContact(
      BuildContext context, List<ContactEntity> listContactsEntity) {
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
            listContactsEntity[index].isSelected = selectedAddress.isSelected;
            setState(() {
              chooseContactTextController.text =
                  listContactsEntity[index].type.toString();
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: Constants.kPadding8,
      children: [
        ModeOfContactWidget(
          title: "Mode Of Contact",
          isMandatory: true,
          onSelected: (value){

          },
          radioOptions: modeOfContact,
        ),
        DropDownSummaryWidget(
          dropdownItems: [
            "Customer",
            "Customer Relative/ Friend/ Other",
            "Office staff",
            "Neighbour",
            "Co-borrower"
          ],
          selectedOption: "",
          title: "Person contacted",
          jsonKey: "",
          isEditable: true,
          onDropDownSelection: (String? selection) {},
          onEditableChange: (bool editable) {},
          isMandatory: true,
        ),
        DropDownSummaryWidget(
          dropdownItems: [
            "Promise to pay",
            "Promise to pay - Walk-in to branch",
            "Follow up"
          ],
          selectedOption: "",
          title: "Disposition",
          jsonKey: "",
          isEditable: true,
          onDropDownSelection: (String? selection) {},
          onEditableChange: (bool editable) {},
          isMandatory: true,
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
          jsonKey: JsonKey.requestedLoanAmount.name,
          labelText: "Currency",
          isError: true,
          helperText: "Please enter amount",
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: Constants.kPadding20),
          child: RecordPtpDateComponentWidget(
            numberOfNextCalenderDays: kNextEightDays,
          ),
        ),
        RecordPtpTimeComponentWidget(),
        // RecordPtpDateComponentWidget(
        //   numberOfNextCalenderDays: 30,
        // ),
        GestureDetector(
          onTap: () {
            _showBottomSheetAddress(context, getAddressList());
          },
          child: OutlinedTextFieldWidget(
            isMandatory: true,
            labelText: chooseAddressTextController.text.isNotEmpty
                ? chooseAddressTextController.text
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
        ),
        GestureDetector(
          onTap: () {
            _showBottomSheetContact(context, getContactsList());
          },
          child: OutlinedTextFieldWidget(
            isMandatory: true,
            labelText: chooseContactTextController.text.isNotEmpty
                ? chooseContactTextController.text
                : kChooseNumberContacted,
            hintText: "",
            readOnly: true,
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
        ),
        OutlinedTextFieldWidget(
          isMandatory: false,
          maxLines: 5,
          maxChars: 500,
          labelText: "Add Comments",
          hintText: "",
          editEnabled: true,
          textEditingController: addCommentTextController,
        ),
      ],
    );
  }
}
