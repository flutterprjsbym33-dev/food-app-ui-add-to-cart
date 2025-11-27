import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:food/Intro+auth/AuthService.dart';
import 'package:food/Intro+auth/LoginPage.dart';


class SignupPage extends StatefulWidget {
  @override
  State<SignupPage> createState() => _SignUpapage();
}

class _SignUpapage extends State<SignupPage> {
  final TextEditingController _fullName = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  void dispose() {
    _fullName.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  String message='';
  String googleError = '';
  bool isLoading = false;

  void onGoogle() async {
    try{
      setState(() {
        isLoading=true;
      });
      final user = await authServices.value.signInWithGoogle();



    }catch(e){
      final errorMsg = e.toString() ?? 'Signup failed';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMsg), backgroundColor: Colors.redAccent),
      );
    }
    finally{
      setState(() {
        isLoading=false;
      });
    }
  }

  void onSignup() async {
    try {
      setState(() {
        isLoading=true;
      });
      await authServices.value.signIn(
        email: _email.text.trim(),
        password: _password.text.trim(),
        Fullname: _fullName.text.trim(),


      );
      if(mounted)
      {
        Navigator.pop(context);
      }

      // ✅ account created – go to next screen

    } on FirebaseAuthException catch (e) {
      setState(() {
        message =e.message!;
      });

    }finally{
      setState(() {
        isLoading=false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [ Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/register.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 150),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Signup',
                          style: TextStyle(
                            color: Colors.yellow[800],
                            fontSize: 52,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 25, right: 25, top: 45),
                          child: Column(
                            children: [
                              SizedBox(height: 20),
                              textField('Full Name', _fullName, Icons.account_circle, false),
                              SizedBox(height: 22),
                              textField('Email', _email, Icons.email, false),
                              SizedBox(height: 22),
                              textField('Password', _password, Icons.lock, true),
                              SizedBox(height: 10,),
                              Text(message,style: TextStyle(color: Colors.redAccent,fontSize: 12,fontWeight: FontWeight.bold),),
                              SizedBox(height: 35),
          
                              // Divider + Label
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(child: Divider(thickness: 1.2,color: Colors.black,)),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                    child: Text(
                                      'Signup With',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(child: Divider(thickness: 1.2,color: Colors.black,)),
                                ],
                              ),
          
                              // Social Icons
                              SizedBox(height: 15),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  socialIcon('assets/images/face.png',isLoading,(){onGoogle();}),
                                  socialIcon('assets/images/ggole.png',isLoading,(){onGoogle();}),
                                ],
                              ),
          
                              SizedBox(height: 35),
          
                              // Sign In Button
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
          
                                  Spacer(),
                                  Align(
                                    alignment: Alignment.bottomRight,
                                    child: CircleAvatar(
                                      radius: 30,
                                      backgroundColor: Color(0xff4c505b),
                                      child: IconButton(onPressed: (){onSignup();}
          
          
                                          ,color: Colors.white, icon: Icon(Icons.arrow_forward)),
                                    ),
                                  ),
                                ],
                              ),
          
                              SizedBox(height: 15),
          
                              // Already Have an Account
                              Center(
                                child: TextButton(
                                  onPressed: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(builder: (context) => LoginPage()),
                                    );
                                  },
                                  child: Text(
                                    'Already Have an Account?',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
    if (isLoading)
    Container(
    color: Colors.black.withOpacity(0.5),
    child: Center(
    child: CircularProgressIndicator(
    color: Colors.yellow[800],
    ))),
        ]),
      ),
    );
  }
}

// Custom TextField Widget
Widget textField(String hintText, TextEditingController controller, IconData icon, bool isPassword) {
  return SizedBox(
    height: 45,
    child: TextField(
      obscureText: isPassword,
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 0),
        prefixIcon: Icon(icon, size: 20),
        fillColor: Colors.grey.shade100,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
  );
}

// Custom Social Icon Button
Widget socialIcon(String path,bool isLoading ,VoidCallback onTap ) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 8),
    height: 60,
    width: 60,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 2,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Image.asset(path),
        ),
      ),
    ),
  );
}
