import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'dart:ui' as ui;
import 'package:path_provider/path_provider.dart';
import '../../writingbrain/writingbrain.dart';
import 'package:langapp/l10n/app_translations.dart';

class Writing extends StatefulWidget {
  late ColorScheme dync;
  Writing({required this.dync, super.key});

  @override
  State<Writing> createState() => _WritingState();
}

class _WritingState extends State<Writing> {
  String headingcheck = "🐧🐧🐧🐧🐧";

  WritingBrain _writingBrain = WritingBrain();

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';
  String _t(String vi, String en) => _isVi ? vi : en;

  @override
  Widget build(BuildContext context) {
    GlobalKey<SfSignaturePadState> _signaturePadKey = GlobalKey();

    return Scaffold(
      backgroundColor: widget.dync.primary,
      appBar: AppBar(
        backgroundColor: widget.dync.primary,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: widget.dync.onPrimary,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          _t("Viết", "Writing"),
          style: TextStyle(
            color: widget.dync.onPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            margin: EdgeInsets.all(8),
            child: Text(
              _t("Luyện kỹ năng viết bằng cách vẽ bên dưới", "Practice your writing skills by drawing below"),
              style: TextStyle(
                color: widget.dync.onPrimary,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            height: MediaQuery.of(context).size.height / 14,
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.all(20),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: widget.dync.primaryContainer,
                  borderRadius: BorderRadius.all(Radius.circular(20))),
              child: SfSignaturePad(
                minimumStrokeWidth: 5,
                maximumStrokeWidth: 5,
                strokeColor: widget.dync.primary,
                key: _signaturePadKey,
                backgroundColor: widget.dync.primaryContainer,
              ),
            ),
          ),
          GestureDetector(
              onTap: () async {
                _signaturePadKey.currentState!.clear();
                // final signatureImage =
                //     await _signaturePadKey.currentState?.toImage();
                // final ByteData? byteData = await signatureImage?.toByteData(
                //     format: ui.ImageByteFormat.png);
                // final Uint8List? signatureBytes =
                //     byteData?.buffer.asUint8List();

                // // Save the signature image to the device's local storage
                // final directory = await getApplicationDocumentsDirectory();
                // final filePath = '${directory.path}/signature.png';
                // final File file = File(filePath);
                // await file.writeAsBytes(signatureBytes!);

                // _writingBrain.extractTextFromImage(
                //     filePath);
              },
              child: Expanded(
                  child: Container(
                margin: EdgeInsets.all(20),
                height: MediaQuery.of(context).size.height / 11,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(50)),
                    color: widget.dync.inversePrimary),
                child: Center(
                    child: Text(
                      _t("Xóa", "Clear"),
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              )))
        ],
      ),
    );
  }
}
