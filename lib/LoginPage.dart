import 'package:firebase1/SingUp.dart';
import 'package:firebase1/appWidget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String email = " ", password = "", name = "";
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  userLogin() async {
    try {
      FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,
          content: Text(
            "Register Successfully",
            style: TextStyle(fontSize: 10.0, fontWeight: FontWeight.bold),
          ),
        ),
      );
      // Navigator.push(
      //   context,
      //   MaterialPageRoute(builder: (context) => MyHomePage(title: 'home page')),
      // );
    } on FirebaseAuthException catch (e) {
      if (e.code == "user-not-found") {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "No user found for that Email ",
              style: TextStyle(fontSize: 10, color: Colors.black),
            ),
          ),
        );
      } else if (e.code == "wrong-password") {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "Wrong password provided by user ",
              style: TextStyle(fontSize: 10, color: Colors.black),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Stack(
          children: [
            Container(
              margin: EdgeInsets.only(left: 4.5, right: 4.5),
              height: MediaQuery.of(context).size.height / 2,
              padding: EdgeInsets.only(top: 43),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Color(0xffffefbf),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(15),
                  bottomRight: Radius.circular(15),
                ),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    // borderRadius: BorderRadius.only(
                    //   topLeft: Radius.circular(50),
                    //   bottomLeft: Radius.circular(50),
                    //   topRight: Radius.circular(50),
                    //   bottomRight: Radius.circular(50),
                    // ),
                    borderRadius: BorderRadius.circular(50),
                    child: Image.asset(
                      "images/pan.png",
                      // height: MediaQuery.of(context).size.height / 4,
                      height: 150,

                      fit: BoxFit.fill,
                      // width: MediaQuery.of(context).size.width / 2,
                      width: 180,
                    ),
                  ),
                  SizedBox(height: 10),

                  Text("Food go", style: AppWidget.logoStyle()),
                ],
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.only(
                top: MediaQuery.of(context).size.height / 2.89,
                left: 20,
                right: 20,
              ),
              child: Material(
                borderRadius: BorderRadius.circular(20.0),
                elevation: 3.0,
                child: Container(
                  padding: EdgeInsets.only(left: 20.0, right: 20.0),
                  height: MediaQuery.of(context).size.height / 1.5,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.0),

                      Center(
                        child: Text(
                          "Login",
                          style: AppWidget.whiteTextfieldStyle(30),
                        ),
                      ),
                      SizedBox(height: 20.0),

                      Text("Email", style: AppWidget.simpleTextStyle()),
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xffececf8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: emailController,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Enter Email ",
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                        ),
                      ),

                      SizedBox(height: 20.0),
                      Text("Password", style: AppWidget.simpleTextStyle()),
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xffececf8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: passwordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Enter Password ",
                            prefixIcon: Icon(Icons.password_outlined),
                          ),
                        ),
                      ),
                      SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "Forgot Password?",
                            style: AppWidget.simpleTextStyle().copyWith(
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      GestureDetector(
                        onTap: () {
                          if (emailController.text != "" &&
                              passwordController.text != "") {
                            email = emailController.text;
                            password = passwordController.text;
                          }
                          userLogin();
                        },
                        child: Center(
                          child: Container(
                            height: 40,
                            width: 180,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(
                              child: Text(
                                "Login",
                                style: AppWidget.whiteTextfieldStyle(
                                  25,
                                ).copyWith(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 10.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "You don't have account?",
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(width: 5.0),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Singup(),
                                ),
                              );
                            },
                            child: Text(
                              "Singup",
                              style: AppWidget.whiteTextfieldStyle(17),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
