import "package:get_ip_address/get_ip_address.dart";

class DeviceInfoHelper{
  final IpAddress ipAddress;

  DeviceInfoHelper({required this.ipAddress});

   Future<String> getIpAddress() async {
    try {
      dynamic ipaddress = await ipAddress.getIpAddress();
      return ipaddress;
    } on IpAddressException catch (exception) {
      return "0.0.0.0";
    }
  }
}