import "dart:collection";

import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/no_data_found_widget.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/table_widget.dart" as table;

import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/legal_history_entity.dart";
import "../../bloc/account_details_bloc.dart";

class LegalHistoryWidget extends StatelessWidget {
  const LegalHistoryWidget({super.key, this.legalHistoryEntity});
  final LegalHistoryEntity? legalHistoryEntity;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kSize24),
      child: legalHistoryEntity != null
          ? SingleChildScrollView(
              child: Column(
                children: [
                  table.TableWidget(
                    keyValueHash: legalHistoryDetails(context),
                    callBacksMap: getCallBacksMap(context),
                  ),
                ],
              ),
            )
          : NoDataFoundWidget(),
    );
  }

  LinkedHashMap<String, List<table.TableCell>> legalHistoryDetails(
      BuildContext context) {
    LinkedHashMap<String, List<table.TableCell>> data = LinkedHashMap();
    data[context.allocatedAccountLocalization.loanRecallNoticeText] = [
      table.TableCell(
          cellText: (legalHistoryEntity?.legalInitiated ?? false)
              ? context.allocatedAccountLocalization.viewText
              : context.allocatedAccountLocalization.noText,
          isHyperLink: (legalHistoryEntity?.legalInitiated ?? false))
    ];
    data[context.allocatedAccountLocalization.demandNoticeText] = [
      table.TableCell(
          cellText: (legalHistoryEntity?.legalInitiated ?? false)
              ? context.allocatedAccountLocalization.viewText
              : context.allocatedAccountLocalization.noText,
          isHyperLink: (legalHistoryEntity?.legalInitiated ?? false))
    ];
    data[context.allocatedAccountLocalization.arbitrationNoticeText] = [
      table.TableCell(
          cellText: (legalHistoryEntity?.legalInitiated ?? false)
              ? context.allocatedAccountLocalization.viewText
              : context.allocatedAccountLocalization.noText,
          isHyperLink: (legalHistoryEntity?.legalInitiated ?? false))
    ];
    return data;
  }

  Map<String, Map<int, void Function(BuildContext)>?>? getCallBacksMap(
      BuildContext context) {
    Map<String, Map<int, void Function(BuildContext)>?>? callBacksMap =
        <String, Map<int, void Function(BuildContext)>?>{};

    Map<int, void Function(BuildContext)>? loanRecallNoticeCallBackMap =
        <int, void Function(BuildContext)>{};

    Map<int, void Function(BuildContext)>? demandNoticeCallBackMap =
        <int, void Function(BuildContext)>{};

    Map<int, void Function(BuildContext)>? arbitrationNoticeCallBackMap =
        <int, void Function(BuildContext)>{};

    loanRecallNoticeCallBackMap.putIfAbsent(0, () => onLoanRecallNoticeTap);
    demandNoticeCallBackMap.putIfAbsent(0, () => onDemandNoticeTap);
    arbitrationNoticeCallBackMap.putIfAbsent(0, () => onArbitrationNoticeTap);

    callBacksMap.putIfAbsent(
        context.allocatedAccountLocalization.loanRecallNoticeText,
        () => loanRecallNoticeCallBackMap);

    callBacksMap.putIfAbsent(
        context.allocatedAccountLocalization.demandNoticeText,
        () => demandNoticeCallBackMap);

    callBacksMap.putIfAbsent(
        context.allocatedAccountLocalization.arbitrationNoticeText,
        () => arbitrationNoticeCallBackMap);
    return callBacksMap;
  }

  void onLoanRecallNoticeTap(BuildContext context) {
    if (legalHistoryEntity?.legalInitiated ?? false) {
      context
          .read<AccountDetailsBloc>()
          .add(GetLegalHistoryEvent(docSubTypes: DocSubTypes.recallNotice));
    }
  }

  void onDemandNoticeTap(BuildContext context) {
    if (legalHistoryEntity?.legalInitiated ?? false) {
      context
          .read<AccountDetailsBloc>()
          .add(GetLegalHistoryEvent(docSubTypes: DocSubTypes.demandNotice));
    }
  }

  void onArbitrationNoticeTap(BuildContext context) {
    if (legalHistoryEntity?.legalInitiated ?? false) {
      context
          .read<AccountDetailsBloc>()
          .add(GetLegalHistoryEvent(docSubTypes: DocSubTypes.arbNotice));
    }
  }
}
