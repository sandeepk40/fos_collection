import "filter_enum.dart";

class FilterType{
  FilterType({required this.filterEnum,this.show_in_filter_ui});
  FilterEnum? filterEnum;
  bool? show_in_filter_ui;
}