import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/constants/app_route.dart";
import "../../../accounts/account_details/domain/entities/contact_address_entity.dart";
import "../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "select_bank_account_screen.dart";
import "../../../../core/components/no_data_found_widget.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../domain/entities/select_bank_account_entity.dart";
import "../bloc/mandate_rectification_bloc.dart";
import "components/bank_account_widget.dart";

class MandateRectificationScreen extends StatelessWidget {
  const MandateRectificationScreen({
    super.key,
    required this.borrowerCoBorrowersMap,
    required this.listContactNumber,
    required this.listContactAddresses,
    required this.hpaNumber,
    required this.isIndividual,
    required this.installmentAmount,
  });

  final Map<String, String> borrowerCoBorrowersMap;
  final List<ContactNumberEntity> listContactNumber;
  final List<ContactAddressEntity> listContactAddresses;
  final String hpaNumber;
  final bool isIndividual;
  final double installmentAmount;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          MandateRectificationBloc()..add(MandateRectificationInitialEvent()),
      child: MandateRectificationView(
        listContactAddresses: listContactAddresses,
        borrowerCoBorrowersMap: borrowerCoBorrowersMap,
        listContactNumber: listContactNumber,
        hpaNumber: hpaNumber,
        isIndividual: isIndividual,
        installmentAmount: installmentAmount,
      ),
    );
  }
}

class MandateRectificationView extends StatelessWidget {
  const MandateRectificationView({
    super.key,
    required this.borrowerCoBorrowersMap,
    required this.listContactNumber,
    required this.listContactAddresses,
    required this.hpaNumber,
    required this.isIndividual,
    required this.installmentAmount,
  });

  final Map<String, String> borrowerCoBorrowersMap;
  final List<ContactNumberEntity> listContactNumber;
  final List<ContactAddressEntity>? listContactAddresses;
  final String hpaNumber;
  final bool isIndividual;
  final double installmentAmount;

  bool isBankAccountListNotEmpty(List<SelectBankAccountEntity>? list) {
    return list?.isNotEmpty ?? false ? true : false;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MandateRectificationBloc, MandateRectificationState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          backgroundColor: context.getColor(AppColor.primary_background_white),
          appBar: AppBarFullScreenWidget(
            titleWidget: Text(
              context.allocatedAccountLocalization.mandateRectification,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            centerTitle: false,
            automaticallyImplyLeading: false,
            trailingIcons: <Widget>[
              kebabMenuButton(
                  key: GlobalKey(),
                  popList: [
                    context.collectionCommonLocalization.helpdeskText,
                  ],
                  onItemSelected: (onItemSelected) {
                    switch (onItemSelected) {
                      case 0:
                        {
                          collectionGlobalNavigatorKey.currentState
                              ?.push(MaterialPageRoute(
                                settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
                                builder: (context) {
                            return RaiseATicketScreen();
                          }));
                        }
                    }
                  }),
            ],
            leadingIcon: IconButton(
              icon: Icon(
                FOSIcons.back_icon,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_grey),
                semanticLabel:
                    context.collectionCommonLocalization.backButtonLabelText,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          body: Column(
            children: [
              isBankAccountListNotEmpty(
                      state.bankAccountListEntity?.accountList)
                  ? Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                top: Constants.kPadding20,
                                left: Constants.kPadding16,
                                right: Constants.kPadding16),
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                SelectBankAccountEntity? entity = state
                                    .bankAccountListEntity?.accountList[index];
                                return BankAccountWidget(
                                  hideCheckBoxSelection: true,
                                  selectBankAccountEntity: entity,
                                );
                              },
                              itemCount: state
                                  .bankAccountListEntity?.accountList.length,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.only(
                                left: Constants.kPadding20,
                                right: Constants.kPadding20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  context.allocatedAccountLocalization.reason,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium
                                      ?.copyWith(
                                          color: context.getColor(
                                              AppColor.primary_black)),
                                ),
                                SizedBox(height: Constants.kSize4),
                                Text(
                                  context.allocatedAccountLocalization
                                      .signatureMismatched,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                          color: context.getColor(
                                              AppColor.primary_dark_grey)),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    )
                  : Expanded(
                      child: NoDataFoundWidget(),
                    ),
              Container(
                padding: EdgeInsets.all(Constants.kPadding16),
                decoration: BoxDecoration(
                  color: context.getColor(AppColor.primary_white),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(Constants.kPadding10),
                      topRight: Radius.circular(Constants.kPadding10)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.13),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 0),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                            top: Constants.kPadding20,
                            left: Constants.kPadding12,
                            bottom: Constants.kPadding12),
                        child: OutlinedButtonWidget(
                          title: context.allocatedAccountLocalization.register,
                          height: Constants.kSize40,
                          width: Constants.kSize128,
                          onButtonPress: () {
                            collectionGlobalNavigatorKey.currentState
                                ?.push(MaterialPageRoute(
                                  settings: RouteSettings(name: AppRouteNames.selectBankAccountScreen),
                                  builder: (context) {
                              return SelectBankAccountScreen(
                                listContactAddresses: listContactAddresses,
                                installmentAmount: installmentAmount,
                                listContactNumber: listContactNumber,
                                hpaNumber: hpaNumber,
                                borrowerCoBorrowersMap: borrowerCoBorrowersMap,
                                isIndividual: isIndividual,
                              );
                            }));
                            // _showBottomSheet(context);
                            // showAddBankAccountBottomSheet(context);
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      width: Constants.kSize20,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                            top: Constants.kPadding20,
                            right: Constants.kPadding12,
                            bottom: Constants.kPadding12),
                        child: FilledButtonWidget(
                          title: context.allocatedAccountLocalization.rectify,
                          width: Constants.kSize128,
                          onButtonPress: state.isRectifyEnable ? () {} : null,
                          // onButtonPress: getBankAccountList(state
                          //     .selectBankAccountListEntity
                          //     ?.accountList) &&
                          //     state.selectedAccount.isNotEmpty
                          //     ? () {
                          //   if (state.selectAccountIndex !=
                          //       -1 &&
                          //       state.selectBankAccountListEntity !=
                          //           null &&
                          //       (state
                          //           .selectBankAccountListEntity
                          //           ?.accountList
                          //           .isNotEmpty ??
                          //           false)) {
                          //     _showPleaseWaitDialog(
                          //         message: NACHConstants
                          //             .kPleaseWait,
                          //         buildContext: context);
                          //     context
                          //         .read<
                          //         SelectBankAccountBloc>()
                          //         .add(ProceedButtonEvent(
                          //         selectBankAccountEntity: state
                          //             .selectBankAccountListEntity!
                          //             .accountList[
                          //         state
                          //             .selectAccountIndex]));
                          //   }
                          // }
                          //     : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

// void _showBottomSheet(BuildContext buildContext) {
//   showModalBottomSheet(
//     isScrollControlled: true,
//     shape: const RoundedRectangleBorder(
//       borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(Constants.kPadding16),
//           topRight: Radius.circular(Constants.kPadding16)),
//     ),
//     context: buildContext,
//     builder: (context) {
//       return FractionallySizedBox(
//         heightFactor: 0.8,
//         child: UploadNachBottomSheet(),
//       );
//     },
//   );
// }
}
