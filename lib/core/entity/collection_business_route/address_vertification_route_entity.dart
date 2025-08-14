import "package:dls/assets/network_call_constants.dart";
import "package:dls/widgets/bottom_sheet/address_verification_bottom_sheet_widget.dart";

import "../../../features/common/user/domain/entities/user_info_entity.dart";

class AddressVertificationRouteEntity {
  late String? leadID;
  late String? applicationId;
  late String? customerId;
  late String? applicantId;
  late String? cpvId;
  late UserRole? userRole;
  late String? selectedAddressType;
  late String? selectedAddress;
  late CustomerType customerType;
  late CustomerDetailModal? customerDetailModel;
  AddressVertificationRouteEntity(
      {this.leadID,
      this.applicantId,
      this.customerId,
      this.cpvId,
      this.userRole,
      this.applicationId,
      required this.customerType,
      this.selectedAddress,
      this.selectedAddressType,
      this.customerDetailModel});
}
