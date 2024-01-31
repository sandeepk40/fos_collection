import "../../data/models/remote/landing_page_response_model.dart";
import "../entities/home_screen_entity.dart";
import "mapper_collection_summary_entity.dart";
import "mapper_my_task_entity.dart";
import "mapper_performance_metric_entity.dart";

class MapperHomeScreenEntity {
  final MapperPerformanceMetricEntity mapperPerformanceMetricEntity;
  final MapperMyTaskEntity mapperMyTaskEntity;
  final MapperCollectionSummaryEntity mapperCollectionSummaryEntity;

  MapperHomeScreenEntity(
      {MapperPerformanceMetricEntity? performanceMetricEntity,
      MapperMyTaskEntity? mapperMyTaskEntity,
      MapperCollectionSummaryEntity? mapperCollectionSummaryEntity})
      : mapperPerformanceMetricEntity =
            performanceMetricEntity ?? MapperPerformanceMetricEntity(),
        mapperMyTaskEntity = mapperMyTaskEntity ?? MapperMyTaskEntity(),
        mapperCollectionSummaryEntity =
            mapperCollectionSummaryEntity ?? MapperCollectionSummaryEntity();

  HomeScreenEntity transform(
      CollectionDashboard collectionDashboard, userType) {
    final performanceMetricList = mapperPerformanceMetricEntity.transform(
        items: collectionDashboard.performance!);
    final myTasksList =
        mapperMyTaskEntity.transform(items: collectionDashboard.myTasks!);
    final collectionSummaryList = mapperCollectionSummaryEntity.transform(
        item: collectionDashboard.collectionSummary!);
    return HomeScreenEntity(
        xoxodayIncentive: "₹${collectionDashboard
            .incentiveThisMonth?.xoxodayIncentive
            ?.toStringAsFixed(0).toString()}",
        xoxodayUrl: collectionDashboard.incentiveThisMonth?.xoxodayUrl,
        performanceMetricList:
            mapperPerformanceMetricEntity.filterBasedOnUserType(
          items: performanceMetricList,
          userType: userType,
        ),
        myTasksList: mapperMyTaskEntity.filterBasedOnUserType(
          items: myTasksList,
          userType: userType,
        ),
        myCollectionSummary:
            mapperCollectionSummaryEntity.filterBasedOnUserType(
          items: collectionSummaryList,
          userType: userType,
        ));
  }
}
