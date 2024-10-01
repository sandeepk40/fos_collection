import "package:equatable/equatable.dart";

final class IssueSubIssueData extends Equatable {
  String issueName = "";
  List<String> subIssues = [];

  IssueSubIssueData({required this.issueName, required this.subIssues});

  @override
  List<Object?> get props => [issueName, subIssues];
}
