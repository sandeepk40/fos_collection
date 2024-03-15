import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/nach/presentation/ui/scan_nach_screen.dart";

import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../common/components/contact_numbers_widget.dart";
import "../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../bloc/ach_mandate_bloc.dart";
import "../bloc/ach_mandate_event.dart";
import "../bloc/ach_mandate_state.dart";
import "components/ach_mandate_widget.dart";

class ACHMandateScreen extends StatelessWidget {
  final List<ContactNumberEntity>? listContactNumber;

  ACHMandateScreen({super.key, this.listContactNumber});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ACHMandateBloc()
        ..add(ACHMandateInitialEvent(listContactNumber: listContactNumber)),
      child: ACHMandateView(
        listContactNumber: listContactNumber ?? [],
      ),
    );
  }
}

class ACHMandateView extends StatelessWidget {
  final List<ContactNumberEntity>? listContactNumber;

  const ACHMandateView({super.key, this.listContactNumber});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ACHMandateBloc, ACHMandateState>(
        listener: (context, state) {
      switch (state.status) {
        case ACHMandateStatus.failure:
          CommonUtils.showSnackBar(state.errorMessage, context);
          break;
        default:
          break;
      }
    }, builder: (context, state) {
      return Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: context.getColor(AppColor.primary_background_white),
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            context.allocatedAccountLocalization.achMandate,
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
                            ?.push(MaterialPageRoute(builder: (context) {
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
        body: state.status == ACHMandateStatus.loading
            ? Center(child: CustomLoadingIndicator())
            : state.status == ACHMandateStatus.failure
                ? IgnorePointer()
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(Constants.kPadding16),
                        child: Text(
                          context.allocatedAccountLocalization.selectAchMandate,
                          style: TextStyle(
                              fontSize: Constants.kSize14,
                              fontWeight: FontWeight.w600,
                              color: context.getColor(AppColor.primary_black)),
                        ),
                      ),
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: Constants.kPadding8,
                                left: Constants.kPadding14,
                                right: Constants.kPadding14),
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: state.achMandateList.length,
                              itemBuilder: (context, index) {
                                return ACHMandateWidget(
                                  selectedAchValue: state.selectedAchValue,
                                  achName: state.achMandateList[index],
                                  selectACHValue: (selectedValue) {
                                    context.read<ACHMandateBloc>().add(
                                        SelectACHValueEvent(
                                            selectedAchValue: selectedValue));
                                  },
                                );
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: Constants.kPadding8,
                                left: Constants.kPadding14,
                                right: Constants.kPadding14),
                            child: Text(
                              context.allocatedAccountLocalization.mobileNumber,
                              style: TextStyle(
                                  fontSize: Constants.kSize14,
                                  fontWeight: FontWeight.w600,
                                  color:
                                      context.getColor(AppColor.primary_black)),
                            ),
                          ),
                          ContactNumbersWidget(
                            hintText: context.collectionCommonLocalization
                                .selectAContactText,
                            contactNumberList: listContactNumber ?? [],
                            contactNumberText: state.selectedContactNumber,
                            onSelectedContactNumber: (selectedIndex) {
                              context.read<ACHMandateBloc>().add(
                                  SelectACHContactEvent(
                                      selectContactIndex: selectedIndex));
                            },
                          )
                        ],
                      )),
                      Container(
                        padding: EdgeInsets.all(Constants.kPadding16),
                        decoration: BoxDecoration(
                          color: context.getColor(AppColor.primary_white),
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(Constants.kPadding24),
                              topRight: Radius.circular(Constants.kPadding24)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.13),
                              spreadRadius: 2,
                              blurRadius: 5,
                              offset: Offset(0, 0),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            top: Constants.kPadding12,
                            right: Constants.kPadding16,
                            left: Constants.kPadding16,
                          ),
                          child: FilledButtonWidget(
                              title:
                                  context.allocatedAccountLocalization.proceed,
                              width: Constants.kSize128,
                              onButtonPress:
                                  state.selectedContactNumber.isNotEmpty
                                      ? () {
                                          if ((state.selectedAchValue.toUpperCase())==(context.allocatedAccountLocalization.scanNach.toUpperCase())) {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      const ScanNatchScreen()),
                                            );
                                          }
                                        }
                                      : null),
                        ),
                      ),
                    ],
                  ),
      );
    });
  }
}
