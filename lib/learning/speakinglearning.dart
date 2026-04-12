import 'dart:collection';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:langapp/progress_brain.dart/progress.dart';
import 'package:langapp/screens/RLSW/Speaking.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:translator/translator.dart';
import 'package:langapp/l10n/app_translations.dart';

class SpeakingLearning extends StatefulWidget {
  late String cat;
  late ColorScheme dync;
  SpeakingLearning({required this.cat, required this.dync});

  @override
  State<SpeakingLearning> createState() => _SpeakingLearningState();
}

class _SpeakingLearningState extends State<SpeakingLearning> {
  double Progress = 0;
  List Questions = [];
  FlutterTts flutterTts = FlutterTts();
  final SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;
  bool _isListening = false;
  String _lastWords = "";
  String _statusMessage = "";
  final TextEditingController _textController = TextEditingController();

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';
  String _t(String vi, String en) => _isVi ? vi : en;

  int x = 0;
  bool islist = false;
  late String lang_code;
  late progress prog;
  late Box box;

  @override
  void initState() {
    super.initState();
    _statusMessage = _t("Nhấn vào mic để bắt đầu", "Tap the microphone to start");
    prog = progress();
    box = Hive.box("LocalDB");
    
    var langData = box.get("Lang");
    var currentLang = box.get("current_lang");
    if (langData != null && currentLang != null) {
      var selectedLang = langData[currentLang.toString()]?['Selected_lang'];
      if (selectedLang != null) {
        lang_code = selectedLang[1] ?? "en";
      } else {
        lang_code = "en";
      }
    } else {
      lang_code = "en";
    }
    
    List QuestionRawData = box.get(widget.cat) ?? [];
    Map? SpeakingData = box.get('SPEAKING');
    List QuestionRawDataUn = SpeakingData?[widget.cat] ?? [];
    
    if (QuestionRawData.isEmpty || QuestionRawDataUn.isEmpty) {
      Questions = _getDefaultQuestions(widget.cat);
    } else {
      var pos = 0;
      QuestionRawDataUn.forEach((element) {
        if (pos < QuestionRawData.length) {
          Questions.add([element, QuestionRawData[pos++]]);
        }
      });
    }
    
    if (Questions.isNotEmpty) {
      Questions.shuffle();
    }
    
    // Initialize speech recognition
    _initSpeech();
  }
  
  @override
  void dispose() {
    _speechToText.stop();
    super.dispose();
  }
  
  // Get default questions based on category
  List<List<String>> _getDefaultQuestions(String category) {
    final Map<String, List<List<String>>> categoryQuestions = {
      "Basic Greetings": [
        ["Hello!", "Hello"],
        ["Good morning!", "Good morning"],
        ["Good afternoon!", "Good afternoon"],
        ["Good evening!", "Good evening"],
        ["Good night!", "Good night"]
      ],
      "Introductions": [
        ["My name is John", "My name is John"],
        ["Nice to meet you", "Nice to meet you"],
        ["How are you?", "How are you"],
        ["I am from America", "I am from America"],
        ["I am a student", "I am a student"]
      ],
      "Everyday Conversations": [
        ["How was your day?", "How was your day"],
        ["What are you doing?", "What are you doing"],
        ["Let's meet tomorrow", "Let's meet tomorrow"],
        ["See you later", "See you later"],
        ["Have a nice day", "Have a nice day"]
      ],
      "Phone Calls": [
        ["Hello, who is this?", "Hello who is this"],
        ["Can I speak to John?", "Can I speak to John"],
        ["Please call me back", "Please call me back"],
        ["I will call you later", "I will call you later"],
        ["Thank you for calling", "Thank you for calling"]
      ],
      "Shopping": [
        ["How much is this?", "How much is this"],
        ["Do you have this in blue?", "Do you have this in blue"],
        ["Can I try this on?", "Can I try this on"],
        ["That is too expensive", "That is too expensive"],
        ["I will take it", "I will take it"]
      ],
      "Restaurant": [
        ["A table for two please", "A table for two please"],
        ["Can I see the menu?", "Can I see the menu"],
        ["I would like to order", "I would like to order"],
        ["The check please", "The check please"],
        ["It was delicious", "It was delicious"]
      ],
      "Travel": [
        ["Where is the airport?", "Where is the airport"],
        ["I need a taxi", "I need a taxi"],
        ["How do I get to the hotel?", "How do I get to the hotel"],
        ["I have a reservation", "I have a reservation"],
        ["Can you help me?", "Can you help me"]
      ],
      "Business": [
        ["Nice to meet you", "Nice to meet you"],
        ["Let me introduce myself", "Let me introduce myself"],
        ["What do you do?", "What do you do"],
        ["I work at a company", "I work at a company"],
        ["It is nice working with you", "It is nice working with you"]
      ],
    };
    
    return categoryQuestions[category] ?? [
      ["Hello", "Hello"],
      ["How are you?", "How are you"],
      ["I am learning English", "I am learning English"],
      ["Thank you", "Thank you"],
      ["Goodbye", "Goodbye"]
    ];
  }

  Future<void> _initSpeech() async {
    try {
      _speechEnabled = await _speechToText.initialize(
        onError: (error) {
          print("Speech recognition error: $error");
          setState(() {
            _speechEnabled = false;
            _isListening = false;
            _statusMessage = "Error: $error";
          });
        },
        onStatus: (status) {
          print("Speech recognition status: $status");
          if (status == "done" || status == "notListening") {
            setState(() {
              _isListening = false;
            });
          }
        },
      );
      setState(() {});
      print("Speech initialized: $_speechEnabled");
    } catch (e) {
      print("Error initializing speech: $e");
      _speechEnabled = false;
    }
  }

  void _startListening() async {
    if (!_speechEnabled) {
      _speechEnabled = await _speechToText.initialize();
      if (!_speechEnabled) {
        setState(() {
          _statusMessage = "Speech recognition not available";
        });
        return;
      }
    }
    
    _lastWords = "";
    _textController.clear();
    
    try {
      await _speechToText.listen(
        onResult: _onSpeechResult,
        listenFor: const Duration(seconds: 10),
        localeId: trcode[lang_code] ?? "en_US",
        cancelOnError: true,
        partialResults: true,
        listenMode: ListenMode.dictation,
      );
      
      setState(() {
        _isListening = true;
        _statusMessage = "Listening... Speak now!";
      });
      print("Started listening");
    } catch (e) {
      print("Error starting speech recognition: $e");
      setState(() {
        _statusMessage = "Error: $e";
      });
    }
  }

  void _stopListening() async {
    try {
      await _speechToText.stop();
      setState(() {
        _isListening = false;
        _statusMessage = "Tap the microphone to start";
      });
      print("Stopped listening");
    } catch (e) {
      print("Error stopping speech recognition: $e");
    }
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    setState(() {
      _lastWords = result.recognizedWords;
      _textController.text = _lastWords;
      
      if (result.finalResult) {
        _isListening = false;
        _checkAnswer(_lastWords);
      }
    });
  }
  
  void _checkAnswer(String spokenWords) {
    if (Questions.isEmpty || x >= Questions.length) return;
    
    String targetWord = Questions[x][1].toString().toLowerCase();
    String spoken = spokenWords.toString().toLowerCase();
    
    print("Target: $targetWord");
    print("Spoken: $spoken");
    
    // Check if the spoken words contain the target word
    bool isCorrect = spoken.contains(targetWord) || 
                     targetWord.split(' ').every((word) => spoken.contains(word));
    
    if (isCorrect) {
      print("Correct!");
      setState(() {
        _statusMessage = "Correct! Great job!";
      });
      
      Future.delayed(Duration(milliseconds: 500), () {
        setState(() {
          if (Progress == 0.8) {
            prog.progress_update(2);
            Navigator.of(context).pushReplacement(MaterialPageRoute(
                builder: (context) => Speaking(
                      dync: widget.dync,
                    )));
          }
          x += 1;
          Progress += 0.2;
          _lastWords = "";
          _textController.clear();
          _statusMessage = "Tap the microphone to start";
        });
      });
    } else {
      setState(() {
        _statusMessage = "Try again!";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Handle empty or out of bounds questions
    if (Questions.isEmpty) {
      return _buildEmptyState();
    }
    if (x >= Questions.length) {
      x = 0;
    }
    
    return SafeArea(
      child: Scaffold(
        backgroundColor: widget.dync.primary,
        body: Stack(children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Header with back button and progress
              Container(
                margin: EdgeInsets.only(top: 20),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.arrow_back_ios_new_sharp, color: widget.dync.onPrimary)),
                      LinearPercentIndicator(
                        progressColor: Colors.green,
                        percent: Progress,
                        width: MediaQuery.of(context).size.width / 1.5,
                      ),
                      Icon(Icons.report, color: widget.dync.onPrimary)
                    ],
                  ),
                ),
              ),
              
              // Question display
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: widget.dync.primaryContainer,
                    borderRadius: BorderRadius.all(Radius.circular(20))),
                margin: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      "Say this:",
                      style: TextStyle(
                          color: widget.dync.onPrimaryContainer,
                          fontSize: 16),
                    ),
                    SizedBox(height: 10),
                    Text(
                      Questions[x][0],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: widget.dync.primary),
                    ),
                    SizedBox(height: 10),
                    Text(
                      Questions[x][1],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: widget.dync.onPrimaryContainer,
                          fontSize: 16),
                    )
                  ],
                ),
              ),
              
              // Status message
              Container(
                padding: EdgeInsets.all(8),
                child: Text(
                  _statusMessage,
                  style: TextStyle(
                    fontSize: 16,
                    color: _isListening ? Colors.green : widget.dync.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              
              // Text field to show recognized speech
              Container(
                height: 100,
                margin: EdgeInsets.symmetric(horizontal: 16),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: widget.dync.primaryContainer,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: TextField(
                  readOnly: true,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, color: widget.dync.primary),
                  controller: _textController,
                  decoration: InputDecoration(
                    hintText: "Your speech will appear here",
                    hintStyle: TextStyle(color: widget.dync.onPrimaryContainer),
                    border: InputBorder.none,
                  ),
                ),
              ),
              
              // Action buttons
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Speaker button
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          if (Questions.isEmpty) return;
                          await flutterTts.setLanguage("en-US");
                          await flutterTts.setSpeechRate(0.5);
                          await flutterTts.speak(Questions[x][1]);
                        },
                        child: Container(
                          margin: EdgeInsets.all(8),
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                              color: widget.dync.primaryContainer,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(20))),
                          child: Column(
                            children: [
                              Icon(
                                Icons.volume_up,
                                color: widget.dync.primary,
                                size: 32,
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Listen",
                                style: TextStyle(
                                  color: widget.dync.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    
                    // Microphone button
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            if (_isListening) {
                              _stopListening();
                            } else {
                              _startListening();
                            }
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.all(8),
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                              color: _isListening ? Colors.red : widget.dync.secondary,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(20))),
                          child: Column(
                            children: [
                              Icon(
                                _isListening ? Icons.stop : Icons.mic,
                                color: Colors.white,
                                size: 32,
                              ),
                              SizedBox(height: 5),
                              Text(
                                _isListening ? "Stop" : "Speak",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Speech status indicator
              if (_isListening)
                Container(
                  padding: EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.mic, color: Colors.red, size: 20),
                      SizedBox(width: 5),
                      Text(
                        "Listening...",
                        style: TextStyle(color: Colors.red),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ]),
      ),
    );
  }
  
  Widget _buildEmptyState() {
    return SafeArea(
      child: Scaffold(
        backgroundColor: widget.dync.primary,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.mic_off, size: 64, color: widget.dync.onPrimary),
              SizedBox(height: 20),
              Text(
                "No questions available",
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

bool custom_compare(String ques, String ans) {
  print("compare");
  int count = 0;
  print(ques);
  bool con = false;
  for (int i = 0; i < ans.length; i++) {
    if (ques.contains(ans[i])) {
      count++;
    }
    if (count > ques.length - 4) {
      con = true;
    }
  }
  return con;
}
