import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:langapp/learning/learning_screen.dart';
import 'package:langapp/progress_brain.dart/progress.dart';
import 'package:langapp/l10n/app_translations.dart';

class Reading extends StatefulWidget {
  late ColorScheme dync;
  Reading({required this.dync, super.key});

  @override
  State<Reading> createState() => _ReadingState();
}

class _ReadingState extends State<Reading> {
  progress prog = progress();
  late Future<List<QueryDocumentSnapshot>> _adminLessonsFuture;

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';
  String _t(String vi, String en) => _isVi ? vi : en;

  @override
  void initState() {
    super.initState();
    _adminLessonsFuture = _fetchAdminLessons();
  }

  Future<List<QueryDocumentSnapshot>> _fetchAdminLessons() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('DataBase')
        .doc('English_Data')
        .collection('Reading')
        .get();
    return snapshot.docs;
  }

  void _openAdminLesson(BuildContext context, QueryDocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final wrappedContent = [
      {
        "title": data['title'] ?? 'Lesson',
        "content": data['content'] ?? '',
      },
    ];
    Navigator.of(context).push(MaterialPageRoute(
      builder: (context) => LearningScreen(
        category: 'Admin Lesson',
        topic: data['title'] ?? 'Admin Lesson',
        dync: widget.dync,
        adminContent: wrappedContent,
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.dync.primaryContainer,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Back button and header
          Container(
            padding: EdgeInsets.all(8),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.arrow_back,
                    color: widget.dync.secondaryContainer,
                    size: 28,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
          ClipPath(
            clipper: TopheadCLipper(),
            child: Container(
              child: Center(
                child: Text(
                  _t("Đọc", "Reading"),
                  style: TextStyle(
                      color: widget.dync.secondaryContainer,
                      fontSize: 34,
                      fontWeight: FontWeight.bold),
                ),
              ),
              color: widget.dync.primary,
              height: MediaQuery.of(context).size.height / 4,
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                // Static categories
                ...categories.map((category) => _buildCategoryTile(context, category)),

                // Admin lessons section (from Firestore)
                FutureBuilder<List<QueryDocumentSnapshot>>(
                  future: _adminLessonsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Padding(
                        padding: const EdgeInsets.all(16),
                        child: Center(
                          child: CircularProgressIndicator(
                            color: widget.dync.primary,
                          ),
                        ),
                      );
                    }

                    final adminDocs = snapshot.data ?? [];
                    if (adminDocs.isEmpty) return const SizedBox.shrink();

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                          child: Row(
                            children: [
                              Icon(
                                Icons.admin_panel_settings,
                                color: widget.dync.secondaryContainer,
                                size: 20,
                              ),
                              SizedBox(width: 8),
                              Text(
                                _t('Bài học nâng cao', 'Advanced Lessons'),
                                style: TextStyle(
                                  color: widget.dync.secondaryContainer,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ...adminDocs.map((doc) {
                          final data = doc.data() as Map<String, dynamic>;
                          return _buildAdminLessonTile(context, data, doc);
                        }),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildCategoryTile(BuildContext context, String category) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => IndProgress(
            data: category,
            dync: widget.dync,
          ),
        ));
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: widget.dync.primary,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        width: double.infinity,
        height: MediaQuery.of(context).size.height / 10,
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _getCategoryIcon(category),
                color: widget.dync.secondaryContainer,
              ),
              SizedBox(width: 10),
              Flexible(
                child: Text(
                  category,
                  style: TextStyle(
                    color: widget.dync.secondaryContainer,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                  textAlign: TextAlign.center,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAdminLessonTile(BuildContext context, Map<String, dynamic> data, QueryDocumentSnapshot doc) {
    return GestureDetector(
      onTap: () => _openAdminLesson(context, doc),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: widget.dync.primary,
          borderRadius: BorderRadius.all(Radius.circular(10)),
          border: Border.all(
            color: widget.dync.secondary.withValues(alpha: 0.5),
            width: 1.5,
          ),
        ),
        width: double.infinity,
        height: MediaQuery.of(context).size.height / 10,
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.article_outlined,
                color: widget.dync.secondaryContainer,
              ),
              SizedBox(width: 10),
              Flexible(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      data['title'] ?? 'Untitled Lesson',
                      style: TextStyle(
                        color: widget.dync.secondaryContainer,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    if (data['category'] != null)
                      Text(
                        data['category'],
                        style: TextStyle(
                          color: widget.dync.secondaryContainer.withValues(alpha: 0.6),
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Icon(
                Icons.chevron_right,
                color: widget.dync.secondaryContainer,
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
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
    return true; //if new instance have different instance than old instance
    //then you must return true;
  }
}

List<String> categoriesVi = [
  "Từ vựng",
  "Cụm từ và biểu thức",
  "Ngữ pháp",
  "Đối thoại và hội thoại",
  "Hiểu biết văn hóa",
];

List<String> categoriesEn = [
  "Vocabulary",
  "Phrases and Expressions",
  "Grammar",
  "Dialogues and Conversations",
  "Cultural Insights",
];

List<String> get categories =>
    AppTranslations.currentLocale.languageCode == 'vi' ? categoriesVi : categoriesEn;
