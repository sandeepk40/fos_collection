import "package:dls/assets/constants.dart";
import "package:dls/widgets/chips/applications_chip_widget.dart";
import "package:flutter/material.dart";

class CustomChipFilterListWidget extends StatefulWidget {
  final Function(String) onChipSelectionCallback;
  final String? defaultSelection;
  final List<String> chipFilterOption;

  CustomChipFilterListWidget({
    super.key,
    required this.onChipSelectionCallback,
    this.defaultSelection,
    required this.chipFilterOption,
  });
  @override
  State<CustomChipFilterListWidget> createState() =>
      _CustomChipFilterListWidgetState();
}

class _CustomChipFilterListWidgetState
    extends State<CustomChipFilterListWidget> {
  String selectedValue = "";
  @override
  void setState(fn) {
    // call setState only if widget is mounted to widget tree
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  void initState() {
    super.initState();
    selectedValue = widget.defaultSelection ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: ApplicationChipWidget<String>(
      title: "",
      isMandatory: false,
      spacing: Constants.kPadding10,
      options: widget.chipFilterOption,
      chipLabelBuilder: (String option) {
        return (option);
      },
      chipSuperScriptBuilder: (String option) => null,
      defaultSelection: selectedValue,
      onChipSelection: (String? val) {
        _onChipChange(val);
      },
    ));
  }

  Future<void> _onChipChange(String? val) async {
    setState(() {
      selectedValue = val ?? "";
    });
    widget.onChipSelectionCallback(val ?? "");
  }
}
