import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:langapp/l10n/app_translations.dart';

class listening extends StatefulWidget {
  late ColorScheme dync;
  listening({required this.dync, super.key});

  @override
  State<listening> createState() => _listeningState();
}

class _listeningState extends State<listening> {
  late Future onetimebuilder;
  String? lang;

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';
  String _t(String vi, String en) => _isVi ? vi : en;

  // Default listening content when Firebase data is not available
  List<Map<String, String>> get defaultListeningContent => [
    {"title": _t("Hội thoại cơ bản", "Basic Conversations"), "url": "https://www.youtube.com/watch?v=dQw4w9WgXcQ"},
    {"title": _t("Chào hỏi hàng ngày", "Daily Greetings"), "url": "https://www.youtube.com/watch?v=dQw4w9WgXcQ"},
    {"title": _t("Câu nói khi mua sắm", "Shopping Phrases"), "url": "https://www.youtube.com/watch?v=dQw4w9WgXcQ"},
    {"title": _t("Tiếng Anh nhà hàng", "Restaurant English"), "url": "https://www.youtube.com/watch?v=dQw4w9WgXcQ"},
    {"title": _t("Tiếng Anh du lịch", "Travel English"), "url": "https://www.youtube.com/watch?v=dQw4w9WgXcQ"},
    {"title": _t("Gọi điện công việc", "Business Calls"), "url": "https://www.youtube.com/watch?v=dQw4w9WgXcQ"},
  ];

  @override
  void initState() {
    super.initState();
    var box = Hive.box("LocalDB");
    var langData = box.get("Lang");
    var currentLang = box.get("current_lang");
    if (langData != null && currentLang != null) {
      var selectedLang = langData[currentLang.toString()]?['Selected_lang'];
      if (selectedLang != null && selectedLang.isNotEmpty) {
        lang = selectedLang[0]?.toString() ?? "English";
      }
    }
    lang ??= "English";
    
    onetimebuilder = FirebaseFirestore.instance
        .collection('DataBase')
        .doc('LISTENING')
        .get();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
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
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.headphones,
                  color: widget.dync.onPrimary,
                  size: 30,
                ),
                SizedBox(width: 10),
                Text(
                  _isVi ? "Nghe" : "Listening",
                  style: TextStyle(
                    fontWeight: FontWeight.bold, 
                    fontSize: 30,
                    color: widget.dync.onPrimary,
                  ),
                ),
              ],
            ),
            centerTitle: true,
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: FutureBuilder(
                  future: onetimebuilder,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(color: widget.dync.primaryContainer),
                            SizedBox(height: 10),
                            Text(_isVi ? "Đang tải..." : "Loading...", style: TextStyle(color: widget.dync.onPrimary)),
                          ],
                        ),
                      );
                    } else if (snapshot.hasError) {
                      // Show default content if Firebase fails
                      return _buildListeningList(defaultListeningContent);
                    } else if (snapshot.hasData && lang != null) {
                      final data = snapshot.data!.data();
                      if (data == null) {
                        return _buildListeningList(defaultListeningContent);
                      }
                      final langKey = lang!.isNotEmpty ? lang![0] : "E";
                      if (!data.containsKey(langKey)) {
                        return _buildListeningList(defaultListeningContent);
                      }
                      final langContent = data[langKey];
                      if (langContent == null || !(langContent is List)) {
                        return _buildListeningList(defaultListeningContent);
                      }
                      print(langContent);
                      
                      // Convert to proper format
                      final List<Map<String, String>> content = [];
                      for (var item in langContent) {
                        content.add({"title": "Module ${content.length + 1}", "url": item.toString()});
                      }
                      return _buildListeningList(content);
                    }
                    return _buildListeningList(defaultListeningContent);
                  },
                ),
              ),
            ],
          ),
      ),
    );
  }

  Widget _buildListeningList(List<Map<String, String>> content) {
    return ListView.builder(
        itemCount: content.length,
        itemBuilder: (context, Index) {
          return GestureDetector(
            onTap: () async {
              final url = content[Index]["url"];
              if (url != null && url.isNotEmpty) {
                Uri uri = Uri.parse(url);
                print(uri.toString());
                await launchUrl(uri);
              }
            },
            child: Container(
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: widget.dync.primaryContainer,
                  borderRadius: BorderRadius.all(
                      Radius.circular(20))),
              height:
                  MediaQuery.of(context).size.height / 12,
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.play_circle_fill,
                    color: widget.dync.primary,
                    size: 30,
                  ),
                  SizedBox(width: 10),
                  Text(
                    content[Index]["title"] ?? "Module ${Index + 1}",
                    style: TextStyle(
                        color: widget.dync.primary,
                        fontSize: 15,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          );
        });
  }
}
