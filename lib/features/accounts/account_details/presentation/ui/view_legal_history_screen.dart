import "dart:io";
import "dart:typed_data";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/foundation.dart";
import "package:flutter/gestures.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_pdfview/flutter_pdfview.dart";
import "package:path_provider/path_provider.dart";
import "package:pdf/widgets.dart" as pw;
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";

class ViewLegalHistoryScreen extends StatefulWidget {
  ViewLegalHistoryScreen(
      {super.key,
      required this.fileDataList,
      required this.pdfFileDataList,
      required this.legalHistoryTitle});
  final List<Uint8List> fileDataList;
  final List<Uint8List> pdfFileDataList;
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
  bool _canScroll = true;
  bool hasData = false;

  @override
  void initState() {
    super.initState();
    createPdf();
    totalPage = widget.fileDataList.length;
    hasData = !(widget.pdfFileDataList.isEmpty && widget.fileDataList.isEmpty);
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
      body: hasData
          ? SingleChildScrollView(
              physics:
                  _canScroll ? ScrollPhysics() : NeverScrollableScrollPhysics(),
              clipBehavior: Clip.antiAlias,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ...getPDFList(),
                  if (filePath.isNotEmpty)
                    pdfViewWidget(
                      context,
                      filePath: filePath,
                      totalPages: totalPage,
                    ),
                  if (filePath.isNotEmpty)
                    SizedBox(
                      height: 18,
                    ),
                ],
              ),
            )
          : Center(
              child:
                  Text(context.allocatedAccountLocalization.noDataFoundText)),
    );
  }

  List<Widget> getPDFList() {
    List<Widget> pdfs = [];
    for (var pdfData in widget.pdfFileDataList) {
      pdfs.add(pdfViewWidget(context, pdfData: pdfData));
    }
    return pdfs;
  }

  Widget pdfViewWidget(BuildContext context,
      {Uint8List? pdfData, String? filePath, int totalPages = 1}) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * totalPages,
      child: GestureDetector(
        onScaleUpdate: (val) {
          setState(() {
            _canScroll = true;
          });
        },
        child: PDFView(
          filePath: filePath,
          pdfData: pdfData,
          onRender: (value) {
            setState(() {
              _canScroll = true;
            });
          },
          //swipeHorizontal: true,
          autoSpacing: false,
          fitPolicy: FitPolicy.BOTH,
          defaultPage: currentPageIndex,
          onPageChanged: (int? page, int? total) {
            currentPageIndex = page ?? 0;
          },
          gestureRecognizers: Set()
            ..add(Factory<PanGestureRecognizer>(() => PanGestureRecognizer()))
            ..add(Factory<ScaleGestureRecognizer>(
                () => ScaleGestureRecognizer())),
        ),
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
    final docsDir = Directory("${dir.path}/$kAccountDetailsDocFolder");
    if (await docsDir.exists()) {
      await docsDir.delete(recursive: true);
    }
    final makeDir = await Directory("${dir.path}/$kAccountDetailsDocFolder")
        .create(recursive: true)
        .then((value) async {
      final path = "${value.path}/${DateTime.now().millisecondsSinceEpoch}.pdf";
      await File(path).writeAsBytes(await pdf.save()).then((value) async {
        setState(() {
          filePath = value.path;
        });
      });
    });
  }
}
