

import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter_blue_plus/flutter_blue_plus.dart";
import "package:flutter/material.dart";

import "../../../../../../core/constants/app_strings.dart";

class DeviceListWidget extends StatelessWidget {
  Function(String, String, BuildContext) onDeviceSelected;
  List<BluetoothDevice> deviceList;
  DeviceListWidget(
      {super.key,required this.deviceList,
        required this.onDeviceSelected});

  List<Map<String, Object>> list = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(padding:EdgeInsets.all(Constants.kSize8),
              child : Row(
                    children: [
                      Expanded(
                          child: Center(
                              child: Text(
                                key: Key("filter_and_sort_key"),
                                //key: Key(kFilterAndSort),
                                "Select Printer",
                                style: AppFonts.georamaSemiBold20,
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
            ),
          Divider(height: 2,color: AppColors.primaryBlack,),
          ListView.builder(
            shrinkWrap: true,
            itemCount: deviceList.length,
            itemBuilder: (context, index) {
              return Ink(
                color: Colors.white,
                child: ListTile(
                  onTap: () {
                    onDeviceSelected(deviceList[index].name,
                        deviceList[index].id.toString(), context);
                  },
                  title: Text(deviceList[index].name,
                    style: AppFonts.georamaSemiBold16,),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}