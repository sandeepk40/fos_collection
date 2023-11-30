// ignore_for_file: must_be_immutable
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyActivityHeader extends StatelessWidget {
  const MyActivityHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // const Image(
        //   image: AssetImage(AppAssetImageName.activity),
        // ),
        const SizedBox(width: 8),
        Text(
          'My activity',
          style: TextStyle(fontSize: Constants.kSize14, color: AppColors.primaryDarkGrey),
          textAlign: TextAlign.left,
        ),
      ],
    );
  }
}

class MyActivityDetails extends StatefulWidget {
  MyActivityDetails({super.key});
  int groupValue = 0;
  final List<PaymentDetailListModel> paymentDetailList = [
    const PaymentDetailListModel('No. of customers contacted', '10'),
    const PaymentDetailListModel('No. of visits', '7'),
    const PaymentDetailListModel('No. of receipts issued ', '5'),
    const PaymentDetailListModel('No. of PTPs taken ', '5'),
    const PaymentDetailListModel('No. of broken PTP vs. due', '4/8'),
  ];

  @override
  State<MyActivityDetails> createState() => _MyActivityDetailsState();
}

class _MyActivityDetailsState extends State<MyActivityDetails> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 1.0,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Spacer(),
              Container(
                padding: const EdgeInsets.only(right: 20, top: 8),
                child: CupertinoSegmentedControl(
                    padding: const EdgeInsets.all(10),
                    groupValue: widget.groupValue,
                    selectedColor: AppColors.primaryBlack,
                    unselectedColor: AppColors.darkErrorRed,
                    borderColor: Colors.black,
                    children: const {
                      0: SegmentTextWidget(title: 'FTD'),
                      1: SegmentTextWidget(title: 'MTD'),
                    },
                    onValueChanged: (groupValue) {
                      setState(() {
                        widget.groupValue = groupValue;
                      });
                    }),
              ),
            ],
          ),
          const PaymentMethodScreen(),
          const Divider(),
          PaymentDetailsListScreen(list: widget.paymentDetailList),
        ],
      ),
    );
  }
}

class PaymentMethodScreen extends StatelessWidget {
  const PaymentMethodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child:  Row(
        children: [
          TwoLabelWithColoumWidget(
              title: '₹XX.XX L', subTitle: 'Total \ncollections'),
          Spacer(),
          TwoLabelWithColoumWidget(
              title: '₹XX.XX L', subTitle: 'Cash/DD/\nCheque'),
          Spacer(),
          TwoLabelWithColoumWidget(
              title: '₹XX.XX L', subTitle: 'Digital\npayments'),
          Spacer(),
        ],
      ),
    );
  }
}

class PaymentDetailsListScreen extends StatelessWidget {
  PaymentDetailsListScreen({super.key, required this.list});
  List<PaymentDetailListModel> list = [];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      scrollDirection: Axis.vertical,
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      itemBuilder: (context, index) {
        return TwoLabelsWithRowWidget(
          title: list[index].title,
          count: list[index].count,
        );
      },
      itemCount: list.length,
    );
  }
}

class TwoLabelWithColoumWidget extends StatelessWidget {
  const TwoLabelWithColoumWidget(
      {super.key, required this.title, required this.subTitle});
  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(fontSize: Constants.kSize14, color: AppColors.primaryDarkGrey),
          textAlign: TextAlign.left,
        ),
        Text(
          subTitle,
          style: TextStyle(fontSize: Constants.kSize12, color: AppColors.primaryDarkGrey),
          textAlign: TextAlign.left,
        ),
      ],
    );
  }
}

class TwoLabelsWithRowWidget extends StatelessWidget {
  const TwoLabelsWithRowWidget(
      {super.key, required this.title, required this.count});
  final String title;
  final String count;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      leading: Text(
        title,
        style: TextStyle(fontSize: Constants.kSize12, color: AppColors.primaryDarkGrey),
        textAlign: TextAlign.left,
      ),
      trailing: Text(
        count,
        style: TextStyle(fontSize: Constants.kSize12, color: AppColors.primaryDarkGrey),
        textAlign: TextAlign.left,
      ),
    );
  }
}

class SegmentTextWidget extends StatelessWidget {
  const SegmentTextWidget({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
      child: Text(
        title,
        style: TextStyle(fontSize: Constants.kSize10, color: AppColors.primaryDarkGrey),
      ),
    );
  }
}

class PaymentDetailListModel {
  const PaymentDetailListModel(this.title, this.count);
  final String title;
  final String count;
}
