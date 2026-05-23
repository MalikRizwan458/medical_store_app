import 'package:firebase1/LoginPage.dart';
import 'package:firebase1/Sharedpreference.dart';
import 'package:firebase1/appWidget.dart';
import 'package:firebase1/database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:random_string/random_string.dart';

class Singup extends StatefulWidget {
  const Singup({super.key});

  @override
  State<Singup> createState() => _SingupState();
}

class _SingupState extends State<Singup> {
  String email = " ", passwords = " ", name = " ";
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  registration() async {
    // ignore: unnecessary_null_comparison
    // if (passwords != null &&
    //     nameController.text != "" &&
    //     emailController.text != " ") {
    //   try {
    if (name.isNotEmpty && email.isNotEmpty && passwords.isNotEmpty) {
      try {
        // ignore: unused_local_variable
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: passwords);

        String Id = randomAlphaNumeric(10);
        Map<String, dynamic> userInfoMap = {
          "Name: ": nameController.text,
          "Email": emailController.text,
          "Id": Id,
        };
        await SharedprefrenceHelper().SavedUserEmail(email);
        await SharedprefrenceHelper().SavedUserName(nameController.text);
        await DatabaseMethods().addUserDetials(userInfoMap, Id);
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
        //   MaterialPageRoute(builder: (context) => MyHomePage(title: 'hello')),
        // );
      } on FirebaseAuthException catch (e) {
        if (e.code == "weak-password") {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.yellow,
              content: Text(
                "Password provided is so weak",
                style: TextStyle(fontSize: 10.0),
              ),
            ),
          );
        } else if (e.code == "email-already-in-use") {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.orangeAccent,
              content: Text(
                "Email already exists",
                style: TextStyle(fontSize: 10.0),
              ),
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Container(
          // that design use stack to overlape widgets
          child: Stack(
            children: [
              Container(
                margin: EdgeInsets.only(left: 4.5, right: 4.5),
                height: MediaQuery.of(context).size.height / 2.4,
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
                    height: MediaQuery.of(context).size.height / 1.4,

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
                            "Sing Up",
                            style: AppWidget.whiteTextfieldStyle(30),
                          ),
                        ),
                        SizedBox(height: 20.0),
                        Text("Name", style: AppWidget.simpleTextStyle()),
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xffececf8),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: TextField(
                            controller: nameController,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Enter Name ",
                              prefixIcon: Icon(Icons.person_2_outlined),
                            ),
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
                        SizedBox(height: 20),
                        GestureDetector(
                          onTap: () {
                            if (nameController.text != "" &&
                                emailController.text != " " &&
                                passwordController.text != " ") {
                              setState(() {
                                name = nameController.text;
                                email = emailController.text;
                                passwords = passwordController.text;
                              });
                            }
                            registration();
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
                                  "Singup",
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
                              "You have Already Singup?",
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
                                    builder: (context) => LoginPage(),
                                  ),
                                );
                              },
                              child: Text(
                                "Login",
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
      ),
    );
  }
}
