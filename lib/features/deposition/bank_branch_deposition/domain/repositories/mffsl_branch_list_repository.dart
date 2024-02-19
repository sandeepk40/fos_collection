import "package:network/repository/models/result.dart";
import "../entities/mmfsl_branch_detail_entity.dart";

abstract class MMFSLBranchListRepository {
  Future<Result<List<MMFSLBranchDetailEntity>>> getMMFSLBranches();
}
