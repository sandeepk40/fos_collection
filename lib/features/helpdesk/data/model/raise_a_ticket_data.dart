import "package:image_picker/image_picker.dart";

import "../../../../core/constants/app_strings.dart";
import "helpdesk_issue_data_model.dart";

class RaiseATicketData {
  List<IssueSubIssueData> issueList = [];
  String selectedIssue="";
  String comments= "None";
  int selectedIssuePosition=-1;
  String selectedSubIssue = "";
  String ticketId = "";
  bool isSubmitEnabled = false;
  List<XFile> files = [];
}