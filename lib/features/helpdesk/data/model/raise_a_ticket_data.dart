import "package:image_picker/image_picker.dart";

import "../../../../core/constants/app_strings.dart";
import "issue_data.dart";

class RaiseATicketData{
  List<IssueData> issueList = [];
  String selectedIssue="";
  String comments="";
  int selectedIssuePosition=-1;
  String selectedSubIssue = "";
  bool isSubmitEnabled = false;
  List<XFile> files = [];
}