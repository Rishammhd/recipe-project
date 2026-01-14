import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipe_app/service/authservice/authhelper.dart';
import 'package:recipe_app/utils/emailvalidation.dart';
import 'package:recipe_app/utils/passwordvalidation.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool isvisible = true;
  final _formkey = GlobalKey<FormState>();
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmpassword = TextEditingController();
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
              // SIGNUP TEXT
              Padding(
                padding: const EdgeInsets.only(top: 160, left: 10),
                child: Text(
                  "SignUp",
                  style: GoogleFonts.poppins(
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF009688),
                  ),
                ),
              ),
              SizedBox(height: 20),
              // USERNAME
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _username,
                  validator: (value) {
                    return isvalidEmail(value ?? '');
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Enter you email",
                  ),
                ),
              ),

              SizedBox(height: 10),
              // PASSWORD
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  obscureText: isvisible,
                  validator: (value) {
                    return isValidPassword(value ?? "");
                  },
                  controller: _password,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Enter your password",
                  ),
                ),
              ),
              SizedBox(height: 10),
              // CONFIRM PASSWORD
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  obscureText: isvisible,
                  validator: (value) {
                    if (_password.text != value) {
                      return "Password doesnt match";
                    }
                  },
                  controller: _confirmpassword,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Confirm password",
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

              // SIGNUP BUTTON
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.3,
                child: Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formkey.currentState!.validate()) {
                        await AuthHelper.createaccount(
                          _username.text,
                          _password.text,
                        );
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/homescreen',
                          (route) => false,
                        );
                      }
                    },

                    child: Text(
                      "SignUp",
                      style: GoogleFonts.roboto(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),

              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Text("Already have an account?"),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/loginscreen');
                    },
                    child: Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
