import 'package:flutter/material.dart';

void main() =>
    runApp(MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()));

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 🔹 Controllers to read input text
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // 🔹 State variables to control password visibility and icon display
  bool _obscureText = true; // true means password is hidden
  bool _showEyeIcon = false; // controls if the eye icon is visible


  @override
  void initState() {
    super.initState();

    // 🔹 Listen for typing in password field to show/hide the eye icon
    passwordController.addListener(() {
      setState(() {
        _showEyeIcon = passwordController.text.isNotEmpty;
      });
    });
  }

   @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: double.infinity,
        padding: EdgeInsets.only(top: 30),
        

        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            colors: [
              Colors.orange.shade900,
              Colors.orange.shade800,
              Colors.orange.shade400,
            ],
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 80),


            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Login",
                    style: TextStyle(color: Colors.white, fontSize: 40),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Welcome Back",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(60),
                    topRight: Radius.circular(60),
                  ),
                ),

                child: SingleChildScrollView(
                  padding:  EdgeInsets.all(30),

                  child: Column(
                    children: [
                      SizedBox(height: 60),
                      Container(
                        padding: EdgeInsets.all(20),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Color.fromRGBO(255, 95, 27, .3),
                              blurRadius: 20,
                              offset: Offset(0, 20),
                            ),
                          ],
                        ),

                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),

                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: Colors.grey.shade200,
                                  ),
                                ),
                              ),

                              child: TextField(
                                controller: emailController,
                                decoration: InputDecoration(
                                  hintText: "Email or Phone number",
                                  hintStyle: TextStyle(color: Colors.blueGrey),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),

                            Container(
                              padding: EdgeInsets.all(10),

                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: Colors.grey.shade200,
                                  ),
                                ),
                              ),

                              child: TextField(
                                controller: passwordController,
                                obscureText: _obscureText,
                                decoration: InputDecoration(
                                  hintText: "Password",
                                  hintStyle: TextStyle(color: Colors.blueGrey),
                                  border: InputBorder.none,


                                  // 🔹 Show icon only if user typed something
                                  suffixIcon: _showEyeIcon ? IconButton(
                                    icon: Icon(
                                      _obscureText 
                                      ? Icons.visibility_off
                                      : Icons.visibility,

                                      color: Colors.grey,
                                      
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _obscureText = ! _obscureText;
                                      });
                                    },
                                  )
                                :null,

                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 40),
                      TextButton(
                        onPressed: () {
                          print('You clicked me');
                        },

                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),

                      SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        height: 50,

                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 50),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange.shade900,
                              foregroundColor: Colors.white,
                              
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                            ),
                            onPressed: () {
                              print('Login button pressed');
                            },
                            child: Text('Login', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,),),
                          ),
                        ),
                      ),



                      SizedBox(height: 30),
                      Text('Continue with social media'),
                      SizedBox(height: 30),

                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 50,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () {},
                                child: Text('Facebook', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,),),
                              ),
                            ),
                          ),


                          SizedBox(width: 30,),
                          Expanded(
                            child: SizedBox(
                              height: 50,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () {},
                                child: Text('Github', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,),),
                              ),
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











