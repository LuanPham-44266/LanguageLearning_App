import 'dart:async';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:langapp/ResourcePage/Resource.dart';
import 'package:langapp/chatroom/activity.dart';
import 'package:langapp/progress_brain.dart/progress.dart';
import 'package:langapp/screens/image.dart';
import 'package:langapp/screens/initallang.dart';
import 'package:langapp/screens/login_page.dart';
import 'package:langapp/utils/fire_auth.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../ResourcePage/resourcedownloading.dart';
import '../translator/translator_ui.dart';
import 'RLSW/Reading.dart';
import 'RLSW/Listening.dart';
import 'RLSW/Speaking.dart';
import 'RLSW/writing.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:path/path.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:langapp/l10n/app_translations.dart';

class ProfilePage extends StatefulWidget {
  final User user;
  final ColorScheme dync;
  final String? registeredName;

  const ProfilePage({
    required this.user,
    required this.dync,
    this.registeredName,
  });

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> with WidgetsBindingObserver {
  bool _isSendingVerification = false;
  bool _isSigningOut = false;

  late User _currentUser;
  int _index_body = 0;
  var _dphoto = null;
  bool con = false;

  String userName = "English";
  String langCode = "en";

  late Box box;
  void Function(String)? _onNameChanged;

  late Future<DocumentSnapshot> List_Data;
  List progress_list = [0, 0, 0, 0];

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';

  @override
  void initState() {
    box = Hive.box("LocalDB");
    _currentUser = widget.user;

    var langData = box.get("Lang");

    if (langData != null && langData["1"] != null) {
      var langEntry = langData["1"];
      if (langEntry != null) {
        userName = langEntry["userName"] ??
            _currentUser.displayName ??
            langEntry["Selected_lang"]?[0] ??
            widget.registeredName ??
            _t('bạn', 'user');
        langCode = langEntry["Selected_lang"]?[1] ?? "en";
      }
    } else {
      userName = widget.registeredName ?? _currentUser.displayName ?? _t('bạn', 'user');
    }

    progress prag = progress();
    progress_list = prag.progress_get();
    _currentUser = widget.user;

    CollectionReference users = FirebaseFirestore.instance.collection('user');
    firebase_storage.FirebaseStorage storage =
        firebase_storage.FirebaseStorage.instance;

    Future getFile() async {
      final destination = 'files/${widget.user.email}';
      try {
        final ref = firebase_storage.FirebaseStorage.instance
            .ref(destination)
            .child('file/');
        final value = await ref.getData();
        if (mounted) {
          setState(() {
            _dphoto = value;
            con = value != null;
          });
        }
      } catch (e) {
        print('[getFile] No avatar found for ${widget.user.email}: $e');
        if (mounted) {
          setState(() {
            _dphoto = null;
            con = false;
          });
        }
      }
    }

    getFile();

    super.initState();
  }

  String _t(String vi, String en) => _isVi ? vi : en;

  @override
  Widget build(BuildContext context) {
    List<dynamic> GridNav = [
      Reading(
        dync: widget.dync,
      ),
      listening(
        dync: widget.dync,
      ),
      Speaking(
        dync: widget.dync,
      ),
      Writing(
        dync: widget.dync,
      )
    ];

    List<String> gridHeads = [
      _t('Đọc', 'Reading'),
      _t('Nghe', 'Listening'),
      _t('Nói', 'Speaking'),
      _t('Viết', 'Writing'),
    ];

    List<String> gridDescs = [];

    return Scaffold(
        backgroundColor: widget.dync.primary,
        bottomNavigationBar: Container(
          margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
          padding: EdgeInsets.all(6),
          decoration: BoxDecoration(
              color: widget.dync.inversePrimary,
              borderRadius: BorderRadius.all(Radius.circular(20))),
          child: GNav(
            duration: Duration(milliseconds: 1000),
            tabBorderRadius: 20,
            tabMargin: EdgeInsets.all(3),
            color: widget.dync.primary,
            tabBackgroundColor: widget.dync.primary,
            activeColor: Colors.white,
            backgroundColor: widget.dync.inversePrimary,
            tabs: [
              GButton(
                icon: Icons.home,
              ),
              GButton(
                icon: Icons.translate,
              ),
              GButton(
                icon: Icons.settings,
              ),
            ],
            onTabChange: (value) {
              setState(() {
                print(box.get("Lang"));
                _index_body = value;
              });
            },
          ),
        ),
        body: Stack(
          children: [
            [
              SafeArea(
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "${_t('Xin chào', 'Hello')} ",
                                        style: TextStyle(
                                            fontSize: _isVi ? 18 : 20,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.white),
                                        textAlign: TextAlign.left,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 2),
                                      Container(
                                        child: Text(
                                          userName,
                                          style: TextStyle(
                                              fontSize: _isVi ? 36 : 45,
                                              height: 1,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white),
                                          textAlign: TextAlign.left,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Text(
                                        _t('Học tiếng Anh dành cho người mới bắt đầu', 'Learning English for beginners'),
                                        style: TextStyle(
                                            fontSize: _isVi ? 12 : 14,
                                            color: Colors.white70),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: SvgPicture.asset("assets/flag/US.svg"),
                                ),
                              ],
                            ),
                          ),
                          flex: 1,
                        ),
                        Expanded(
                          child: AlignedGridView.count(
                              crossAxisCount: 2,
                              itemCount: gridHeads.length,
                              itemBuilder: (context, Index) {
                                return GestureDetector(
                                  onTap: () {
                                    print(GridNav[Index]);

                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                GridNav[Index]));
                                  },
                                  child: Stack(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(top: 60),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(100),
                                                topRight: Radius.circular(100),
                                                bottomLeft: Radius.circular(30),
                                                bottomRight:
                                                    Radius.circular(30)),
                                            color: widget.dync.background,
                                          ),
                                          margin: EdgeInsets.all(8),
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height /
                                              5.5,
                                        ),
                                      ),
                                      Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(30)),
                                          ),
                                          margin: EdgeInsets.all(8),
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height /
                                              4,
                                          child: Column(
                                            children: [
                                              Expanded(
                                                child: Padding(
                                                  padding: const EdgeInsets.all(
                                                      8.0),
                                                  child: Image.asset(
                                                      GridIcon[Index]),
                                                ),
                                                flex: 4,
                                              ),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Center(
                                                      child: Text(
                                                        gridHeads[Index],
                                                        style: TextStyle(
                                                            color: widget
                                                                .dync.primary,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: _isVi ? 16 : 20),
                                                        textAlign: TextAlign.center,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: double.infinity,
                                                      height: 4,
                                                      child: LinearPercentIndicator(
                                                        animation: true,
                                                        lineHeight: 4,
                                                        backgroundColor: widget
                                                            .dync
                                                            .primaryContainer,
                                                        barRadius:
                                                            Radius.circular(20),
                                                        progressColor:
                                                            widget.dync.primary,
                                                        percent:
                                                            (progress_list[Index]) / 50,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          )),
                                    ],
                                  ),
                                );
                              }),
                          flex: 2,
                        )
                      ],
                    )
                  ],
                ),
              ),
              TranslatorScreen(dync: widget.dync),
              ImageUploads(
                dync: widget.dync,
                user: widget.user,
                dphoto: _dphoto,
                lang: userName,
                onNameChanged: (newName) {
                  setState(() => userName = newName);
                },
              )
            ][_index_body],
          ],
        ));
  }
}

List<String> GridIcon = [
  "assets/reading.png",
  "assets/lis.png",
  "assets/speaking.png",
  "assets/writing.png"
];

List<String> heading = [
  "Order food, describe people",
  "Introduce yourself,order food and drink",
  "Talk about countries ,ask for directions",
  "Describe belongings ,talk about neighbours"
];

class ClipPathClass extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0.0, size.height - 30);

    var firstControlPoint = Offset(size.width / 4, size.height);
    var firstPoint = Offset(size.width / 2, size.height);
    path.quadraticBezierTo(firstControlPoint.dx, firstControlPoint.dy,
        firstPoint.dx, firstPoint.dy);

    var secondControlPoint = Offset(size.width - (size.width / 4), size.height);
    var secondPoint = Offset(size.width, size.height - 30);
    path.quadraticBezierTo(secondControlPoint.dx, secondControlPoint.dy,
        secondPoint.dx, secondPoint.dy);

    path.lineTo(size.width, 0.0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
