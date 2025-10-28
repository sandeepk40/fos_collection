class SmeHomeScreenEntity {
  SmeActivityDetails? smeActivityDetails;

  SmeHomeScreenEntity({
    SmeActivityDetails? smeActivityDetails,
  }) {
    this.smeActivityDetails = smeActivityDetails ?? SmeActivityDetails();
  }

  SmeHomeScreenEntity copyWith({
    SmeActivityDetails? smeActivityDetails,
  }) {
    return SmeHomeScreenEntity(
      smeActivityDetails: smeActivityDetails ?? this.smeActivityDetails,
    );
  }
}

class SmeActivityDetails {
  String? customerContacted;
  String? customerVisited;
  String? ptpCount;
  String? ptpDueVsBroken;
  String? overallCase;

  SmeActivityDetails({
    String? customerContacted,
    String? customerVisited,
    String? ptpCount,
    String? ptpDueVsBroken,
    String? overallCase,
  }) {
    this.customerContacted = customerContacted ?? "0";
    this.customerVisited = customerVisited ?? "0";
    this.ptpCount = ptpCount ?? "0";
    this.ptpDueVsBroken = ptpDueVsBroken ?? "0/0";
    this.overallCase = overallCase ?? "0";
  }

  SmeActivityDetails copyWith({
    String? customerContacted,
    String? customerVisited,
    String? ptpCount,
    String? ptpDueVsBroken,
    String? overallCase,
  }) {
    return SmeActivityDetails(
      customerContacted: customerContacted ?? this.customerContacted,
      customerVisited: customerVisited ?? this.customerVisited,
      ptpCount: ptpCount ?? this.ptpCount,
      ptpDueVsBroken: ptpDueVsBroken ?? this.ptpDueVsBroken,
      overallCase: overallCase ?? this.overallCase,
    );
  }
}
