import '../../../../../core/utils/file_handler/file_handler.dart';
import "../../../../../core/utils/file_handler/file_system.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/services/data/respository_impl/common_service_repository_impl.dart";
import "../../../../disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../../payment/data/datasource/remote/collect_payment_api.dart";
import "../../../inbound/data/datasource/ptp_mom_master_data_api.dart";
import "../../../inbound/data/datasource/ptp_mom_master_data_db_source_impl.dart";
import "../../../inbound/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "../../domain/repository/Isolate_outbound_sync_manager.dart";
import "../../domain/repository/outbound_sync_manager.dart";
import "../datasource/outbound_sync_event_db_source_impl.dart";
import "outbound_sync_manager_impl.dart";
import "payment_outbound_sync_event.dart";
import "ptp_outbound_sync_event.dart";

class IsolateOutboundSyncManagerImpl implements IsolateOutboundSyncManager {
  Future<void>? previousInvokedAwait;

  @override
  bool isStartSync = false;

  @override
  Future<void> executeOutbound() async {
    if (previousInvokedAwait == null) {
      // final receivePort = ReceivePort();
      // await Isolate.spawn(executeOutboundStart, [receivePort.sendPort]);
      // receivePort.listen((message) {
      //   isStartSync = false;
      // });
      previousInvokedAwait = executeOutboundStart([]);
      isStartSync = true;
    }

    await previousInvokedAwait;
    previousInvokedAwait = null;
    isStartSync = false;
  }

  Future<void> executeOutboundStart(List<dynamic> args) async {
    // SendPort sendPort = args[0];

    OutboundSyncEventDBSource dataSource = OutboundSyncEventDBSourceImpl();
    var dio = CollectionNetworkClient().dio;
    RecordPtpApi recordPtpApi = RecordPtpApi(dio);
    CollectPaymentApi collectPaymentApi = CollectPaymentApi(dio);
    FileHandler fileHandler = FileHandler(fileSystem: FileSystem());
    OutboundSyncManager manager = OutboundSyncManagerImpl(
      dbSource: dataSource,
      ptpOutboundSyncEvent: PtpOutboundSyncEventImpl(
        dbSource: dataSource,
        recordPtpApi: recordPtpApi,
        fileHandler: fileHandler,
        commonServiceRepository: CommonServiceRepositoryImpl(),
      ),
      paymentOutboundSyncEvent: PaymentOutboundSyncEventImpl(
        dbSource: dataSource,
        recordPtpApi: recordPtpApi,
        paymentApi: collectPaymentApi,
        fileHandler: fileHandler,
        commonServiceRepository: CommonServiceRepositoryImpl(),
      ),
    );
    await manager.execute();
    // sendPort.send(true);
  }
}
