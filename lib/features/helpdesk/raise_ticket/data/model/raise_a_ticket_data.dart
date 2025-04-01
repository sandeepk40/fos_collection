import "package:image_picker/image_picker.dart";
import "package:equatable/equatable.dart";
import "helpdesk_issue_data_model.dart";

final class RaiseATicketData extends Equatable {
  List<IssueSubIssueData> issueList = [];
  String selectedIssue = "";
  String comments = "";
  String applicationName = "";
  int selectedIssuePosition = -1;
  String selectedSubIssue = "";
  String ticketId = "";
  bool isSubmitEnabled = false;
  List<XFile> files = [];

  @override
  List<Object?> get props => [
        issueList,
        selectedIssue,
        selectedSubIssue,
        applicationName,
        comments,
        ticketId,
        isSubmitEnabled,
        files,
        selectedIssuePosition
      ];
}
