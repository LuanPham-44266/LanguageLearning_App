import 'dart:convert';
import 'dart:math';

import 'package:just_audio/just_audio.dart';
import 'package:flutter/services.dart';
import 'package:langapp/learning/learning_screen.dart';
import 'package:langapp/progress_brain.dart/progress.dart';
import 'package:text_to_speech/text_to_speech.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:translator/translator.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:langapp/l10n/app_translations.dart';

double height = 250;

class questionsUi extends StatefulWidget {
  final String topic;
  late ColorScheme dync;
  questionsUi({required this.topic, required this.dync});

  @override
  State<questionsUi> createState() => _questionsUiState();
}

class _questionsUiState extends State<questionsUi> {
  late int Randint;
  Color answer_opition = Colors.white;
  bool Popin_correct = false;
  bool Popin_incorrect = false;
  double Progress = 0;
  late List Question;
  List UQuestion = [];
  late String lang;
  late String lang_code;
  late progress prog;
  late Box box;
  late FlutterTts flutterTts;
  late AudioPlayer _audioPlayer;

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';
  String _t(String vi, String en) => _isVi ? vi : en;

  // Sound assets (bundled with app - more reliable than URLs)
  static const String _correctSound = 'assets/sounds/correct.mp3';
  static const String _incorrectSound = 'assets/sounds/incorrect.mp3';

  @override
  void initState() {
    super.initState();
    prog = progress();
    box = Hive.box("LocalDB");
    flutterTts = FlutterTts();
    _audioPlayer = AudioPlayer();
    print(box.get("Data_downloaded"));

    // First try to get data from Hive
    Question = box.get(widget.topic) ?? [];

    // If no data in Hive, use English learning data
    if (Question.isEmpty) {
      Question = _getDataFromEnglishData(widget.topic);
    }

    var langData = box.get("Lang");
    var currentLang = box.get("current_lang");
    if (langData != null && currentLang != null) {
      var selectedLang = langData[currentLang.toString()]?['Selected_lang'];
      if (selectedLang != null) {
        lang = selectedLang[0] ?? "English";
        lang_code = selectedLang[1] ?? "en";
      } else {
        lang = "English";
        lang_code = "en";
      }
    } else {
      lang = "English";
      lang_code = "en";
    }

    Map<dynamic, dynamic> RawData = box.get("Data_downloaded") ?? {};

    var TempU = RawData[widget.topic];
    print(TempU);

    // If no Firebase data, create quiz from English data
    if (TempU == null && Question.isNotEmpty) {
      // Use English data for quiz
      _createQuizFromEnglishData();
    } else if (TempU != null) {
      var i = 0;
      Question.forEach((element) {
        UQuestion.add([TempU[i], element]);
        i++;
      });
    }

    print(UQuestion.isNotEmpty);
    Random RandomNumber = Random();
    Randint = RandomNumber.nextInt(4);
    if (UQuestion.isNotEmpty) {
      UQuestion.shuffle();
    }
    super.initState();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _playSound(String assetPath, {bool isCorrect = true}) async {
    // Check if sound effects are enabled
    final soundEnabled = box.get('sound_effects', defaultValue: true);
    if (!soundEnabled) return;

    // Play haptic feedback first (always works)
    if (isCorrect) {
      HapticFeedback.lightImpact();
    } else {
      HapticFeedback.heavyImpact();
    }

    // Try to play bundled sound asset
    try {
      await _audioPlayer.setAsset(assetPath);
      await _audioPlayer.seek(Duration.zero);
      await _audioPlayer.play();
    } catch (e) {
      print('Sound error: $e');
    }
  }

  // Get vocabulary data from english_data.dart as fallback
  List<String> _getDataFromEnglishData(String topic) {
    final Map<String, List<String>> topicData = {
      "Basic_Words": [
        "Hello",
        "World",
        "Learn",
        "Book",
        "School",
        "Friend",
        "Family",
        "House",
        "Water",
        "Food"
      ],
      "Numbers": [
        "One",
        "Two",
        "Three",
        "Four",
        "Five",
        "Six",
        "Seven",
        "Eight",
        "Nine",
        "Ten"
      ],
      "Colors_Data": [
        "Red",
        "Blue",
        "Green",
        "Yellow",
        "Black",
        "White",
        "Orange",
        "Purple"
      ],
      "Animals_Data": [
        "Dog",
        "Cat",
        "Bird",
        "Fish",
        "Lion",
        "Elephant",
        "Horse",
        "Monkey"
      ],
      "Food_Data": [
        "Apple",
        "Bread",
        "Milk",
        "Rice",
        "Egg",
        "Chicken",
        "Vegetables"
      ],
    };
    return topicData[topic] ?? [];
  }

  void _createQuizFromEnglishData() {
    // Create quiz pairs from the English data
    // Each item: [translation, english_word]
    final Map<String, List<List<String>>> quizData = {
      "Basic_Words": [
        ["A greeting", "Hello"],
        ["The earth", "World"],
        ["To gain knowledge", "Learn"],
        ["Written pages", "Book"],
        ["Place of learning", "School"],
        ["A person you like", "Friend"],
        ["Your relatives", "Family"],
        ["Where you live", "House"],
        ["Liquid for drinking", "Water"],
        ["What you eat", "Food"]
      ],
      "Numbers": [
        ["1", "One"],
        ["2", "Two"],
        ["3", "Three"],
        ["4", "Four"],
        ["5", "Five"],
        ["6", "Six"],
        ["7", "Seven"],
        ["8", "Eight"],
        ["9", "Nine"],
        ["10", "Ten"]
      ],
      "Colors_Data": [
        ["Color of blood", "Red"],
        ["Color of sky", "Blue"],
        ["Color of grass", "Green"],
        ["Color of sun", "Yellow"],
        ["Darkest color", "Black"],
        ["Lightest color", "White"],
        ["Color of fruit", "Orange"],
        ["Royal color", "Purple"]
      ],
      "Animals_Data": [
        ["A pet animal", "Dog"],
        ["A furry pet", "Cat"],
        ["Flying animal", "Bird"],
        ["Swimming animal", "Fish"],
        ["King of jungle", "Lion"],
        ["Large land animal", "Elephant"],
        ["Riding animal", "Horse"],
        ["Clever animal", "Monkey"]
      ],
      "Food_Data": [
        ["A red fruit", "Apple"],
        ["Food made from flour", "Bread"],
        ["White drink", "Milk"],
        ["Grain food", "Rice"],
        ["Food from chickens", "Egg"],
        ["Poultry meat", "Chicken"],
        ["Healthy plants", "Vegetables"]
      ],
    };

    final data = quizData[widget.topic];
    if (data != null) {
      for (var item in data) {
        UQuestion.add(item);
      }
    }
  }

  int nextQuestion() {
    Random RandomNumber = Random();
    Randint = RandomNumber.nextInt(4);
    UQuestion.shuffle();
    return Randint;
  }

  Widget build(BuildContext context) {
    // Handle empty questions
    if (UQuestion.isEmpty) {
      return SafeArea(
        child: Scaffold(
          backgroundColor: widget.dync.primary,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.school,
                    size: 64, color: widget.dync.primaryContainer),
                SizedBox(height: 20),
                Text(
                  _t("Không có bài quiz cho chủ đề này", "No quiz available for this topic"),
                  style: TextStyle(
                    fontSize: 18,
                    color: widget.dync.onPrimary,
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(_t("Quay về", "Go Back")),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Ensure Randint is valid
    if (Randint >= UQuestion.length) {
      Randint = 0;
    }

    return SafeArea(
      child: Scaffold(
        backgroundColor: widget.dync.primary,
        body: Stack(children: [
          Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height / 17,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(Icons.arrow_back_ios_new_sharp)),
                    LinearPercentIndicator(
                      progressColor: Colors.black,
                      percent: Progress,
                      width: MediaQuery.of(context).size.width / 1.5,
                    ),
                    Icon(Icons.report)
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                        child: Text(
                      "${(UQuestion[Randint][0])} in ${lang}",
                      style: TextStyle(fontSize: 20),
                    )),
                    SizedBox(
                      width: MediaQuery.of(context).size.width / 10,
                    ),
                    GestureDetector(
                      onTap: () async {
                        flutterTts.setLanguage(trcode[lang_code].toString());

                        flutterTts.speak(UQuestion[Randint][1]);
                      },
                      child: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: widget.dync.primaryContainer,
                            borderRadius:
                                BorderRadius.all(Radius.circular(30))),
                        child: Icon(
                          Icons.audio_file,
                          color: Colors.white,
                        ),
                      ),
                    )
                  ],
                ),
                flex: 2,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      AnswerOptions(UQuestion[0][1], UQuestion[Randint][1]),
                      AnswerOptions(UQuestion[1][1], UQuestion[Randint][1]),
                      AnswerOptions(UQuestion[2][1], UQuestion[Randint][1]),
                      AnswerOptions(UQuestion[3][1], UQuestion[Randint][1]),
                    ],
                  ),
                ),
                flex: 2,
              )
            ],
          ),
          Incorrect(context),
          correct(context)
        ]),
      ),
    );
  }

  Visibility Incorrect(BuildContext context) {
    return Visibility(
      visible: Popin_incorrect,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: AnimatedContainer(
          duration: Duration(seconds: 2),
          height: MediaQuery.of(context).size.height / 4,
          width: double.infinity,
          color: Colors.red,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  _t("Sai rồi", "Incorrect"),
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  _t("Đáp án đúng", "Correct Answer"),
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  UQuestion[Randint][1],
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      Randint = nextQuestion();
                      Popin_incorrect = false;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.all(0),
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      color: Colors.white,
                    ),
                    child: Text(
                      "Hiểu rồi",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 25,
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Visibility correct(BuildContext context) {
    return Visibility(
      visible: Popin_correct,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          height: MediaQuery.of(context).size.height / 4,
          width: double.infinity,
          color: Colors.green,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  _t(" Tuyệt vời!", " Awesome!"),
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      Randint = nextQuestion();
                      Popin_correct = false;
                      if (Progress <= 0.8) {
                        Progress += 0.2;
                      } else {
                        prog.progress_update(0);
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                            builder: (context) => IndProgress(
                                  data: widget.topic,
                                  dync: widget.dync,
                                )));
                      }
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.all(0),
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      color: Colors.white,
                    ),
                    child: Text(
                      _t("TIẾP TỤC", "CONTINUE"),
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 25,
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Expanded AnswerOptions(String value, String answer) {
    return Expanded(
        child: GestureDetector(
      onTap: () async {
        if (value == answer) {
          // Play correct sound + haptic immediately
          await _playSound(_correctSound, isCorrect: true);
          // Delay showing the correct animation by 0.5 seconds for effect
          await Future.delayed(const Duration(milliseconds: 500));
          if (mounted) {
            setState(() {
              Popin_correct = true;
            });
          }
        } else {
          // Play incorrect sound + haptic immediately
          await _playSound(_incorrectSound, isCorrect: false);
          setState(() {
            Popin_incorrect = true;
          });
        }
      },
      child: Container(
        margin: EdgeInsets.all(8),
        width: double.infinity,
        decoration: BoxDecoration(
            color: widget.dync.primaryContainer,
            border: Border.all(color: widget.dync.onPrimary),
            borderRadius: BorderRadius.all(Radius.circular(20))),
        child: Center(
            child: Text(
          value,
          style: TextStyle(
              color: widget.dync.secondary,
              fontSize: 15,
              fontWeight: FontWeight.bold),
        )),
      ),
    ));
  }
}

Map<String, String> trcode = {
  "hr": "hr-HR",
  "ko": "ko-KR",
  "mr": "mr-IN",
  "ru": "ru-RU",
  "zh": "zh-TW",
  "hu": "hu-HU",
  "sw": "sw-KE",
  "th": "th-TH",
  "en": "en-US",
  "hi": "hi-IN",
  "fr": "fr-FR",
  "ja": "ja-JP",
  "ta": "ta-IN",
  "ro": "ro-RO"
};
