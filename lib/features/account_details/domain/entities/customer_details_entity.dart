import 'package:dls/assets/f_o_s_icons_icons.dart';
import 'package:equatable/equatable.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/core/constants/app_strings.dart';
import 'package:fos_collection/features/account_details/domain/entities/contact_action_item_entity.dart';

class CustomerDetailsEntity with EquatableMixin {
  String? photo;
  String? firstName;
  String? middleName;
  String? lastName;
  String? clusterId;
  List<ContactActionItemEntity>? contactActionItemModelList;

  CustomerDetailsEntity copyWith(
      {List<ContactActionItemEntity>? contactActionItemModelList}) {
    return CustomerDetailsEntity(
        firstName: firstName,
        middleName: middleName,
        lastName: lastName,
        clusterId: clusterId,
        photo: photo,
        contactActionItemModelList:
            contactActionItemModelList ?? this.contactActionItemModelList);
  }

  List<ContactActionItemEntity>? getContactActionItems(
      {bool isOffline = false}) {
    contactActionItemModelList = [
      ContactActionItemEntity(
          iconData: FOSIcons.phone_icon,
          label: kCall,
          isEnabled: true,
          contactActionItemType: ContactActionItemType.call),
      ContactActionItemEntity(
          iconData: FOSIcons.whatsapp_icon,
          label: kWhatsapp,
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.whatsApp),
      ContactActionItemEntity(
          iconData: FOSIcons.sms,
          label: kSms,
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.sms),
      ContactActionItemEntity(
          iconData: FOSIcons.navigation,
          label: kLocation,
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.location),
      ContactActionItemEntity(
          iconData: FOSIcons.assignment,
          label: kViewStatCard,
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.viewStatCard),
      ContactActionItemEntity(
          iconData: FOSIcons.do_insurance_icon,
          label: kRecordPtp,
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.recordPTPMOM),
      ContactActionItemEntity(
          iconData: FOSIcons.collect_payment,
          label: kCollectPayment,
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.collectPayment),
      ContactActionItemEntity(
          iconData: FOSIcons.link,
          label: kPaymentLink,
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.paymentLink),
    ];
    return contactActionItemModelList;
  }

  String name() {
    return '$firstName $middleName $lastName';
  }

  CustomerDetailsEntity(
      {this.photo,
      this.firstName,
      this.middleName,
      this.lastName,
      this.clusterId,
      this.contactActionItemModelList});

  @override
  List<Object?> get props => [
        photo,
        firstName,
        middleName,
        lastName,
        clusterId,
        contactActionItemModelList
      ];
}
