
import 'package:fos_collection/features/account_filter/domain/entities/mainfiltercategory.dart';

abstract class FilterRepository {
  Future<List<MainFilterCategory>> fetchFilterData();
}