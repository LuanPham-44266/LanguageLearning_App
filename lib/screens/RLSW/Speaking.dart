import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:langapp/learning/speakinglearning.dart';
import 'package:langapp/progress_brain.dart/progress.dart';
import 'package:langapp/l10n/app_translations.dart';

class Speaking extends StatefulWidget {
  late ColorScheme dync;
  Speaking({required this.dync, super.key});

  @override
  State<Speaking> createState() => _SpeakingState();
}

class _SpeakingState extends State<Speaking> {
  List<String> speakingcatg = [];
  late progress prog;

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';
  String _t(String vi, String en) => _isVi ? vi : en;

  List<String> get defaultCategoriesVi => [
    "Chào hỏi cơ bản",
    "Tự giới thiệu",
    "Hội thoại hàng ngày",
    "Gọi điện thoại",
    "Mua sắm",
    "Nhà hàng",
    "Du lịch",
    "Kinh doanh",
  ];

  List<String> get defaultCategoriesEn => [
    "Basic Greetings",
    "Introductions",
    "Everyday Conversations",
    "Phone Calls",
    "Shopping",
    "Restaurant",
    "Travel",
    "Business"
  ];

  @override
  void initState() {
    super.initState();
    prog = progress();
    var box = Hive.box("LocalDB");
    Map? Speaking = box.get("SPEAKING");
    if (Speaking != null && Speaking.isNotEmpty) {
      Speaking.forEach((key, value) {
        speakingcatg.add(key);
      });
    } else {
      speakingcatg = _isVi ? defaultCategoriesVi : defaultCategoriesEn;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.dync.primaryContainer,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Back button
          Container(
            padding: EdgeInsets.only(top: 40, left: 8),
            child: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: widget.dync.secondaryContainer,
                size: 28,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
          ClipPath(
            clipper: TopheadCLipper(),
            child: Container(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.mic,
                      color: widget.dync.secondaryContainer,
                      size: 40,
                    ),
                    SizedBox(height: 10),
                    Text(
                      _t("Nói", "Speaking"),
                      style: TextStyle(
                          color: widget.dync.secondaryContainer,
                          fontSize: 34,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              color: widget.dync.primary,
              height: MediaQuery.of(context).size.height / 4,
            ),
          ),
          Expanded(
            child: speakingcatg.isEmpty
                ? Center(
                    child: Text(
                      _t("Không có bài học nói nào", "No speaking lessons available"),
                      style: TextStyle(
                        color: widget.dync.secondary,
                        fontSize: 18,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: speakingcatg.length,
                    itemBuilder: (context, index) {
                      final isUnlocked = index <= prog.progress_get()[2];
                      return GestureDetector(
                        onTap: () {
                          if (isUnlocked) {
                            Navigator.of(context)
                                .pushReplacement(MaterialPageRoute(
                                    builder: (context) => SpeakingLearning(
                                          cat: speakingcatg[index],
                                          dync: widget.dync,
                                        )));
                          }
                        },
                        child: isUnlocked
                            ? Container(
                                margin: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: widget.dync.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10))),
                                width: double.infinity,
                                height: MediaQuery.of(context).size.height / 10,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.mic,
                                      color: widget.dync.secondaryContainer,
                                    ),
                                    SizedBox(width: 10),
                                    Flexible(
                                      child: Text(
                                        speakingcatg[index],
                                        style: TextStyle(
                                          color: widget.dync.secondaryContainer,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : Stack(
                                children: [
                                  Container(
                                      margin: EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                          color: widget.dync.primary,
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(10))),
                                      width: double.infinity,
                                      height:
                                          MediaQuery.of(context).size.height / 10,
                                      child: Center(
                                        child: Text(
                                          speakingcatg[index],
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: widget.dync.primaryContainer,
                                              fontSize: 18),
                                        ),
                                      )),
                                  Opacity(
                                    opacity: 0.8,
                                    child: Container(
                                        margin: EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                            color: widget.dync.primary,
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10))),
                                        width: double.infinity,
                                        height:
                                            MediaQuery.of(context).size.height / 10,
                                        child: Center(child: Icon(Icons.lock, color: widget.dync.primaryContainer))),
                                  ),
                                ],
                              ),
                      );
                    }),
          ),
        ],
      ),
    );
  }
}

class TopheadCLipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = new Path();

    path.lineTo(0.0, size.height - 40);

    path.quadraticBezierTo(
        size.width / 4, size.height - 80, size.width / 2, size.height - 40);

    path.quadraticBezierTo(size.width - (size.width / 4), size.height,
        size.width, size.height - 40);

    path.lineTo(size.width, 0.0);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return true;
  }
}
