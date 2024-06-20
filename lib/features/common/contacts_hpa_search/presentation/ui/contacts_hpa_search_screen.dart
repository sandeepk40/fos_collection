import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/components/search_widget_component.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../account/domain/entities/allocated_account_request_entity.dart";
import "../../contacts_hpa_serach_widgets_keys.dart";
import "../bloc/contacts_hpa_search_bloc.dart";
import "contacts_hpa_serach_screen_actions.dart";

class ContactsHpaSearchScreen extends StatelessWidget {
  ContactsHpaSearchScreen(
      {Key? key,
      this.contactsHpaSearchScreenActions,
      required this.contactsHpaSearchType});

  final ContactsHpaSearchScreenActions? contactsHpaSearchScreenActions;
  final ContactsHpaSearchType contactsHpaSearchType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => ContactsHpaSearchBloc(),
        child: ContactsHpaSearchView(
            contactsHpaSearchType: contactsHpaSearchType,
            contactsHpaSearchScreenActions: contactsHpaSearchScreenActions ??
                ContactsHpaSearchScreenActions()),
      ),
    );
  }
}

class ContactsHpaSearchView extends StatefulWidget {
  ContactsHpaSearchView(
      {Key? key,
      this.contactsHpaSearchScreenActions,
      required this.contactsHpaSearchType});

  final ContactsHpaSearchScreenActions? contactsHpaSearchScreenActions;
  ContactsHpaSearchType contactsHpaSearchType;

  @override
  State<ContactsHpaSearchView> createState() => _AddAddressSearchHpaViewState();
}

class _AddAddressSearchHpaViewState extends State<ContactsHpaSearchView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: ContactsHpaSearchWidgetKeys.scaffold,
      resizeToAvoidBottomInset: true,
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          ContactsHpaSearchType.contactAddress == widget.contactsHpaSearchType
              ? context.dispositionAndDepositionLocalization.addAddress
              : context
                  .dispositionAndDepositionLocalization.addContactNumberText,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
          key: ContactsHpaSearchWidgetKeys.backButton,
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: Colors.black,
            semanticLabel: "backButton",
          ),
          onPressed: () {
            widget.contactsHpaSearchScreenActions?.onBackButtonTap();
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
                          widget.contactsHpaSearchScreenActions
                              ?.openRaiseTicketScreen();
                        }
                        break;
                    }
                  });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SearchWidgetComponent(
            hint: context.dispositionAndDepositionLocalization.selectHPAText,
            label: context.collectionCommonLocalization.hpaText,
            isOutLinedSearchBox: true,
            onClickSearchIcon: (value) {
              context.read<ContactsHpaSearchBloc>().add(HpaNumberSearchEvent(
                    allocatedAccountsReqEntity:
                        AllocatedAccountsReqEntity(searchText: value),
                  ));
            },
          ),
          BlocConsumer<ContactsHpaSearchBloc, AddAddressSearchDataState>(
            listener: (context, state) {
              if (state.allocatedAccountEntity != null) {
                if (widget.contactsHpaSearchType ==
                    ContactsHpaSearchType.contactAddress) {
                  widget.contactsHpaSearchScreenActions?.openAddAddressScreen(
                      state.allocatedAccountEntity!.addressEntity,
                      state.allocatedAccountEntity!.contactNumberList,
                      state.searchedHpaNumber,
                      state.allocatedAccountEntity!.clusterId,
                      state.allocatedAccountEntity!.customerEmail);
                }
                if (widget.contactsHpaSearchType ==
                    ContactsHpaSearchType.contactNumber) {
                  widget.contactsHpaSearchScreenActions?.openAddContactScreen(
                      state.allocatedAccountEntity!.contactNumberList,
                      state.allocatedAccountEntity!.addressEntity,
                      state.searchedHpaNumber);
                }
              } else if (state.showMessage != null) {
                CommonUtils.showSnackBar(state.showMessage.toString(), context);
              }
            },
            builder: (context, state) {
              if (state.noRecordFound == true) {
                return Center(
                  key: ContactsHpaSearchWidgetKeys.noDataFound,
                  child: NoDataFoundWidget(
                    searchText: state.searchedHpaNumber,
                  ),
                );
              } else {
                if (state.hpaSearchStatus == AddAddressSearchStatus.loading) {
                  return Expanded(
                    key: ContactsHpaSearchWidgetKeys.loader,
                    child: Center(
                      child: ImageViewWidget(
                        asset: AppAsset.circular_loader,
                        height: Constants.kSize60,
                        width: Constants.kSize60,
                      ),
                    ),
                  );
                } else {
                  return SizedBox();
                }
              }
            },
          ),
        ],
      ),
    );
  }
}
