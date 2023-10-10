import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
//import 'package:fos_collection/fos_collection_method_channel.dart';

void main() {
  //MethodChannelFosCollection platform = MethodChannelFosCollection();
  const MethodChannel channel = MethodChannel('fos_collection');

  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    channel.setMockMethodCallHandler((MethodCall methodCall) async {
      return '42';
    });
  });

  tearDown(() {
    channel.setMockMethodCallHandler(null);
  });

  test('getPlatformVersion', () async {
   // expect(await platform.getPlatformVersion(), '42');
  });
}
