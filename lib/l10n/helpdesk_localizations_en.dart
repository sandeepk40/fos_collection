import 'helpdesk_localizations.dart';

/// The translations for English (`en`).
class HelpDeskLocalizationsEn extends HelpDeskLocalizations {
  HelpDeskLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get helpdesk => 'HelpDesk';

  @override
  String get raiseTicket => 'Raise a ticket';

  @override
  String get resolved => 'Resolved';

  @override
  String get needHelpWithYourIssue => 'Need a help with your issue?';

  @override
  String get ticketDetail => 'Ticket Details';

  @override
  String get open => 'Open';

  @override
  String get issueType => 'Issue type';

  @override
  String get issueSubType => 'Issue sub-type';

  @override
  String get initialComments => 'Initial Comments';

  @override
  String get attachments => 'Attachments';
}
