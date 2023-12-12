import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_currency_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import 'package:flutter/material.dart';
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../core/components/search_widget_component.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../domain/entities/collect_payment_enum.dart";
import "../../domain/entities/denomination_entity.dart";
import "../../domain/entities/transaction_type_entity.dart";
import "../bloc/collect_payment_bloc.dart";
import "components/denomination_widget.dart";
import "components/transaction_widget.dart";

class CollectPaymentScreen extends StatefulWidget {
  const CollectPaymentScreen({
    super.key,
  });

  @override
  State<CollectPaymentScreen> createState() => _CollectPaymentScreenState();
}

class _CollectPaymentScreenState extends State<CollectPaymentScreen> {
  TextEditingController overdueAmountController = TextEditingController();
  TextEditingController notesAndCoinsCollectController =
      TextEditingController();
  TextEditingController receivedAmountController = TextEditingController();
  TextEditingController transactAmountController = TextEditingController();
  TextEditingController amountToBeReturnedController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<CollectPaymentBloc>().add(initialCollectPaymentEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: const ValueKey("k_record_ptp_mom_scaffold"),
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            kCollectPayment,
            style: AppFonts.georamaMedium16,
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          leadingIcon: IconButton(
            key: ValueKey("k_back_button"),
            icon: Icon(
              FOSIcons.back_icon,
              size: Constants.kSize16,
              color: Colors.black,
              semanticLabel: "backButton",
            ),
            onPressed: () {
              // var state = context.read<RecordPtpBloc>().state;
              // if (state.selectModeOfContact?.isNotEmpty ?? false) {
              // _onBackButtonPopup();
              // } else {
              Navigator.of(context).pop();
              // }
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
        body: BlocConsumer<CollectPaymentBloc, CollectPaymentDataState>(
          listener: (context, state) {},
          builder: (context, state) {
            overdueAmountController.text =
                state.paymentEntity?.totalOverdueAmount ?? "0";
            notesAndCoinsCollectController.text =
                "${state.paymentEntity?.totalNoteAndCoins ?? 0}";
            receivedAmountController.text =
                "${state.paymentEntity?.totalReceivedAmount ?? 0}";
            transactAmountController.text =
                "${state.paymentEntity?.totalTransactionAmount ?? 0}";
            amountToBeReturnedController.text =
                "${state.paymentEntity?.amountToBeRefunded ?? 0}";
            return Container(
              color: AppColors.primaryBackgroundWhite,
              child: Column(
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
                            vertical: Constants.kPadding12),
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
                        child: Wrap(
                          children: [
                            SearchWidgetComponent(
                              key: ValueKey(kpaymentHpa),
                              hpaNumber: "123456",
                              isDisbaleSearch: true,
                              label: kHpa,
                              isOutLinedSearchBox: true,
                            ),
                            OutlinedTextFieldWidgetV2(
                              labelText: kTotalOverdueAmount,
                              isMandatory: false,
                              hintText: "",
                              textEditingController: overdueAmountController,
                              inputText: "12123123",
                              readOnly: true,
                              editEnabled: false,
                              trailingIcon: Icon(
                                FOSIcons.info_blue,
                                color: AppColors.secondaryBlue,
                              ),
                            ),
                            DropdownWidget(
                              dropdownItems: [
                                state.paymentEntity?.recordPtpEntity
                                        ?.selectSubDispositionEntity?.name ??
                                    ""
                              ],
                              selectedItem: state.paymentEntity?.recordPtpEntity
                                      ?.selectSubDispositionEntity?.name ??
                                  "",
                              labelText: kPaymentMode,
                              jsonKey: "FC_PaymentMode",
                              isEditable: false,
                              isMandatory: true,
                              onDropDownSelection: (p0) {},
                            ),
                            DropdownWidget(
                              dropdownItems: ["9890473764"],
                              selectedItem: "9890473764",
                              labelText: kMobileNo,
                              jsonKey: "FC_MobileNo",
                              isEditable: false,
                              isMandatory: true,
                              onDropDownSelection: (p0) {},
                            ),
                            Padding(
                                padding: EdgeInsets.all(Constants.kPadding10)),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Constants.kPadding16),
                              child: Divider(
                                thickness: kValueOne,
                                color: context
                                    .getColor(AppColor.primary_light_grey1),
                              ),
                            ),
                            TransactionWidget(
                              transactionList:
                                  state.paymentEntity?.transactionList ?? [],
                              onValueChanged: (index, entity) {
                                state.paymentEntity?.transactionList?[index] =
                                    entity;
                                context
                                    .read<CollectPaymentBloc>()
                                    .add(CollectPaymentFieldChangeEvent(
                                      selectField:
                                          CollectPaymentEnum.transactionList,
                                      transactionList:
                                          state.paymentEntity?.transactionList,
                                    ));
                              },
                              onDeletePressed: (value) {
                                state.paymentEntity?.transactionList
                                    ?.removeWhere((item) => item.name == value);
                                context
                                    .read<CollectPaymentBloc>()
                                    .add(CollectPaymentFieldChangeEvent(
                                      selectField:
                                          CollectPaymentEnum.transactionList,
                                      transactionList:
                                          state.paymentEntity?.transactionList,
                                    ));
                              },
                              onAddPressed: (value) {
                                state.paymentEntity?.transactionList
                                    ?.add(TransactionType("", 0, ""));
                                context
                                    .read<CollectPaymentBloc>()
                                    .add(CollectPaymentFieldChangeEvent(
                                      selectField:
                                          CollectPaymentEnum.denominationList,
                                      transactionList:
                                          state.paymentEntity?.transactionList,
                                    ));
                              },
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Constants.kPadding16),
                              child: Divider(
                                thickness: kValueOne,
                                color: context
                                    .getColor(AppColor.primary_light_grey1),
                              ),
                            ),
                            if (state.paymentEntity?.recordPtpEntity
                                    ?.selectSubDispositionEntity?.name
                                    .contains("Cash") ==
                                true) ...{
                              PaymentCashWidgets(
                                  denominationList:
                                      state.paymentEntity?.denominationList,
                                  overdueAmountController:
                                      overdueAmountController,
                                  notesAndCoinsCollectController:
                                      notesAndCoinsCollectController,
                                  receivedAmountController:
                                      receivedAmountController,
                                  transactAmountController:
                                      transactAmountController),
                            } else if (state.paymentEntity?.recordPtpEntity
                                    ?.selectSubDispositionEntity?.name
                                    .contains(kCheque) ==
                                true) ...{
                              ChequeInstrumentDetailsWidgets(
                                denominationList:
                                    state.paymentEntity?.denominationList,
                                overdueAmountController:
                                    overdueAmountController,
                                notesAndCoinsCollectController:
                                    notesAndCoinsCollectController,
                                receivedAmountController:
                                    receivedAmountController,
                                transactAmountController:
                                    transactAmountController,
                                amountToBeReturnedController:
                                    amountToBeReturnedController,
                              ),
                            }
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
                    child: BlocBuilder<CollectPaymentBloc,
                        CollectPaymentDataState>(
                      builder: (context, state) {
                        bool? isShowSubmit = state.isSubmitEnable;

                        return FilledButtonWidget(
                          onButtonPress: isShowSubmit == true
                              ? () {
                                  context
                                      .read<RecordPtpBloc>()
                                      .add(RecordPtpFieldSubmitEvent());
                                }
                              : null,
                          title: kSubmit,
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ));
  }
}

class PaymentCashWidgets extends StatelessWidget {
  List<DenominationEntity>? denominationList = [];
  TextEditingController overdueAmountController;
  TextEditingController notesAndCoinsCollectController;
  TextEditingController receivedAmountController;
  TextEditingController transactAmountController;
  PaymentCashWidgets({
    super.key,
    required this.denominationList,
    required this.overdueAmountController,
    required this.notesAndCoinsCollectController,
    required this.receivedAmountController,
    required this.transactAmountController,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        DenominationWidget(
          denominationList: denominationList ?? [],
          onValueChanged: (index, entity) {
            denominationList?[index] = entity;
            context
                .read<CollectPaymentBloc>()
                .add(CollectPaymentFieldChangeEvent(
                  selectField: CollectPaymentEnum.denominationList,
                  denominationList: denominationList,
                ));
          },
          onDeletePressed: (value) {
            denominationList?.removeWhere((item) => item.value == value);

            context
                .read<CollectPaymentBloc>()
                .add(CollectPaymentFieldChangeEvent(
                  selectField: CollectPaymentEnum.denominationList,
                  denominationList: denominationList,
                ));
          },
          onAddPressed: (value) {
            denominationList?.add(DenominationEntity(value, 0, 0));
            context
                .read<CollectPaymentBloc>()
                .add(CollectPaymentFieldChangeEvent(
                  selectField: CollectPaymentEnum.denominationList,
                  denominationList: denominationList,
                ));
          },
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding16),
          child: Divider(
            thickness: kValueOne,
            color: context.getColor(AppColor.primary_light_grey1),
          ),
        ),
        OutlinedTextFieldWidgetV2(
          labelText: kTotalNotesCoins,
          isMandatory: false,
          hintText: "",
          textEditingController: notesAndCoinsCollectController,
          readOnly: true,
          editEnabled: false,
        ),
        OutlinedTextFieldWidgetV2(
          labelText: kTotalReceivedAmount,
          isMandatory: false,
          hintText: "",
          textEditingController: receivedAmountController,
          readOnly: true,
          editEnabled: false,
        ),
        OutlinedTextFieldWidgetV2(
          labelText: kTotalTransactionAmount,
          isMandatory: false,
          hintText: "",
          textEditingController: transactAmountController,
          readOnly: true,
          editEnabled: false,
        ),
        OutlinedTextFieldWidgetV2(
          labelText: kAmountToBeReturned,
          isMandatory: false,
          hintText: "",
          textEditingController: transactAmountController,
          readOnly: true,
          editEnabled: false,
        ),
        Padding(padding: EdgeInsets.all(Constants.kPadding5)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding16),
          child: Divider(
            thickness: kValueOne,
            color: context.getColor(AppColor.primary_light_grey1),
          ),
        ),
        Padding(padding: EdgeInsets.all(Constants.kPadding15)),
      ],
    );
  }
}

class ChequeInstrumentDetailsWidgets extends StatelessWidget {
  final List<DenominationEntity>? denominationList;
  TextEditingController overdueAmountController;
  TextEditingController notesAndCoinsCollectController;
  TextEditingController receivedAmountController;
  TextEditingController transactAmountController;
  TextEditingController amountToBeReturnedController;
  ChequeInstrumentDetailsWidgets({
    super.key,
    required this.denominationList,
    required this.overdueAmountController,
    required this.notesAndCoinsCollectController,
    required this.receivedAmountController,
    required this.transactAmountController,
    required this.amountToBeReturnedController,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        OutlinedTextFieldWidgetV2(
          labelText: kAccountHolderName,
          isMandatory: false,
          hintText: "",
          textEditingController: notesAndCoinsCollectController,
        ),
        OutlinedTextFieldWidgetV2(
          labelText: kAccountNumber,
          isMandatory: false,
          hintText: "",
          textEditingController: receivedAmountController,
        ),
        OutlinedTextFieldWidgetV2(
          labelText: kConfirmAccountNumber,
          isMandatory: false,
          hintText: "",
          textEditingController: transactAmountController,
        ),
        OutlinedTextFieldWidgetV2(
          labelText: kChequeNumber,
          isMandatory: false,
          hintText: "",
          textEditingController: transactAmountController,
        ),
        OutlinedTextFieldWidgetV2(
          labelText: kChequeDate,
          isMandatory: false,
          hintText: "",
          textEditingController: transactAmountController,
        ),
        OutlinedTextFieldWidgetV2(
          labelText: kIFSCCode,
          isMandatory: false,
          hintText: "",
          textEditingController: transactAmountController,
        ),
        Padding(padding: EdgeInsets.all(Constants.kPadding10)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding16),
          child: Divider(
            thickness: kValueOne,
            color: context.getColor(AppColor.primary_light_grey1),
          ),
        ),
        Padding(padding: EdgeInsets.all(Constants.kPadding10)),
      ],
    );
  }
}
