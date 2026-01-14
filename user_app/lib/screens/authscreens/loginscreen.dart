import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipe_app/service/authservice/authhelper.dart';
import 'package:recipe_app/utils/emailvalidation.dart';
import 'package:recipe_app/utils/message.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isvisible = true;
  final _formkey = GlobalKey<FormState>();
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Form(
          key: _formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // LOGIN TEXT
              Padding(
                padding: const EdgeInsets.only(top: 160, left: 10),
                child: Text(
                  "Login",
                  style: GoogleFonts.poppins(
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF009688),
                  ),
                ),
              ),
              SizedBox(height: 20),
              // Username
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _username,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Email required";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Email",
                  ),
                ),
              ),

              SizedBox(height: 10),
              // PASSWORD
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _password,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password required';
                    }
                    return null;
                  },
                  obscureText: isvisible,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Password",
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isvisible = !isvisible;
                        });
                      },
                      icon: Icon(
                        isvisible ? Icons.visibility_off : Icons.visibility,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              // LOGIN BUTTON
              Center(
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.5,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formkey.currentState!.validate()) {
                        String result = await AuthHelper.loginaccount(
                          _username.text.trim(),
                          _password.text.trim(),
                        );
                        if (result == 'login successful') {
                          Message().showmessage(
                            message: "Successfully logged in",
                          );
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/homescreen',
                            (route) => false,
                          );
                        } else {
                          Message().showmessage(message: result);
                        }
                      }
                    },

                    child: Text(
                      "Login",
                      style: GoogleFonts.roboto(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Didn't have an account?"),

                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/signupscreen');
                    },
                    child: Text(
                      "SignUp",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              Center(
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size(0, 0),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text("Forgot password"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
