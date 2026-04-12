import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:langapp/ResourcePage/Resource.dart';
import 'package:langapp/screens/login_page.dart';
import 'package:langapp/utils/fire_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:langapp/screens/profile_page.dart';

import '../ResourcePage/resourcedownloading.dart';

class RegisterLang extends StatefulWidget {
  late ColorScheme dync;
  final String? registeredName;

  RegisterLang({required this.dync, this.registeredName});

  @override
  _RegisterLang createState() => _RegisterLang();
}

class _RegisterLang extends State<RegisterLang> {
  bool _isSendingVerification = false;
  bool _isSigningOut = false;
  bool _isLoading = false;

  late User _currentUser;

  // English for Vietnamese speakers - fixed selection
  List<dynamic> selectedLang = ["English", "en", "US"];

  @override
  void initState() {
    _currentUser = FirebaseAuth.instance.currentUser!;
    super.initState();
  }

  Future<void> _startLearning() async {
    setState(() {
      _isLoading = true;
    });

    showCupertinoModalPopup(
        context: context,
        builder: (context) {
          return Container(
              height: MediaQuery.of(context).size.height,
              width: double.infinity,
              child: Center(
                child: Container(
                    height: 150,
                    width: 150,
                    child: CircularProgressIndicator.adaptive()),
              ));
        });

    ResourceBrain resourcebrain = ResourceBrain();
    await resourcebrain.addUserdetails(
        selectedLang, _currentUser.email.toString());
    await resourcebrain.initaldownloadlang(
      email: _currentUser.email,
      displayName: widget.registeredName ?? _currentUser.displayName,
    );

    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => ResourceDownloading(
            user: _currentUser,
            dync: widget.dync,
            registeredName: widget.registeredName,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: widget.dync.inversePrimary,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.only(left: 18),
              decoration: BoxDecoration(
                  color: widget.dync.primary,
                  borderRadius: BorderRadius.all(Radius.circular(30))),
              height: MediaQuery.of(context).size.height / 3,
              width: double.infinity,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Học Tiếng Anh",
                      style: TextStyle(fontSize: 32, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Không ngại khó",
                      style: TextStyle(fontSize: 18, color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height / 2,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // English card
                    GestureDetector(
                      onTap: _isLoading ? null : _startLearning,
                      child: AbsorbPointer(
                        child: Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                              color: widget.dync.primary,
                              borderRadius: BorderRadius.all(Radius.circular(20)),
                              border: Border.all(
                                  width: 3,
                                  color: Color.fromRGBO(31, 255, 134, 255))),
                          margin: EdgeInsets.symmetric(horizontal: 50, vertical: 10),
                          height: 100,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "English",
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    "For beginner",
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14),
                                  ),
                                ],
                              ),
                              Container(
                                width: 60,
                                height: 60,
                                padding: EdgeInsets.all(8),
                                child: SvgPicture.asset("assets/flag/US.svg"),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 30),
                    if (_isLoading)
                      CircularProgressIndicator.adaptive()
                    else
                      Text(
                        "Nhấn để bắt đầu học",
                        style: TextStyle(
                            color: widget.dync.primary,
                            fontSize: 16),
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
          ],
        ));
  }
}
