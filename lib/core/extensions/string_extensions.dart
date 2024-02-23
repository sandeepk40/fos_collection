extension StringExtension on String {
  List<String> splitWithTrim(Pattern pattern) {
    return split(pattern).map((e) => e.trim()).toList();
  }
}
