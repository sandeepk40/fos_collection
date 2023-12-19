import "package:image_picker/image_picker.dart";

import "../../../../core/constants/app_strings.dart";
import "issue_data.dart";

class RaiseATicketData{
  List<IssueData> issueList = [];
  String selectedIssue=kEmptyString;
  String comments=kEmptyString;
  int selectedIssuePosition=-1;
  String selectedSubIssue = kEmptyString;
  bool isSubmitEnabled = false;
  List<XFile> files = [];
}