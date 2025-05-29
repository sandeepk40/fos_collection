import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_route.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../common/soa/component/bloc/soa_bloc.dart";
import "../../../../../nach/nach_constants.dart";
import "../../../../../nach/nach_widget_keys.dart";
import "../../../../../nach/presentation/ui/components/nach_status_dialog_widget.dart";
import "../../../../../nach/presentation/ui/mandate_rectification_screen.dart";
import "../../../../../nach/presentation/ui/select_bank_account_screen.dart";
import "../../../domain/entities/borrower_details_entity.dart";
import "../../../domain/entities/co_borrower_guarantor_entity.dart";
import "../../../domain/entities/contact_address_entity.dart";
import "../../../domain/entities/payment_history_entity.dart";
import "../view_soa_screen.dart";
import "no_data_found_widget.dart";
import "payment_history_list_widget.dart";
import "table_widget.dart";

class PaymentHistoryWidget extends StatelessWidget {
  PaymentHistoryWidget(
      {super.key,
      required this.paymentHistoryEntity,
      required this.listContactAddresses,
      required this.isOffline,
      required this.printData,
      required this.contractType,
      required this.viewReceiptCallback,
      this.installmentAmount,
      this.borrowerDetailsEntity,
      this.coBorrowerEntity,
      this.listContactNumber,
      this.onPennyDropYesButtonTapped});

  final PaymentHistoryEntity? paymentHistoryEntity;
  final Function(PaymentHistoryItemEntity, PaymentHistoryEntity) printData;
  final bool isOffline;
  final BorrowerDetailsEntity? borrowerDetailsEntity;
  final List<CoBorrowerEntity>? coBorrowerEntity;
  final List<ContactNumberEntity>? listContactNumber;
  final List<ContactAddressEntity>? listContactAddresses;
  final double? installmentAmount;
  final Function? onPennyDropYesButtonTapped;
  final String contractType;
  final Function(PaymentHistoryItemEntity) viewReceiptCallback;

  @override
  Widget build(BuildContext context) {
    return paymentHistoryEntity != null
        ? paymentHistoryEntity?.isLoading ?? false
            ? Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.all(Constants.kPadding10),
                child: paymentHistoryEntity?.status == kFail
                    ? Center(
                        child: Text(
                          context.collectionCommonLocalization.failureText,
                          style: TextStyle(
                              color: context.getColor(
                                AppColor.primary_disabled_grey,
                              ),
                              fontSize: Constants.kSize16),
                        ),
                      )
                    : SingleChildScrollView(
                        child: Column(
                          children: [
                            PaymentHistoryListWidget(
                              paymentHistoryEntity: paymentHistoryEntity,
                              printData: printData,
                              viewReceiptCallback: viewReceiptCallback,
                            ),
                            //SizedBox(height: Constants.kPadding4),
                            TableWidget(
                              keyValueHash: paymentHistoryEntity!
                                  .paymentHistoryDetails()!,
                              callBacksMap: getCallBacksMap(),
                              isOffline: isOffline,
                            )
                          ],
                        ),
                      ),
              )
        : NoDataFoundWidget();
  }

  Map<String, Map<int, void Function(BuildContext)>?>? getCallBacksMap() {
    Map<int, void Function(BuildContext)>? callBackMap =
        <int, void Function(BuildContext)>{};
    Map<int, void Function(BuildContext)>? callBackRegisterNACHMap =
        <int, void Function(BuildContext)>{};
    Map<String, Map<int, void Function(BuildContext)>?>? callBacksMap =
        <String, Map<int, void Function(BuildContext)>?>{};
    callBackMap.putIfAbsent(0, () => onViewTap);
    callBackRegisterNACHMap.putIfAbsent(1, () => onClickRegisterNACH);
    callBacksMap.putIfAbsent(kSOA, () => callBackMap);
    callBacksMap.putIfAbsent(
        kCurrentNACHMandateStatus, () => callBackRegisterNACHMap);
    return callBacksMap;
  }

  void onViewTap(BuildContext context) {
    if (isOffline) {
      return;
    }
    Navigator.push(context, MaterialPageRoute(
      settings: RouteSettings(name: AppRouteNames.viewSOAScreen),
      builder: (context) {
      return BlocProvider<SOABloc>(
        create: (BuildContext context) => SOABloc(),
        child: ViewSOAScreen(
          contractNo: paymentHistoryEntity?.hpaNo,
          empCode: paymentHistoryEntity?.userId,
          contractType: contractType,
        ),
      );
    }));
  }

  void onClickRegisterNACH(BuildContext context) {
    if (isOffline) {
      return;
    }
    int count = 0;
    Map<String, String> borrowerCoBorrowersMap = {};
    bool isIndividual = borrowerDetailsEntity?.isIndividual ?? false;
    if (isIndividual) {
      borrowerCoBorrowersMap.putIfAbsent(
          NACHConstants.kBorrower, () => borrowerDetailsEntity?.name() ?? "");
    } else {
      borrowerCoBorrowersMap.putIfAbsent(NACHConstants.kBorrower,
          () => borrowerDetailsEntity?.entityName ?? "");
    }
    coBorrowerEntity?.forEach((element) {
      count++;
      if (element.name().trim().isNotEmpty) {
        borrowerCoBorrowersMap.putIfAbsent(
            "${NACHConstants.kCoBorrower} $count", () => element.name());
      }
    });

    switch (paymentHistoryEntity?.nachCurrentStatusTypes) {
      case NachCurrentStatusTypes.active:
        break;
      case NachCurrentStatusTypes.inActive:
        break;
      case NachCurrentStatusTypes.pending:
        _showSuccessPopUp(
            buildContext: context,
            borrowerCoBorrowersMap: borrowerCoBorrowersMap,
            isIndividual: isIndividual,
            statusTitle: context.allocatedAccountLocalization.eMandatePending,
            accountName: paymentHistoryEntity?.accountHolderName,
            accountNumber: paymentHistoryEntity?.accountNumber,
            image: AppAsset.document_warning);
        break;
      case NachCurrentStatusTypes.declined:
        _showSuccessPopUp(
            buildContext: context,
            borrowerCoBorrowersMap: borrowerCoBorrowersMap,
            isIndividual: isIndividual,
            statusTitle: context.allocatedAccountLocalization.eMandateDeclined,
            accountName: paymentHistoryEntity?.accountHolderName,
            accountNumber: paymentHistoryEntity?.accountNumber,
            image: AppAsset.document_failed);
        break;
      case NachCurrentStatusTypes.rejected:
        collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(
              settings: RouteSettings(name: AppRouteNames.mandateRectificationScreen),
              builder: (context) {
          return MandateRectificationScreen(
            listContactAddresses: listContactAddresses ?? [],
            installmentAmount: installmentAmount ?? 0.0,
            listContactNumber: listContactNumber ?? [],
            hpaNumber: paymentHistoryEntity?.hpaNo ?? "",
            borrowerCoBorrowersMap: borrowerCoBorrowersMap,
            isIndividual: isIndividual,
          );
        }));
        break;
      default:
        _navigateSelectBankAccountScreen(
            borrowerCoBorrowersMap: borrowerCoBorrowersMap,
            isIndividual: isIndividual);
        break;
    }
  }

  void _navigateSelectBankAccountScreen(
      {required Map<String, String> borrowerCoBorrowersMap,
      required bool isIndividual}) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.selectBankAccountScreen),
          builder: (context) {
      return SelectBankAccountScreen(
        installmentAmount: installmentAmount ?? 0.0,
        listContactNumber: listContactNumber ?? [],
        listContactAddresses: listContactAddresses ?? [],
        hpaNumber: paymentHistoryEntity?.hpaNo ?? "",
        borrowerCoBorrowersMap: borrowerCoBorrowersMap,
        isIndividual: isIndividual,
      );
    }));
  }

  void _showSuccessPopUp(
      {required BuildContext buildContext,
      required Map<String, String> borrowerCoBorrowersMap,
      required bool isIndividual,
      String? statusTitle,
      String? accountNumber,
      String? accountName,
      AppAsset? image}) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return NACHStatusDialogWidget(
          key: NachWidgetKeys.pennyDropDialogKey,
          image: image,
          title: statusTitle ?? "",
          beneficiaryName: accountName,
          accountNumber: accountNumber,
          isInfoIconVisible: true,
          additionalText:
              context.allocatedAccountLocalization.mandateSetUpOnTheSameAccount,
          secondaryButtonTitle: context.allocatedAccountLocalization.yesText,
          onSecondaryButtonClick: () {
            Navigator.of(context).pop();
            onPennyDropYesButtonTapped?.call();
          },
          primaryButtonTitle: context.allocatedAccountLocalization.noText,
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            _navigateSelectBankAccountScreen(
                borrowerCoBorrowersMap: borrowerCoBorrowersMap,
                isIndividual: isIndividual);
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
}
