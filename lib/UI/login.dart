import 'package:diaryapp/Model/model.dart';
import 'package:diaryapp/UI/home/home.dart';
import 'package:diaryapp/viewModel/viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final formkey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Center(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF8EC5FC), Color(0xFFE0C3FC)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),

          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: formkey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: nameController,
                    keyboardType: TextInputType.text,

                    decoration: InputDecoration(
                      // contentPadding: EdgeInsets.all(12),
                      suffixIcon: Icon(Icons.person),

                      border: OutlineInputBorder(),
                      labelText: "Enter name",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter Valid name";
                      } else {
                        return null;
                      }
                    },
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      // contentPadding: EdgeInsets.all(12),
                      suffixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(),
                      labelText: "Enter Your Email",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter Valid name";
                      } else {
                        return null;
                      }
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Checkbox(
                        value: isChecked,
                        onChanged: (value) {
                          setState(() {
                            isChecked = value!;
                          });
                        },
                        activeColor: Colors.green,
                        checkColor: Colors.white,
                      ),
                      Text("Remember Me"),
                    ],
                  ),
                  SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    onPressed: () {
                      if (formkey.currentState!.validate()) {
                        final Model model = Model(
                          name: nameController.text,
                          email: emailController.text,
                          rememberMe: isChecked,
                        );

                        final viewmodel = Provider.of<Viewmodel>(
                          context,
                          listen: false,
                        );
                        viewmodel.storuser(model);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return Home();
                            },
                          ),
                        );
                      }
                    },
                    child: Text("Login", style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
