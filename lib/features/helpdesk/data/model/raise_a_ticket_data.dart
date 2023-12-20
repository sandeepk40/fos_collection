import "package:image_picker/image_picker.dart";

import "../../../../core/constants/app_strings.dart";
import "helpdesk_issue_data_model.dart";

class RaiseATicketData{
  List<Issue_SubIssue_Data> issueList = [];
  String selectedIssue="";
  String comments="";
  int selectedIssuePosition=-1;
  String selectedSubIssue = "";
  bool isSubmitEnabled = false;
  List<XFile> files = [];
}