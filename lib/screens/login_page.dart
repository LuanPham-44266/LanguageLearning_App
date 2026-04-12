import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:langapp/ResourcePage/Resource.dart';
import 'package:langapp/ResourcePage/resourcedownloading.dart';
import 'package:langapp/screens/register_page.dart';
import 'package:langapp/utils/fire_auth.dart';
import 'package:langapp/utils/validator.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:langapp/l10n/app_translations.dart';

class LoginPage extends StatefulWidget {
  late ColorScheme dync;
  LoginPage({required this.dync});
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  final _formKey = GlobalKey<FormState>();

  final _emailTextController = TextEditingController();
  final _passwordTextController = TextEditingController();

  final _focusEmail = FocusNode();
  final _focusPassword = FocusNode();

  bool _isProcessing = false;

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';

  Future<void> displayMessage(String message) async {
    await showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(message),
            ));
  }

  Future<void> _showForgotPasswordDialog(BuildContext context) async {
    final emailController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    bool isLoading = false;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: widget.dync.inversePrimary,
          title: Text(
            _isVi ? 'Đặt lại mật khẩu' : 'Reset Password',
            style: TextStyle(color: Colors.black87),
          ),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _isVi
                      ? 'Nhập địa chỉ email, chúng tôi sẽ gửi liên kết đặt lại mật khẩu.'
                      : 'Enter your email address and we\'ll send you a link to reset your password.',
                  style: TextStyle(color: Colors.black54, fontSize: 13),
                ),
                SizedBox(height: 16),
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) => Validator.validateEmail(email: value),
                  decoration: InputDecoration(
                    hintText: _isVi ? 'Email của bạn' : 'Your email',
                    hintStyle: TextStyle(color: widget.dync.primary),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: isLoading ? null : () => Navigator.pop(context),
              child: Text(_isVi ? 'Hủy' : 'Cancel', style: TextStyle(color: Colors.black54)),
            ),
            isLoading
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: widget.dync.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        setDialogState(() => isLoading = true);
                        final ok = await FireAuth.sendPasswordResetEmail(
                          email: emailController.text.trim(),
                        );
                        if (!context.mounted) return;
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              ok
                                  ? (_isVi ? 'Email đặt lại mật khẩu đã được gửi! Kiểm tra hộp thư.' : 'Password reset email sent! Check your inbox.')
                                  : (_isVi ? 'Không thể gửi email. Hãy kiểm tra địa chỉ email.' : 'Failed to send reset email. Check the email address.'),
                            ),
                            backgroundColor:
                                ok ? Colors.green : Colors.red.shade700,
                          ),
                        );
                      }
                    },
                    child: Text(_isVi ? 'Gửi' : 'Send'),
                  ),
          ],
        ),
      ),
    );
  }

  Future<FirebaseApp> _initializeFirebase() async {
    FirebaseApp firebaseApp = await Firebase.initializeApp();
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => ResourceDownloading(
            user: user,
            dync: widget.dync,
          ),
        ),
      );
    }
    return firebaseApp;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _focusEmail.unfocus();
        _focusPassword.unfocus();
      },
      child: Scaffold(
        backgroundColor: widget.dync.onPrimaryContainer,
        body: SingleChildScrollView(
          child: FutureBuilder(
            future: _initializeFirebase(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                return Padding(
                  padding: const EdgeInsets.only(left: 0, right: 0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      tophead(context),
                      SizedBox(
                        height: MediaQuery.of(context).size.height / 18,
                      ),
                      formfield(context)
                    ],
                  ),
                );
              }

              return Center(
                child: CircularProgressIndicator(),
              );
            },
          ),
        ),
      ),
    );
  }

  Form formfield(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: <Widget>[
          Container(
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: widget.dync.inversePrimary,
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.all(Radius.circular(20))),
            child: TextFormField(
              controller: _emailTextController,
              focusNode: _focusEmail,
              validator: (value) => Validator.validateEmail(
                email: value,
              ),
              decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(left: 15),
                  hintText: _isVi ? "Nhập email của bạn" : "Enter your email id",
                  hintStyle:
                      TextStyle(fontSize: 16, color: widget.dync.primary),
                  focusedBorder: InputBorder.none,
                  border: InputBorder.none),
              style: TextStyle(color: Colors.black),
            ),
          ),
          SizedBox(height: 8.0),
          Container(
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: widget.dync.inversePrimary,
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.all(Radius.circular(20))),
            child: TextFormField(
              controller: _passwordTextController,
              focusNode: _focusPassword,
              obscureText: true,
              validator: (value) => Validator.validatePassword(
                password: value,
              ),
              decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(left: 15),
                  hintStyle:
                      TextStyle(fontSize: 16, color: widget.dync.primary),
                  hintText: _isVi ? "Mật khẩu của bạn" : "Your Password",
                  focusedBorder: InputBorder.none,
                  border: InputBorder.none),
              style: TextStyle(color: Colors.black),
            ),
          ),
          SizedBox(height: 24.0),
          _isProcessing
              ? CircularProgressIndicator()
              : Row(
                  children: [
                    Expanded(child: signinbutton(context)),
                  ],
                ),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _isVi ? "Chưa có tài khoản? " : "Don't have an account? ",
                style: TextStyle(color: Colors.white)
              ),
              GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => RegisterPage(
                          dync: widget.dync,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    _isVi ? "Đăng ký" : "Register",
                    style: TextStyle(
                        color: widget.dync.tertiary,
                        fontWeight: FontWeight.w600,
                      )),
              ),
            ],
          ),
          SizedBox(
            height: 8,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _isVi ? "Quên mật khẩu? " : "Forgot password? ",
                style: TextStyle(color: Colors.white),
              ),
              GestureDetector(
                onTap: () => _showForgotPasswordDialog(context),
                child: Text(
                  _isVi ? "Đặt lại" : "Reset it",
                  style: TextStyle(
                    color: widget.dync.tertiary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 2,
          ),
          SizedBox(
            height: MediaQuery.of(context).size.height / 6,
          ),
          GestureDetector(
            onTap: () async {
              signInWithGoogle().then((value) async {
                if (value.user != null) {
                  ResourceBrain resourceBrain = ResourceBrain();

                  resourceBrain.initaldownloadlang(
                    email: value.user!.email,
                    displayName: value.user!.displayName,
                  );
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => ResourceDownloading(
                        user: value.user!,
                        dync: widget.dync,
                      ),
                    ),
                  );
                }
              });
            },
            child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                    color: widget.dync.inversePrimary,
                    borderRadius: BorderRadius.all(Radius.circular(50))),
                height: MediaQuery.of(context).size.height / 13,
                child: Image.asset('assets/Google__G__Logo.svg.png')),
          )
        ],
      ),
    );
  }

  GestureDetector signinbutton(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        _focusEmail.unfocus();
        _focusPassword.unfocus();

        if (_formKey.currentState!.validate()) {
          setState(() {
            _isProcessing = true;
          });

          User? user = await FireAuth.signInUsingEmailPassword(
            email: _emailTextController.text,
            password: _passwordTextController.text,
          );

          try {
            await FirebaseAuth.instance.signInWithEmailAndPassword(
              email: _emailTextController.text,
              password: _passwordTextController.text,
            );
          } on FirebaseAuthException catch (e) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(e.code)));
          }

          setState(() {
            _isProcessing = false;
          });

          if (user != null) {
            ResourceBrain resourceBrain = ResourceBrain();

            await resourceBrain.initaldownloadlang(
              email: user!.email,
              displayName: user.displayName,
            );
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => ResourceDownloading(
                  user: user,
                  dync: widget.dync,
                ),
              ),
            );
          }
        }
      },
      child: Container(
        height: MediaQuery.of(context).size.height / 17,
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: widget.dync.primary,
            borderRadius: BorderRadius.all(Radius.circular(20))),
        width: 100,
        child: Center(
          child: Text(
            _isVi ? 'Đăng nhập' : 'Log In',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
  @override
  Widget tophead(BuildContext context) {
    return Container(
        padding: EdgeInsets.only(left: 20),
        height: MediaQuery.of(context).size.height / 3.4,
        width: double.infinity,
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: widget.dync.primary,
          image: DecorationImage(
            scale: 1.4,
            image: AssetImage("assets/Studentbackpack.png"),
            alignment: Alignment.bottomRight,
          ),
        ),
        child: Text(
          _isVi ? "Xin chào\nChào mừng\ntrở lại" : "Hi user\nWelcome\nback",
          style: TextStyle(fontSize: 36, color: Colors.white),
        ),
      );
  }
}

// signinbutton(context),

Future<UserCredential> signInWithGoogle() async {
  final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

  final GoogleSignInAuthentication? googleAuth =
      await googleUser?.authentication;

  final credential = GoogleAuthProvider.credential(
    accessToken: googleAuth?.accessToken,
    idToken: googleAuth?.idToken,
  );

  return await FirebaseAuth.instance.signInWithCredential(credential);
}

Future<void> _showToast(BuildContext context) async {
  final scaffold = ScaffoldMessenger.of(context);
  scaffold.showSnackBar(
    SnackBar(
      content: Text(
        AppTranslations.currentLocale.languageCode == 'vi'
            ? 'Đã thêm vào yêu thích'
            : 'Added to favorite',
        style: TextStyle(color: Colors.white),
      ),
      action: SnackBarAction(
          label: 'UNDO', onPressed: scaffold.hideCurrentSnackBar),
    ),
  );
}
