import 'package:dls/assets/f_o_s_icons_icons.dart';
import 'package:fos_collection/features/account_details/domain/entities/contact_action_item_entity.dart';

class CustomerDetailsEntity {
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
          label: "Call",
          isEnabled: true,
          contactActionItemType: ContactActionItemType.call),
      ContactActionItemEntity(
          iconData: FOSIcons.whatsapp_icon,
          label: "WhatsApp",
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.whatsApp),
      ContactActionItemEntity(
          iconData: FOSIcons.phone_icon,
          label: "SMS",
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.sms),
      ContactActionItemEntity(
          iconData: FOSIcons.phone_icon,
          label: "Location",
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.location),
      ContactActionItemEntity(
          iconData: FOSIcons.phone_icon,
          label: "View Stat\nCard",
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.viewStatCard),
      ContactActionItemEntity(
          iconData: FOSIcons.do_insurance_icon,
          label: "Record PTP/MOM",
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.recordPTPMOM),
      ContactActionItemEntity(
          iconData: FOSIcons.phone_icon,
          label: "Collect payment",
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.collectPayment),
      ContactActionItemEntity(
          iconData: FOSIcons.phone_icon,
          label: "Payment link",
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
}
