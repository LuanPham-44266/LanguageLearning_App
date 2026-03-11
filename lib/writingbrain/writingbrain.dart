import 'package:flutter/services.dart';
import 'package:google_vision/google_vision.dart';

class WritingBrain {
  List<EntityAnnotation> lastResults = [];

  Future<List<EntityAnnotation>> extractTextFromImage(String imagepath) async {
    final jsonString = await rootBundle.loadString(
        'assets/client_secret_707723557463-oveiv9r8dqtn31046ncppobph8r16e1v.apps.googleusercontent.com.json');
    final googleVision = await GoogleVision().withJwt(jsonString);

    final jsonImage = JsonImage.fromFilePath(imagepath);

    print('checking...');

    final textAnnotations = await googleVision.image.textDetection(jsonImage);

    print('done.\n');

    for (var textAnnotation in textAnnotations) {
      print(textAnnotation.description);
    }

    lastResults = textAnnotations;
    return textAnnotations;
  }
}
