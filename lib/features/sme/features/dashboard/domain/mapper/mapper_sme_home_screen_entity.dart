import "../../data/models/remote/sme_landing_page_response_model.dart";
import "../entities/sme_home_screen_entity.dart";

class MapperSmeHomeScreenEntity {
  MapperSmeHomeScreenEntity();

  SmeHomeScreenEntity transform({
    required SmeDashboard collectionDashboard,
  }) {
    SmeActivityDetails smeActivityDetails = SmeActivityDetails(
      customerContacted: collectionDashboard.customerContacted,
      customerVisited: collectionDashboard.customerVisited,
      ptpCount: collectionDashboard.ptpCount,
      ptpDueVsBroken:
          "${collectionDashboard.brokenPtp}/${collectionDashboard.ptpDue}",
      overallCase: collectionDashboard.overallCase,
    );

    return SmeHomeScreenEntity(
      smeActivityDetails: smeActivityDetails,
    );
  }
}
