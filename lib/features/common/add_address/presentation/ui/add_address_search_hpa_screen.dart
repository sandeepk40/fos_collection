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

import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/components/search_widget_component.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../account/domain/entities/allocated_account_request_entity.dart";
import "../../add_address_widget_keys.dart";
import "../bloc/add_address_search_hpa_bloc.dart";
import "add_address_screen.dart";
import "add_address_screen_actions.dart";

class AddAddressSearchHpaScreen extends StatelessWidget {
  AddAddressSearchHpaScreen({Key? key, this.addAddressScreenActions});

  final AddAddressScreenActions? addAddressScreenActions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => AddAddressSearchHpaBloc(),
        child: AddAddressSearchHpaView(
            addAddressScreenActions:
                addAddressScreenActions ?? AddAddressScreenActions()),
      ),
    );
  }
}

class AddAddressSearchHpaView extends StatefulWidget {
  AddAddressSearchHpaView({Key? key, this.addAddressScreenActions});

  final AddAddressScreenActions? addAddressScreenActions;

  @override
  State<AddAddressSearchHpaView> createState() =>
      _AddAddressSearchHpaViewState();
}

class _AddAddressSearchHpaViewState extends State<AddAddressSearchHpaView> {
  @override
  Widget build(BuildContext context) {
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
            semanticLabel: "backButton",
          ),
          onPressed: () {
            widget.addAddressScreenActions?.onBackButtonTap();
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
      body: Column(
        children: [
          SearchWidgetComponent(
            hint: context.dispositionAndDepositionLocalization.selectHPAText,
            label: context.collectionCommonLocalization.hpaText,
            isOutLinedSearchBox: true,
            onClickSearchIcon: (value) {
              context.read<AddAddressSearchHpaBloc>().add(HpaNumberSearchEvent(
                    allocatedAccountsReqEntity:
                        AllocatedAccountsReqEntity(searchText: value),
                  ));
            },
          ),
          BlocConsumer<AddAddressSearchHpaBloc, AddAddressSearchDataState>(
            listener: (context, state) {
              if (state.allocatedAccountEntity != null) {
                collectionGlobalNavigatorKey.currentState
                    ?.push(MaterialPageRoute(builder: (context) {
                  return AddAddressScreen(
                    addressType: CommonUtils.getAddressTypeNotAdded(
                        state.allocatedAccountEntity!.addressEntity ?? []),
                    phoneNumber: CommonUtils.getPrimaryContactNumber(
                        state.allocatedAccountEntity!.contactNumberList ?? []),
                    hpaNumber: state.searchedHpaNumber ?? "",
                  );
                }));
              } else if (state.showMessage != null) {
                CommonUtils.showSnackBar(state.showMessage.toString(), context);
              }
            },
            builder: (context, state) {
              if (state.noRecordFound == true) {
                return Center(
                  key: AddAddressWidgetKeys.noDataFound,
                  child: NoDataFoundWidget(
                    searchText: state.searchedHpaNumber,
                  ),
                );
              } else {
                if (state.hpaSearchStatus == AddAddressSearchStatus.loading) {
                  return Expanded(
                    key: ValueKey("k_CircularLoader"),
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
