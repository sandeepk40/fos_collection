
import "package:flutter/material.dart";

import "home_collection_activity_details_item.dart";

class HomeCollectionActivityDetailsWidget extends StatelessWidget {
  HomeCollectionActivityDetailsWidget(
      {super.key});
  final List<PaymentDetailListModel> paymentDetailList = [
    const PaymentDetailListModel('No. of customers contacted', '10'),
    const PaymentDetailListModel('No. of visits', '7'),
    const PaymentDetailListModel('No. of receipts issued ', '5'),
    const PaymentDetailListModel('No. of PTPs taken ', '5'),
    const PaymentDetailListModel('No. of broken PTP vs. due', '4/8'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return HomeCollectionActivityDetailsItem(
          title: paymentDetailList[index].title,
          count: paymentDetailList[index].count,
        );
      },
      itemCount: paymentDetailList.length,
    );
  }
}
class PaymentDetailListModel {
  const PaymentDetailListModel(this.title, this.count);
  final String title;
  final String count;
}
