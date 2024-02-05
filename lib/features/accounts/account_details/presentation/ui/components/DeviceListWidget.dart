

import "package:dls/colors/app_colors.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter_blue_plus/flutter_blue_plus.dart";
import "package:fos_mobile_plugin/flutter_bluetooth_vt97_printer_plugin.dart";
import "package:flutter/material.dart";

import "../../../../../../core/constants/app_strings.dart";

class DeviceListWidget extends StatefulWidget {
  FlutterBluetoothVt97PrinterPlugin flutterBluetoothVt97PrinterPlugin;
  Function(String, String, BuildContext) onDeviceSelected;
  DeviceListWidget(
      {super.key,
        required this.flutterBluetoothVt97PrinterPlugin,
        required this.onDeviceSelected});

  List<Map<String, Object>> list = [];
  @override
  State<DeviceListWidget> createState() => _DeviceListWidgetState();
}

class _DeviceListWidgetState extends State<DeviceListWidget> {
  List<BluetoothDevice> devices = [];

  @override
  void initState() {
    super.initState();
    startScanning();
  }

  Future<void> startScanning() async {
    await FlutterBluePlus.bondedDevices.then((value) {
      value.forEach((element) {
        setState(() {
          if (element.name.startsWith(kEvolutePrefix) || element.name.startsWith(kVisiontekPrefix)) {
            devices.add(element);
          }
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    FlutterBluePlus.isOn.then((value) {
      if (!value) {
        var snackBar = SnackBar(content: Text("Bluetooth not enabled"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
    return Scaffold(
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                  child: Center(
                      child: Text(
                        key: Key("filter_and_sort_key"),
                        //key: Key(kFilterAndSort),
                        "Select Printer",
                        style: AppFonts.georamaSemiBold16,
                      ))),
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.close,
                  color: AppColors.primaryBlack,
                ),
              )
            ],
          ),
          ListView.builder(
            shrinkWrap: true,
            itemCount: devices.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  widget.onDeviceSelected(devices[index].name,
                      devices[index].id.toString(), context);
                },
                child: ListTile(
                  title: Text(devices[index].name),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    FlutterBluePlus.stopScan();
    super.dispose();
  }
}