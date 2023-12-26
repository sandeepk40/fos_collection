import "package:image_picker/image_picker.dart";
import "package:equatable/equatable.dart";
import "../../../../core/constants/app_strings.dart";
import "helpdesk_issue_data_model.dart";

class RaiseATicketData extends Equatable{
  List<IssueSubIssueData> issueList = [];
  String selectedIssue="";
  String comments= "None";
  int selectedIssuePosition=-1;
  String selectedSubIssue = "";
  String ticketId = "";
  bool isSubmitEnabled = false;
  List<XFile> files = [];

  @override
  List<Object?> get props => [selectedIssue, selectedSubIssue,comments,ticketId,isSubmitEnabled,files];
}