import "package:get_ip_address/get_ip_address.dart";

abstract class IpAddressProvider {
  Future<String> getIpAddress();
}

class IpAddressProviderImpl implements IpAddressProvider {
  @override
  Future<String> getIpAddress() async {
    try {
      final ipAddress = IpAddress();
      return await ipAddress.getIpAddress();
    } on IpAddressException catch (_) {
      return "0.0.0.0";
    }
  }
}

class GetIpAddress {
  final IpAddressProvider ipAddressProvider;
  GetIpAddress(this.ipAddressProvider);

  Future<String> getCurrentIpAddress() async {
    try {
      return await ipAddressProvider.getIpAddress();
    } on IpAddressException catch (_) {
      return "0.0.0.0";
    }
  }
}
