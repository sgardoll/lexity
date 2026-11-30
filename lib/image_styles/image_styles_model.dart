import '/flutter_flow/flutter_flow_util.dart';
import 'image_styles_widget.dart' show ImageStylesWidget;
import 'package:flutter/material.dart';

class ImageStylesModel extends FlutterFlowModel<ImageStylesWidget> {
  ///  Local state fields for this page.

  String? selectedStyle = '';

  ///  State fields for stateful widgets in this page.

  // State field(s) for ImageryPreview widget.
  PageController? imageryPreviewController;

  int get imageryPreviewCurrentIndex => imageryPreviewController != null &&
          imageryPreviewController!.hasClients &&
          imageryPreviewController!.page != null
      ? imageryPreviewController!.page!.round()
      : 0;
  // State field(s) for customStyleField widget.
  FocusNode? customStyleFieldFocusNode;
  TextEditingController? customStyleFieldTextController;
  String? Function(BuildContext, String?)?
      customStyleFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    customStyleFieldFocusNode?.dispose();
    customStyleFieldTextController?.dispose();
  }
}
