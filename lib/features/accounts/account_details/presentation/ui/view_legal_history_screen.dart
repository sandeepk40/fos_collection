import "dart:io";
import "dart:typed_data";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_pdfview/flutter_pdfview.dart";
import "package:path_provider/path_provider.dart";
import "package:pdf/widgets.dart" as pw;
import "../../../../../core/extensions/collection_localization_extension.dart";

class ViewLegalHistoryScreen extends StatefulWidget {
  ViewLegalHistoryScreen(
      {super.key, required this.fileDataList, required this.legalHistoryTitle});
  final List<Uint8List> fileDataList;
  final String legalHistoryTitle;

  @override
  State<ViewLegalHistoryScreen> createState() => _ViewLegalHistoryScreenState();
}

class _ViewLegalHistoryScreenState extends State<ViewLegalHistoryScreen> {
  List<Widget> children = [];
  final pdf = pw.Document();
  String filePath = "";
  int currentPageIndex = 0;
  int totalPage = 0;

  @override
  void initState() {
    super.initState();
    createPdf();
    totalPage = widget.fileDataList.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          widget.legalHistoryTitle,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
          key: ValueKey("k_back_button"),
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: Colors.black,
            semanticLabel: "backButton",
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: filePath.isEmpty
                ? Text(context.collectionCommonLocalization.failureText)
                : PDFView(
                    filePath: filePath,
                    //swipeHorizontal: true,
                    autoSpacing: false,
                    fitPolicy: FitPolicy.BOTH,
                    defaultPage: currentPageIndex,
                    onPageChanged: (int? page, int? total) {
                      currentPageIndex = page ?? 0;
                    },
                  ),
          ),
          SizedBox(
            height: 18,
          ),
        ],
      ),
    );
  }

  Future<void> createPdf() async {
    for (Uint8List uint8List in widget.fileDataList) {
      pdf.addPage(
        pw.Page(
          build: (pw.Context context) => pw.Image(
            pw.MemoryImage(
              uint8List,
            ),
            //fit: pw.BoxFit.scaleDown
          ),
        ),
      );
    }
    final dir = await getTemporaryDirectory();
    final path = "${dir.path}/${DateTime.now().millisecondsSinceEpoch}.pdf";
    await File(path).writeAsBytes(await pdf.save()).then((value) async {
      //debugPrint("-------file---${value.path}---");
      filePath = value.path;
      setState(() {});
    });
  }
}
