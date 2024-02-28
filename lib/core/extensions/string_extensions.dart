import "../../features/accounts/allocated_accounts/allocated_accounts_constants.dart";

extension StringExtension on String {
  List<String> splitWithTrim(Pattern pattern) {
    return split(pattern).map((e) => e.trim()).toList();
  }

  bool isAlphabeticalText() {
    return RegExp(AllocatedAccountsConstants.kAlphaRegXText).hasMatch(this);
  }
}
