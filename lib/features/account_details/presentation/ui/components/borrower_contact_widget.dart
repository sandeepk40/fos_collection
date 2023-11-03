import 'package:dls/colors/app_color.dart';
import 'package:dls/colors/app_theme_context_extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart';
//import "package:url_launcher/url_launcher.dart"; // TODO: resolve

class BorrowerContactWidget extends StatefulWidget{
  final BorrowerDetailsEntity borrowerDetailsEntity;
  final int index;
  BorrowerContactWidget(this.borrowerDetailsEntity,this.index);


  @override
  BorrowerContactWidgetState createState() =>
      BorrowerContactWidgetState(borrowerDetailsEntity,index);

}

class BorrowerContactWidgetState extends State<BorrowerContactWidget>{
  final BorrowerDetailsEntity borrowerDetailsEntity;
  BorrowerContactWidgetState(this.borrowerDetailsEntity,this.index);
  String selectedValue = "";
  int index;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Padding(padding: EdgeInsets.fromLTRB(10, 25, 10, 25),
            child: Text("Select one contact number", style: TextStyle(color: context.getColor(AppColor.primary_black), fontWeight: FontWeight.w600, fontSize: 18),)),
        ListTile(
            title: Text("Primary contact no.\n\n"+borrowerDetailsEntity.mobileNumber.toString(),style: TextStyle(color: context.getColor(AppColor.primary_black), fontWeight: FontWeight.w600, fontSize: 18),),
            leading: Radio<String>(
              fillColor:MaterialStateColor.resolveWith((states)=>context.getColor(AppColor.primary_black)),
              focusColor:MaterialStateColor.resolveWith((states)=>context.getColor(AppColor.primary_black)),
              value: borrowerDetailsEntity.mobileNumber.toString(),
              groupValue: selectedValue,
              onChanged: (value){
                setState(() {
                  selectedValue = value.toString();
                });
              },
            )
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Divider(thickness: 1,color: kLightGreyColor,),
        ),
        ListTile(
            title: Text("Alternate contact no.\n\n"+borrowerDetailsEntity.altMobileNumber.toString(),style: TextStyle(color: context.getColor(AppColor.primary_black), fontWeight: FontWeight.w600, fontSize: 18),),
            leading: Radio<String>(
              fillColor:MaterialStateColor.resolveWith((states)=>context.getColor(AppColor.primary_black)),
              value: borrowerDetailsEntity.altMobileNumber.toString(),
              groupValue: selectedValue,
              onChanged: (value){
                setState(() {
                  selectedValue = value.toString();
                });
              },
            )
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async{
                if(selectedValue == ""){
                  return;
                }
                switch(index){
                  case 0:{
                    var parsedUrl = Uri.parse("tel://"+selectedValue);
                    //await launchUrl(parsedUrl); // TODO: Resolve the comilation issue
                  }
                }
              },
              style: ButtonStyle(
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        side: BorderSide(color: kLightGreyColor)
                    )
                ),
                backgroundColor: MaterialStateColor.resolveWith((states) => context.getColor(AppColor.primary_black)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text("Call Now", style: TextStyle(color: context.getColor(AppColor.primary_white)),),
              ),
            ),
          ),
        ),
      ],
    );
  }

}