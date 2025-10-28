import "dart:collection";

import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "../../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../../core/constants/app_route.dart";
import "../../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../../../core/utils/common_utils.dart";
import "../../../../../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../../../../../../accounts/account_details/presentation/ui/components/no_data_found_widget.dart";
import "../../../../../../../add_contact/add_number/presentation/ui/screens/add_contact_screen.dart";
import "../../../../../../../add_contact/verify_number/presentation/ui/screens/otp_screen_add_contact.dart";
import "../../../../../../../common/components/contact_number_list_widget.dart";

import "/features/accounts/account_details/presentation/ui/components/table_widget.dart"
    as table_widget;

class SMEBorrowerWidget extends StatelessWidget {
  const SMEBorrowerWidget({
    super.key,
    required this.borrowerTableData,
    required this.tableHeading,
    required this.accountDetailsEntity,
  });
  final String tableHeading;
  final LinkedHashMap<String, List<table_widget.TableCell>>? borrowerTableData;
  final AccountDetailsEntity accountDetailsEntity;

  @override
  Widget build(BuildContext context) {
    return borrowerTableData != null
        ? BorrowerTableWidget(
            borrowerTableData: borrowerTableData,
            tableHeading: tableHeading,
            accountDetailsEntity: accountDetailsEntity,
          )
        : const NoDataFoundWidget();
  }
}

class BorrowerTableWidget extends StatelessWidget {
  const BorrowerTableWidget({
    Key? key,
    required this.borrowerTableData,
    required this.tableHeading,
    required this.accountDetailsEntity,
  }) : super(key: key);
  final String tableHeading;
  final LinkedHashMap<String, List<table_widget.TableCell>>? borrowerTableData;
  final AccountDetailsEntity accountDetailsEntity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kSize16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            table_widget.TableWidget(
              keyValueHash: borrowerTableData!,
              callBacksMap: getCallBacksMap(),
            ),
          ],
        ),
      ),
    );
  }

  Map<String, Map<int, void Function(BuildContext)>?>? getCallBacksMap() {
    Map<int, void Function(BuildContext)>? callBackMap =
        <int, void Function(BuildContext)>{};
    Map<String, Map<int, void Function(BuildContext)>?>? callBacksMap =
        <String, Map<int, void Function(BuildContext)>?>{};
    if (_hasUnverifiedContact()) {
      callBackMap.putIfAbsent(0, () => onViewTap);
      callBacksMap.putIfAbsent(kUnverifiedContctNumbers, () => callBackMap);
    }
    return callBacksMap;
  }

  bool _hasUnverifiedContact() {
    return accountDetailsEntity.borrowerDetailsEntity?.contactNumbers
            ?.any((element) => element.isUnverified ?? false) ??
        false;
  }

  void onViewTap(BuildContext context) {
    _showBottomSheetContact(
      buildContext: context,
      listContactsEntity:
          accountDetailsEntity.borrowerDetailsEntity?.contactNumbers ?? [],
      showAddContact: false,
      isContactVisible: true,
      isUnverified: true,
    );
  }

  void _showBottomSheetContact({
    required BuildContext buildContext,
    required List<ContactNumberEntity>? listContactsEntity,
    required bool showAddContact,
    required bool isContactVisible,
    required bool isUnverified,
  }) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kSize16),
            topRight: Radius.circular(Constants.kSize16)),
      ),
      useSafeArea: true,
      isScrollControlled: true,
      context: buildContext,
      builder: (context) {
        return ContactNumberListWidget(
          isUnverified: isUnverified,
          isContactVisible: isContactVisible,
          showAddContact: showAddContact,
          listContactEntity: _getContactNumber(
            contactNumberList: listContactsEntity ?? [],
          ),
          onTapContactItem: (contactNumberEntity, index) {
            collectionGlobalNavigatorKey.currentState?.pop();
            collectionGlobalNavigatorKey.currentState?.push(
              MaterialPageRoute(
                settings:
                    RouteSettings(name: AppRouteNames.otpForAddContactScreen),
                builder: (context) {
                  return OtpForAddContactScreen(
                    mobileNumber: contactNumberEntity.phoneNumber ?? "",
                    hpaNumber: accountDetailsEntity.hpaNumber ?? "",
                    contactNumberEntity: listContactsEntity ?? [],
                    primaryAddressEntity:
                        CommonUtils.getPrimaryAddressAccountDetails(
                            accountDetailsEntity
                                .borrowerDetailsEntity?.contactAddress),
                    primaryMobileNumber: CommonUtils.getPrimaryContactNumber(
                      accountDetailsEntity
                              .borrowerDetailsEntity?.contactNumbers ??
                          [],
                    ),
                    verify: true,
                    isUnverified: false,
                  );
                },
              ),
            );
          },
          onVerify: (ContactNumberEntity contactNumberEntity) {
            collectionGlobalNavigatorKey.currentState?.pop();
            collectionGlobalNavigatorKey.currentState?.push(
              MaterialPageRoute(
                settings:
                    RouteSettings(name: AppRouteNames.otpForAddContactScreen),
                builder: (context) {
                  return OtpForAddContactScreen(
                    mobileNumber: contactNumberEntity.phoneNumber ?? "",
                    hpaNumber: accountDetailsEntity.hpaNumber ?? "",
                    contactNumberEntity: listContactsEntity ?? [],
                    primaryAddressEntity:
                        CommonUtils.getPrimaryAddressAccountDetails(
                            accountDetailsEntity
                                .borrowerDetailsEntity?.contactAddress),
                    primaryMobileNumber: CommonUtils.getPrimaryContactNumber(
                      accountDetailsEntity
                              .borrowerDetailsEntity?.contactNumbers ??
                          [],
                    ),
                    verify: true,
                    isUnverified: false,
                  );
                },
              ),
            );
          },
          onTapAddNumber: () {
            Navigator.pop(context);
            collectionGlobalNavigatorKey.currentState?.push(
              MaterialPageRoute(
                settings: RouteSettings(name: AppRouteNames.addContactScreen),
                builder: (context) {
                  return AddContactScreen(
                    primaryAddressEntity:
                        CommonUtils.getPrimaryAddressAccountDetails(
                            accountDetailsEntity
                                .borrowerDetailsEntity?.contactAddress),
                    hpaNumber: accountDetailsEntity.hpaNumber ?? "",
                    contactNumberList: listContactsEntity ?? [],
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  List<ContactNumberEntity>? _getContactNumber({
    required List<ContactNumberEntity> contactNumberList,
  }) {
    return contactNumberList
        .where((element) => element.isUnverified ?? false)
        .toList();
  }
}
