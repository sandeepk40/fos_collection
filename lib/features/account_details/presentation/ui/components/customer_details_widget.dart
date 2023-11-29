import "package:database/leads/leads_database_connector.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../data/model/online_call_request_model.dart";
import "../../bloc/account_details_bloc.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_colors.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/account_details_entity.dart";
import "../../../domain/entities/borrower_details_entity.dart";
import "borrower_contact_widget.dart";
import "contact_action_item_widget.dart";
import "package:url_launcher/url_launcher.dart";

class CustomerDetailsWidget extends StatelessWidget {
  final AccountDetailsEntity accountDetailsEntity;
  final String? hpaNumber;

  const CustomerDetailsWidget(
      {Key? key, required this.accountDetailsEntity, this.hpaNumber = ""})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Constants.kSize10),
      ),
      color: context
          .getColor(AppColor.primary_white), // Set the card to transparent
      child: Column(
        children: [
          ListTile(
            tileColor: kLightGreyColor,
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(
              accountDetailsEntity.borrowerDetailsEntity?.isIndividual ?? false
                  ? "${accountDetailsEntity.customerDetailsEntity?.name()}"
                  : "${accountDetailsEntity.borrowerDetailsEntity?.representativeName}",
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: Constants.kSize16,
                  color: context.getColor(AppColor.primary_shadow_black)),
            ),
            subtitle: Text("$kHpa: $hpaNumber",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: context.getColor(AppColor.primary_shadow_black))),
          ),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 4,
            crossAxisSpacing: 2.0,
            mainAxisSpacing: 4.0,
            children: List.generate(
                accountDetailsEntity.customerDetailsEntity
                        ?.contactActionItemModelList?.length ??
                    0, (index) {
              return Center(
                child: ContactActionItemWidget(
                  contactActionItemType: accountDetailsEntity
                      .customerDetailsEntity
                      ?.contactActionItemModelList![index]
                      .contactActionItemType,
                  isEnable: accountDetailsEntity.customerDetailsEntity
                          ?.contactActionItemModelList![index].isEnabled ??
                      true,
                  iconData: accountDetailsEntity.customerDetailsEntity
                          ?.contactActionItemModelList![index].iconData ??
                      Icons.filter_none,
                  onTap: (contactActionItemType) async {
                    switch (contactActionItemType) {
                      case ContactActionItemType.call:
                        {
                          if (checkForSingleContact(
                                  accountDetailsEntity.borrowerDetailsEntity) ==
                              1) {
                            var selectedValue;
                            var item =
                                accountDetailsEntity.borrowerDetailsEntity ??
                                    BorrowerDetailsEntity();
                            if (item.isIndividual == true) {
                              if (item.mobileNumber.toString().isNotEmpty) {
                                selectedValue = item.mobileNumber.toString();
                              }
                              if (item.altMobileNumber.toString().isNotEmpty) {
                                selectedValue = item.altMobileNumber.toString();
                              }
                            } else {
                              if (item.representativeMobileNo
                                  .toString()
                                  .isNotEmpty) {
                                selectedValue =
                                    item.representativeMobileNo.toString();
                              }
                              if (item.officePhoneNo.toString().isNotEmpty) {
                                selectedValue = item.officePhoneNo.toString();
                              }
                            }
                            var connectivity = NetworkConnectivityInfo();
                            if (await connectivity.isConnected()) {
                              LeadsDatabaseConnector databaseConnector =
                                  LeadsDatabaseConnectorImpl(buildNumber: 1);
                              var list = databaseConnector.queryAllLeads();

                              /// TODO Fetch Agent number from API and change this value
                              var agentnumber = list.first.mobileNumber;
                              if (validNumber(agentnumber) &&
                                  validNumber(selectedValue)) {
                                context.read<AccountDetailsBloc>().add(
                                        onlineCallClickEvent(
                                            onlineCallRequestModel:
                                                OnlineCallRequestModel(
                                      k_number: agentnumber.length == 10
                                          ? "+91$agentnumber"
                                          : agentnumber,
                                      agent_number: agentnumber.length == 10
                                          ? "+91$agentnumber"
                                          : agentnumber,
                                      caller_id: agentnumber.length == 10
                                          ? "+91$agentnumber"
                                          : agentnumber,
                                      customer_number:
                                          selectedValue.length == 10
                                              ? "+91$selectedValue"
                                              : selectedValue,
                                    )));
                              }
                            } else {
                              var parsedUrl =
                                  Uri.parse(kPhoneCallAction + selectedValue);
                              await launchUrl(parsedUrl);
                            }
                          } else if (checkForSingleContact(
                                  accountDetailsEntity.borrowerDetailsEntity) ==
                              2) {
                            performActionOnClick(contactActionItemType!,
                                context, accountDetailsEntity);
                          } else {
                            context
                                .read<AccountDetailsBloc>()
                                .add(noContactDetailsPresent());
                          }
                        }
                        break;
                      case ContactActionItemType.whatsApp:
                        // TODO: Handle this case.
                        break;
                      case ContactActionItemType.sms:
                        // TODO: Handle this case.
                        break;
                      case ContactActionItemType.location:
                        // TODO: Handle this case.
                        break;
                      case ContactActionItemType.viewStatCard:
                        // TODO: Handle this case.
                        break;
                      case ContactActionItemType.recordPTPMOM:
                        // TODO: Handle this case.
                        break;
                      case ContactActionItemType.collectPayment:
                        // TODO: Handle this case.
                        break;
                      case ContactActionItemType.paymentLink:
                        // TODO: Handle this case.
                        break;
                    }
                  },
                  label: accountDetailsEntity.customerDetailsEntity
                          ?.contactActionItemModelList![index].label ??
                      "",
                ),
              );
            }),
          ),
          const SizedBox(
            height: Constants.kSize16,
          ),
        ],
      ),
    );
  }
}

Future<dynamic>? performActionOnClick(ContactActionItemType actionItemType,
    BuildContext context, AccountDetailsEntity accountDetailsEntity) {
  switch (actionItemType) {
    case ContactActionItemType.sms:
    case ContactActionItemType.whatsApp:
    case ContactActionItemType.call:
      {
        if (accountDetailsEntity.borrowerDetailsEntity == null) {
          break;
        }
        return showModalBottomSheet(
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15), topRight: Radius.circular(15)),
          ),
          context: context,
          builder: (context) {
            return BorrowerContactWidget(
                accountDetailsEntity.borrowerDetailsEntity!, actionItemType);
          },
        );
      }
    default:
      return null;
  }
}

bool validNumber(String number) {
  return number.length >= 10;
}

int checkForSingleContact(BorrowerDetailsEntity? borrowerDetailsEntity) {
  int contactCount = 0;
  if (borrowerDetailsEntity?.isIndividual == true) {
    var mobileNumber = borrowerDetailsEntity?.mobileNumber ?? "";
    var altNumber = borrowerDetailsEntity?.altMobileNumber ?? "";
    if (mobileNumber.isNotEmpty) {
      contactCount++;
    }
    if (altNumber.isNotEmpty) {
      contactCount++;
    }
  } else {
    var mobileNumber = borrowerDetailsEntity?.representativeMobileNo ?? "";
    var altNumber = borrowerDetailsEntity?.officePhoneNo ?? "";
    if (mobileNumber.isNotEmpty) {
      contactCount++;
    }
    if (altNumber.isNotEmpty) {
      contactCount++;
    }
  }
  return contactCount;
}
