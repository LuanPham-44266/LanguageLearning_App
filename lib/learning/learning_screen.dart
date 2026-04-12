import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:langapp/learning/learning.dart';
import 'package:langapp/progress_brain.dart/progress.dart';
import 'package:langapp/learning/english_data.dart';
import 'package:text_to_speech/text_to_speech.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:langapp/l10n/app_translations.dart';

// Category definitions with their topics
class LearningCategories {
  static const Map<String, List<String>> categoryTopicsVi = {
    "Từ vựng": ["Cơ bản", "Số đếm", "Màu sắc", "Động vật", "Thức ăn"],
    "Cụm từ và biểu thức": ["Chào hỏi", "Biểu thức thông dụng", "Câu hỏi", "Mua sắm", "Tại nhà hàng"],
    "Ngữ pháp": ["Hiện tại đơn", "Quá khứ đơn", "Tương lai đơn", "Hiện tại tiếp diễn", "Quá khứ tiếp diễn", "Hiện tại hoàn thành", "So sánh", "Động từ khuyết thiếu"],
    "Đối thoại và hội thoại": ["Tại quán cà phê", "Hỏi đường", "Tại bệnh viện", "Phỏng vấn xin việc", "Kết bạn", "Tại siêu thị"],
    "Hiểu biết văn hóa": ["Văn hóa Mỹ", "Văn hóa Anh", "Chào hỏi thế giới", "Phong tục ăn uống", "Văn hóa kinh doanh", "Phong tục xã hội"],
  };

  static const Map<String, List<String>> categoryTopicsEn = {
    "Vocabulary": ["Basics", "Numbers", "Colors", "Animals", "Food"],
    "Phrases and Expressions": ["Greetings", "Common Expressions", "Questions", "Shopping", "At Restaurant"],
    "Grammar": ["Present Simple", "Past Simple", "Future Simple", "Present Continuous", "Past Continuous", "Present Perfect", "Comparatives", "Modal Verbs"],
    "Dialogues and Conversations": ["At Coffee Shop", "Asking for Directions", "At the Doctor", "Job Interview", "Making Friends", "At the Supermarket"],
    "Cultural Insights": ["American Culture", "British Culture", "Greetings Around World", "Dining Etiquette", "Business Culture", "Social Customs"],
  };

  static const Map<String, IconData> categoryIcons = {
    "Vocabulary": Icons.book,
    "Phrases and Expressions": Icons.chat_bubble,
    "Grammar": Icons.school,
    "Dialogues and Conversations": Icons.people,
    "Cultural Insights": Icons.public,
    "Từ vựng": Icons.book,
    "Cụm từ và biểu thức": Icons.chat_bubble,
    "Ngữ pháp": Icons.school,
    "Đối thoại và hội thoại": Icons.people,
    "Hiểu biết văn hóa": Icons.public,
  };

  static List<String> getCategories() {
    return isVi ? categoryTopicsVi.keys.toList() : categoryTopicsEn.keys.toList();
  }

  static List<String> getTopics(String category) {
    if (isVi) {
      return categoryTopicsVi[category] ?? [];
    }
    return categoryTopicsEn[category] ?? [];
  }

  static bool get isVi => AppTranslations.currentLocale.languageCode == 'vi';
}

class IndProgress extends StatefulWidget {
  late String data;
  late ColorScheme dync;
  IndProgress({required this.dync, required this.data});
  
  @override
  State<IndProgress> createState() => _IndProgressState();
}

class _IndProgressState extends State<IndProgress> {
  progress prog = progress();
  late List<String> topics;

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';

  String _t(String vi, String en) => _isVi ? vi : en;

  @override
  void initState() {
    super.initState();
    topics = LearningCategories.getTopics(widget.data);
  }

  IconData _getIcon() {
    return LearningCategories.categoryIcons[widget.data] ?? Icons.book;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: widget.dync.secondaryContainer,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Icon(_getIcon(), color: widget.dync.secondaryContainer, size: 30),
                    ),
                    SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        widget.data,
                        style: TextStyle(
                            color: widget.dync.secondaryContainer,
                            fontSize: 28,
                            fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              height: MediaQuery.of(context).size.height / 4,
              color: widget.dync.primary,
            ),
            Expanded(
              child: AlignedGridView.count(
                  padding: EdgeInsets.all(8),
                  crossAxisCount: 2,
                  mainAxisSpacing: 2,
                  crossAxisSpacing: 2,
                  itemCount: topics.length,
                  itemBuilder: (context, Index) {
                    return GestureDetector(
                      onTap: () {
                        !(Index <= prog.progress_get()[0])
                            ? {ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(_t('Bài học này đang bị khóa', 'This lesson is locked')),
                                  backgroundColor: Colors.orange,
                                  duration: Duration(seconds: 1),
                                ),
                              )}
                            : {
                                Navigator.of(context)
                                    .pushReplacement(MaterialPageRoute(
                                        builder: (context) => LearningScreen(
                                              category: widget.data,
                                              topic: topics[Index],
                                              dync: widget.dync,
                                            )))
                              };
                      },
                      child: !(Index <= prog.progress_get()[0])
                          ? Stack(
                              children: [
                                Container(
                                  margin: EdgeInsets.all(10),
                                  height:
                                      MediaQuery.of(context).size.height / 5,
                                  decoration: BoxDecoration(
                                      color: widget.dync.primary,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(20))),
                                  child: Center(
                                    child: Padding(
                                      padding: EdgeInsets.all(10),
                                      child: Text(
                                        topics[Index],
                                        style: TextStyle(
                                            color: widget.dync.inversePrimary,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                ),
                                Opacity(
                                  opacity: 0.5,
                                  child: Container(
                                    margin: EdgeInsets.all(10),
                                    height:
                                        MediaQuery.of(context).size.height / 5,
                                    decoration: BoxDecoration(
                                        color: widget.dync.onPrimaryContainer,
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(20))),
                                    child: Padding(
                                      padding:
                                          const EdgeInsets.only(bottom: 50),
                                      child: Align(
                                          alignment: Alignment.center,
                                          child: Icon(
                                            Icons.lock,
                                            size: 25,
                                            color: widget.dync.primaryContainer,
                                          )),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Container(
                              margin: EdgeInsets.all(10),
                              height: MediaQuery.of(context).size.height / 5,
                              decoration: BoxDecoration(
                                  color: widget.dync.primaryContainer,
                                  border: Border.all(
                                      color: widget.dync.primary, width: 2),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20))),
                              child: Center(
                                child: Padding(
                                  padding: EdgeInsets.all(10),
                                  child: Text(
                                    topics[Index],
                                    style: TextStyle(
                                        color: widget.dync.secondary,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ),
                    );
                  }),
            )
          ],
        ));
  }
}

// Main Learning Screen that shows content for each topic
class LearningScreen extends StatefulWidget {
  final String category;
  final String topic;
  late ColorScheme dync;
  /// Pre-loaded content for admin lessons (bypasses static english_data.dart).
  final List<Map<String, dynamic>>? adminContent;

  LearningScreen({
    required this.category,
    required this.topic,
    required this.dync,
    this.adminContent,
  });

  @override
  State<LearningScreen> createState() => _LearningScreenState();
}

class _LearningScreenState extends State<LearningScreen> {
  late FlutterTts flutterTts;
  int _currentIndex = 0;

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';
  String _t(String vi, String en) => _isVi ? vi : en;

  @override
  void initState() {
    super.initState();
    flutterTts = FlutterTts();
    _initTts();
  }

  Future<void> _initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);
  }

  Future<void> _speak(String text) async {
    await flutterTts.speak(text);
  }

  /// Whether this screen is displaying admin-provided content.
  bool get _isAdminLesson => widget.adminContent != null;

  /// Returns admin content if available, otherwise fetches from static data.
  List<Map<String, dynamic>> _getContent() {
    if (_isAdminLesson) return widget.adminContent!;

    switch (widget.category) {
      case "Vocabulary":
        return EnglishLearningData.getVocabularyWords(widget.topic)
            .map((e) => Map<String, dynamic>.from(e)).toList();
      case "Phrases and Expressions":
        return EnglishLearningData.getPhrases(widget.topic)
            .map((e) => Map<String, dynamic>.from(e)).toList();
      case "Grammar":
        return EnglishLearningData.getGrammarRules(widget.topic)
            .map((e) => Map<String, dynamic>.from(e)).toList();
      case "Dialogues and Conversations":
        return EnglishLearningData.getDialogue(widget.topic)
            .map((e) => Map<String, dynamic>.from(e)).toList();
      case "Cultural Insights":
        return EnglishLearningData.getCultural(widget.topic)
            .map((e) => Map<String, dynamic>.from(e)).toList();
      default:
        return [];
    }
  }

  String _getTitle(Map<String, dynamic> item) {
    if (_isAdminLesson) return (item["title"] ?? '').toString();

    switch (widget.category) {
      case "Vocabulary":
        return (item["word"] ?? "").toString();
      case "Phrases and Expressions":
        return (item["phrase"] ?? "").toString();
      case "Grammar":
        return (item["rule"] ?? "").toString();
      case "Dialogues and Conversations":
        return (item["speaker"] ?? "").toString();
      case "Cultural Insights":
        return (item["topic"] ?? "").toString();
      default:
        return "";
    }
  }

  String _getSubtitle(Map<String, dynamic> item) {
    if (_isAdminLesson) return (item["content"] ?? '').toString();

    switch (widget.category) {
      case "Vocabulary":
        return (item["translation"] ?? "").toString();
      case "Phrases and Expressions":
        return (item["meaning"] ?? "").toString();
      case "Grammar":
        return (item["example"] ?? "").toString();
      case "Dialogues and Conversations":
        return (item["dialogue"] ?? "").toString();
      case "Cultural Insights":
        return (item["insight"] ?? "").toString();
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = _getContent();
    
    if (content.isEmpty) {
      return Scaffold(
        backgroundColor: widget.dync.primary,
        appBar: AppBar(
          title: Text(widget.topic),
          backgroundColor: widget.dync.primary,
        ),
        body: Center(
          child: Text(
            "Không có nội dung",
            style: TextStyle(color: widget.dync.onPrimary),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: widget.dync.primary,
      appBar: AppBar(
        backgroundColor: widget.dync.primary,
        title: Text(widget.topic),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: widget.dync.onPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.play_circle_fill, color: widget.dync.onPrimary),
            onPressed: () {
              final currentItem = content[_currentIndex];
              _speak(_getTitle(currentItem));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress indicator
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "${_currentIndex + 1} / ${content.length}",
                  style: TextStyle(
                    color: widget.dync.onPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          
          // Progress bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: LinearProgressIndicator(
              value: (_currentIndex + 1) / content.length,
              backgroundColor: widget.dync.primaryContainer,
              valueColor: AlwaysStoppedAnimation<Color>(widget.dync.secondary),
            ),
          ),
          
          // Main content card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Card(
                color: widget.dync.primaryContainer,
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Category-specific icon
                      Icon(
                        _getCategoryIcon(),
                        size: 40,
                        color: widget.dync.primary,
                      ),
                      SizedBox(height: 20),

                      // Main word/phrase
                      Flexible(
                        child: SingleChildScrollView(
                          child: Text(
                            _getTitle(content[_currentIndex]),
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: widget.dync.primary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      // Translation/meaning
                      Flexible(
                        child: SingleChildScrollView(
                          child: Text(
                            _getSubtitle(content[_currentIndex]),
                            style: TextStyle(
                              fontSize: 18,
                              color: widget.dync.onPrimaryContainer,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),

                      SizedBox(height: 30),

                      // Speak button
                      ElevatedButton.icon(
                        onPressed: () {
                          _speak(_getTitle(content[_currentIndex]));
                        },
                        icon: Icon(Icons.volume_up),
                        label: Text(_t("Nghe", "Listen")),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: widget.dync.primary,
                          foregroundColor: widget.dync.onPrimary,
                          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          // Navigation buttons
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Previous button
                ElevatedButton(
                  onPressed: _currentIndex > 0
                      ? () {
                          setState(() {
                            _currentIndex--;
                          });
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.dync.primaryContainer,
                    foregroundColor: widget.dync.primary,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                  child: Text(_t("Quay lại", "Previous")),
                ),
                
                // Quiz button (only show for Vocabulary)
                if (widget.category == "Vocabulary")
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(MaterialPageRoute(
                          builder: (context) => questionsUi(
                                topic: _getTopicKey(widget.topic),
                                dync: widget.dync,
                              )));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: widget.dync.secondary,
                      foregroundColor: widget.dync.onSecondary,
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    ),
                    child: Text(_t('Luyện tập', 'Practice')),
                  ),
                
                // Next button
                ElevatedButton(
                  onPressed: _currentIndex < content.length - 1
                      ? () {
                          setState(() {
                            _currentIndex++;
                          });
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.dync.primaryContainer,
                    foregroundColor: widget.dync.primary,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                  child: Text(_t("Tiếp theo", "Next")),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  IconData _getCategoryIcon() {
    if (_isAdminLesson) return Icons.article_outlined;

    switch (widget.category) {
      case "Vocabulary":
        return Icons.book;
      case "Phrases and Expressions":
        return Icons.chat_bubble;
      case "Grammar":
        return Icons.school;
      case "Dialogues and Conversations":
        return Icons.people;
      case "Cultural Insights":
        return Icons.public;
      default:
        return Icons.book;
    }
  }
  
  // Map topic names to database keys
  String _getTopicKey(String topic) {
    final Map<String, String> topicKeys = {
      "Basics": "Basic_Words",
      "Numbers": "Numbers",
      "Colors": "Colors_Data",
      "Animals": "Animals_Data",
      "Food": "Food_Data",
    };
    return topicKeys[topic] ?? topic;
  }
}
