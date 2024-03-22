import 'collection_summary/collection_summary_entity.dart';
import 'my_task/my_task_entity.dart';
import 'performance/performance_metric_entity.dart';

class HomeScreenEntity {
  late String? xoxodayIncentive;
  late String? xoxodayUrl;
  late List<PerformanceMetricEntity> performanceMetricList;
  late List<MyTaskEntity> myTasksList;
  late List<CollectionSummaryEntity> myCollectionSummary;
  late bool isSuperVisor;

  HomeScreenEntity({
    String? xoxodayIncentive,
    String? xoxodayUrl,
    List<PerformanceMetricEntity>? performanceMetricList,
    List<MyTaskEntity>? myTasksList,
    List<CollectionSummaryEntity>? myCollectionSummary,
    bool? isSuperVisor,
  }) {
    this.xoxodayIncentive = xoxodayIncentive ?? "";
    this.xoxodayUrl = xoxodayUrl ?? "";
    this.performanceMetricList = performanceMetricList ?? [];
    this.myTasksList = myTasksList ?? [];
    this.myCollectionSummary = myCollectionSummary ?? [];
    this.isSuperVisor = isSuperVisor ?? false;
  }
}
