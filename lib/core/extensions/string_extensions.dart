import "../../features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../utils/common_utils.dart";

extension StringExtension on String {
  List<String> splitWithTrim(Pattern pattern) {
    return split(pattern).map((e) => e.trim()).toList();
  }

  bool isAlphabeticalText() {
    return RegExp(AllocatedAccountsConstants.kAlphaRegXText).hasMatch(this);
  }

  String maskContactNumber() {
    return CommonUtils.getMaskedNumber(this);
  }
}
