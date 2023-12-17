import "package:image_picker/image_picker.dart";

import "issue_data.dart";

class RaiseATicketData{
  List<IssueData> issueList = [];
  String selectedIssue="";
  int selectedIssuePosition=-1;
  String selectedSubIssue = "";
  List<XFile> files = [];
}