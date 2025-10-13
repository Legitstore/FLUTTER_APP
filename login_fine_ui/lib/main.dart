import 'package:flutter/material.dart';
import 'Animation/FadeAnimation.dart';

void main() =>
    runApp(MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()));



// ?========== SHOW PASSWORD ONLY WHEN SOMETHING IS TYPED START ========== 

/// Home page widget for the login UI
// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// /// Manages UI state — including password visibility and typing
// class _HomePageState extends State<HomePage> {
//   bool _obscureText = true; // controls password visibility
//   bool _isTyping = false; // checks if user is typing
//   final TextEditingController _passwordController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();

//     // listen to text changes to show/hide the eye icon dynamically
//     _passwordController.addListener(() {
//       setState(() {
//         _isTyping = _passwordController.text.isNotEmpty;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _passwordController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         padding: const EdgeInsets.symmetric(vertical: 30),
//         width: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             colors: [
//               Colors.orange.shade900,
//               Colors.orange.shade800,
//               Colors.orange.shade400,
//             ],
//           ),
//         ),

//         /// main column layout
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 8),

//             /// top text header section
//             Padding(
//               padding: const EdgeInsets.all(20),
//               child: FadeAnimation(
//                 1,
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: const [
//                     Text("Login",
//                         style: TextStyle(color: Colors.white, fontSize: 40)),
//                     SizedBox(height: 10),
//                     Text("Welcome Back",
//                         style: TextStyle(color: Colors.white, fontSize: 20)),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 10),

//             /// white rounded container for login form
//             Expanded(
//               child: Container(
//                 decoration: const BoxDecoration(
//                   color: Colors.white,
//                   borderRadius:
//                       BorderRadius.only(topLeft: Radius.circular(60), topRight: Radius.circular(60)),
//                 ),

//                 /// content inside white container
//                 child: Padding(
//                   padding: const EdgeInsets.all(20),
//                   child: Column(
//                     children: [
//                       const SizedBox(height: 10),

//                       /// form container with shadows
//                       FadeAnimation(
//                         1.3,
//                         Container(
//                           padding: const EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(10),
//                             boxShadow: const [
//                               BoxShadow(
//                                 color: Color.fromRGBO(255, 95, 27, .3),
//                                 blurRadius: 20,
//                                 offset: Offset(0, 10),
//                               )
//                             ],
//                           ),

//                           /// email & password fields
//                           child: Column(
//                             children: [
//                               // Email field
//                               Container(
//                                 padding: const EdgeInsets.all(10),
//                                 decoration: BoxDecoration(
//                                   border: Border(
//                                       bottom: BorderSide(
//                                           color: Colors.grey.shade200)),
//                                 ),
//                                 child: const TextField(
//                                   decoration: InputDecoration(
//                                       hintText: "Email or Phone number",
//                                       hintStyle: TextStyle(color: Colors.grey),
//                                       border: InputBorder.none),
//                                 ),
//                               ),

//                               // Password field with dynamic eye icon
//                               Container(
//                                 padding: const EdgeInsets.all(10),
//                                 child: TextField(
//                                   controller: _passwordController,
//                                   obscureText: _obscureText,
//                                   decoration: InputDecoration(
//                                     hintText: "Password",
//                                     hintStyle: const TextStyle(color: Colors.grey),
//                                     border: InputBorder.none,

//                                     // show eye icon only when user types
//                                     suffixIcon: _isTyping
//                                         ? IconButton(
//                                             icon: Icon(
//                                               _obscureText
//                                                   ? Icons.visibility_off
//                                                   : Icons.visibility,
//                                               color: Colors.grey,
//                                             ),
//                                             onPressed: () {
//                                               setState(() {
//                                                 _obscureText = !_obscureText;
//                                               });
//                                             },
//                                           )
//                                         : null,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 40),
//                       FadeAnimation(1.6,
//                           const Text("Forgot Password?", style: TextStyle(color: Colors.grey))),
//                       const SizedBox(height: 40),

//                       /// login button
//                       FadeAnimation(
//                         1.9,
//                         Container(
//                           height: 50,
//                           margin: const EdgeInsets.symmetric(horizontal: 50),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(50),
//                             color: Colors.orange.shade900,
//                           ),
//                           child: const Center(
//                             child: Text("Login",
//                                 style: TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold)),
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 30),
//                       FadeAnimation(
//                         2.1,
//                         const Text("Continue with social media",
//                             style: TextStyle(color: Colors.grey)),
//                       ),
//                       const SizedBox(height: 30),

//                       /// social buttons row
//                       FadeAnimation(
//                         2.4,
//                         Row(
//                           children: [
//                             Expanded(
//                               child: Container(
//                                 height: 50,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(50),
//                                   color: Colors.blue,
//                                 ),
//                                 child: const Center(
//                                   child: Text("Facebook",
//                                       style: TextStyle(color: Colors.white)),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 30),
//                             Expanded(
//                               child: Container(
//                                 height: 50,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(50),
//                                   color: Colors.black,
//                                 ),
//                                 child: const Center(
//                                   child: Text("Github",
//                                       style: TextStyle(color: Colors.white)),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



// ?========== SHOW PASSWORD ONLY WHEN SOMETHING IS TYPED END ========== 




// !========== SHOW PASSWORD START ========== 

// 🔸 Main Home Page
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 🔹 Controllers to read input text
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // 🔹 Variable to control password visibility
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        // 🔸 Orange gradient background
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

        // 🔸 Page content (split between header and form)
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),

            // 🔹 Header section (Login text + subtitle)
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FadeAnimation(
                    1,
                    const Text(
                      "Login",
                      style: TextStyle(color: Colors.white, fontSize: 40),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FadeAnimation(
                    1.3,
                    const Text(
                      "Welcome Back",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // 🔹 White container that holds the input form
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(60),
                    topRight: Radius.circular(60),
                  ),
                ),

                // 🔹 Make scrollable to avoid overflow on small screens
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),

                      // 🔹 Input Box with email and password fields
                      FadeAnimation(
                        1.6,
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: const [
                              BoxShadow(
                                color: Color.fromRGBO(255, 95, 27, .3),
                                blurRadius: 20,
                                offset: Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // 🔸 Email input
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                        color: Colors.grey.shade200),
                                  ),
                                ),
                                child: TextField(
                                  controller: emailController,
                                  decoration: const InputDecoration(
                                    prefixIcon: Icon(Icons.email,
                                        color: Colors.orange),
                                    hintText: "Email or Phone number",
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),

                              // 🔸 Password input with visibility toggle
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                        color: Colors.grey.shade200),
                                  ),
                                ),
                                child: TextField(
                                  controller: passwordController,
                                  obscureText:
                                      !_isPasswordVisible, // Hide or show text
                                  decoration: InputDecoration(
                                    prefixIcon: const Icon(Icons.lock,
                                        color: Colors.orange),
                                    hintText: "Password",
                                    border: InputBorder.none,

                                    // 🔹 Eye icon for toggling visibility
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _isPasswordVisible
                                            ? Icons.visibility
                                            : Icons.visibility_off,
                                        color: Colors.grey,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _isPasswordVisible =
                                              !_isPasswordVisible;
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // 🔸 Forgot Password link
                      FadeAnimation(
                        1.9,
                        TextButton(
                          onPressed: () {
                            // TODO: Add forgot password navigation
                          },
                          child: const Text(
                            "Forgot Password?",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // 🔹 Login Button
                      FadeAnimation(
                        2.2,
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange.shade900,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                            ),
                            onPressed: () {
                              final email = emailController.text;
                              final password = passwordController.text;

                              // For now, print credentials in console
                              print("Email: $email");
                              print("Password: $password");
                            },
                            child: const Text(
                              "Login",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // 🔸 Social Media Login Text
                      FadeAnimation(
                        2.4,
                        const Text(
                          "Continue with social media",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // 🔹 Social Media Buttons (Facebook, GitHub)
                      FadeAnimation(
                        2.7,
                        Row(
                          children: [
                            // Facebook button
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14),
                                ),
                                onPressed: () {
                                  // TODO: Add Facebook login logic
                                },
                                child: const Text(
                                  "Facebook",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),

                            // GitHub button
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14),
                                ),
                                onPressed: () {
                                  // TODO: Add GitHub login logic
                                },
                                child: const Text(
                                  "Github",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),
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




// !========== SHOW PASSWORD END ========== 


















// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final emailController = TextEditingController();
//     final passwordController = TextEditingController();

//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             colors: [
//               Colors.orange.shade900,
//               Colors.orange.shade800,
//               Colors.orange.shade400,
//             ],
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 60),
//             Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   FadeAnimation(
//                     1,
//                     const Text(
//                       "Login",
//                       style: TextStyle(color: Colors.white, fontSize: 40),
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   FadeAnimation(
//                     1.3,
//                     const Text(
//                       "Welcome Back",
//                       style: TextStyle(color: Colors.white, fontSize: 20),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 10),

//             // White container with rounded top corners
//             Expanded(
//               child: Container(
//                 decoration: const BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(60),
//                     topRight: Radius.circular(60),
//                   ),
//                 ),
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.all(20),
//                   child: Column(
//                     children: [
//                       const SizedBox(height: 20),

//                       // Input Box
//                       FadeAnimation(
//                         1.6,
//                         Container(
//                           padding: const EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(10),
//                             boxShadow: const [
//                               BoxShadow(
//                                 color: Color.fromRGBO(255, 95, 27, .3),
//                                 blurRadius: 20,
//                                 offset: Offset(0, 10),
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             children: [
//                               Container(
//                                 padding: const EdgeInsets.all(10),
//                                 decoration: BoxDecoration(
//                                   border: Border(
//                                     bottom: BorderSide(
//                                         color: Colors.grey.shade200),
//                                   ),
//                                 ),
//                                 child: TextField(
//                                   controller: emailController,
//                                   decoration: const InputDecoration(
//                                     prefixIcon: Icon(Icons.email,
//                                         color: Colors.orange),
//                                     hintText: "Email or Phone number",
//                                     border: InputBorder.none,
//                                   ),
//                                 ),
//                               ),
//                               Container(
//                                 padding: const EdgeInsets.all(10),
//                                 decoration: BoxDecoration(
//                                   border: Border(
//                                     bottom: BorderSide(
//                                         color: Colors.grey.shade200),
//                                   ),
//                                 ),
//                                 child: TextField(
//                                   controller: passwordController,
//                                   obscureText: true,
//                                   decoration: const InputDecoration(
//                                     prefixIcon: Icon(Icons.lock,
//                                         color: Colors.orange),
//                                     hintText: "Password",
//                                     border: InputBorder.none,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 30),

//                       FadeAnimation(
//                         1.9,
//                         TextButton(
//                           onPressed: () {},
//                           child: const Text(
//                             "Forgot Password?",
//                             style: TextStyle(color: Colors.grey),
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 10),

//                       FadeAnimation(
//                         2.2,
//                         SizedBox(
//                           width: double.infinity,
//                           child: ElevatedButton(
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.orange.shade900,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(50),
//                               ),
//                               padding:
//                                   const EdgeInsets.symmetric(vertical: 14),
//                             ),
//                             onPressed: () {
//                               final email = emailController.text;
//                               final password = passwordController.text;
//                               print("Email: $email");
//                               print("Password: $password");
//                             },
//                             child: const Text(
//                               "Login",
//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 18,
//                                 color: Colors.white
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 30),

//                       FadeAnimation(
//                         2.4,
//                         const Text(
//                           "Continue with social media",
//                           style: TextStyle(color: Colors.grey),
//                         ),
//                       ),

//                       const SizedBox(height: 20),

//                       FadeAnimation(
//                         2.7,
//                         Row(
//                           children: [
//                             Expanded(
//                               child: ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.blue,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(50),
//                                   ),
//                                   padding: const EdgeInsets.symmetric(
//                                       vertical: 14),
//                                 ),
//                                 onPressed: () {},
//                                 child: const Text(
//                                   "Facebook",
//                                   style: TextStyle(color: Colors.white),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 20),
//                             Expanded(
//                               child: ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.black,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(50),
//                                   ),
//                                   padding: const EdgeInsets.symmetric(
//                                       vertical: 14),
//                                 ),
//                                 onPressed: () {},
//                                 child: const Text(
//                                   "Github",
//                                   style: TextStyle(color: Colors.white),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       const SizedBox(height: 30),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }





















// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final emailController = TextEditingController();
//     final passwordController = TextEditingController();

//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             colors: [
//               Colors.orange.shade900,
//               Colors.orange.shade800,
//               Colors.orange.shade400,
//             ],
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 60),
//             Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   Text(
//                     "Login",
//                     style: TextStyle(color: Colors.white, fontSize: 40),
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     "Welcome Back",
//                     style: TextStyle(color: Colors.white, fontSize: 20),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 10),

//             // White container with rounded top corners
//             Expanded(
//               child: Container(
//                 decoration: const BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(60),
//                     topRight: Radius.circular(60),
//                   ),
//                 ),
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.all(20),
//                   child: Column(
//                     children: [
//                       const SizedBox(height: 20),

//                       // Input Box
//                       Container(
//                         padding: const EdgeInsets.all(20),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(10),
//                           boxShadow: const [
//                             BoxShadow(
//                               color: Color.fromRGBO(255, 95, 27, .3),
//                               blurRadius: 20,
//                               offset: Offset(0, 10),
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                           children: [
//                             // Email / Phone
//                             Container(
//                               padding: const EdgeInsets.all(10),
//                               decoration: BoxDecoration(
//                                 border: Border(
//                                   bottom: BorderSide(
//                                     color: Colors.grey.shade200,
//                                   ),
//                                 ),
//                               ),
//                               child: TextField(
//                                 controller: emailController,
//                                 decoration: const InputDecoration(
//                                   prefixIcon: Icon(
//                                     Icons.email,
//                                     color: Colors.orange,
//                                   ),
//                                   hintText: "Email or Phone number",
//                                   border: InputBorder.none,
//                                 ),
//                               ),
//                             ),

//                             // Password
//                             Container(
//                               padding: const EdgeInsets.all(10),
//                               decoration: BoxDecoration(
//                                 border: Border(
//                                   bottom: BorderSide(
//                                     color: Colors.grey.shade200,
//                                   ),
//                                 ),
//                               ),
//                               child: TextField(
//                                 controller: passwordController,
//                                 obscureText: true,
//                                 decoration: const InputDecoration(
//                                   prefixIcon: Icon(
//                                     Icons.lock,
//                                     color: Colors.orange,
//                                   ),
//                                   hintText: "Password",
//                                   border: InputBorder.none,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       const SizedBox(height: 30),
//                       TextButton(
//                         onPressed: () {
//                           // TODO: Add forgot password navigation
//                         },
//                         child: const Text(
//                           "Forgot Password?",
//                           style: TextStyle(color: Colors.grey),
//                         ),
//                       ),

//                       const SizedBox(height: 10),

//                       // Login button
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.orange.shade900,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(50),
//                             ),
//                             padding: const EdgeInsets.symmetric(vertical: 14),
//                           ),
//                           onPressed: () {
//                             final email = emailController.text;
//                             final password = passwordController.text;

//                             // Just for now — print to console
//                             print("Email: $email");
//                             print("Password: $password");
//                           },
//                           child: const Text(
//                             "Login",
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 16,
//                               color: Colors.white
//                             ),
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 30),
//                       const Text(
//                         "Continue with social media",
//                         style: TextStyle(color: Colors.grey),
//                       ),
//                       const SizedBox(height: 20),

//                       // Social buttons
//                       Row(
//                         children: [
//                           Expanded(
//                             child: ElevatedButton(
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.blue,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(50),
//                                 ),
//                                 padding: const EdgeInsets.symmetric(
//                                   vertical: 14,
//                                 ),
//                               ),
//                               onPressed: () {},
//                               child: const Text(
//                                 "Facebook",
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 20),
//                           Expanded(
//                             child: ElevatedButton(
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.black,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(50),
//                                 ),
//                                 padding: const EdgeInsets.symmetric(
//                                   vertical: 14,
//                                 ),
//                               ),
//                               onPressed: () {},
//                               child: const Text(
//                                 "Github",
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 30),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }










// import 'package:flutter/material.dart';

// void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()));


// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         padding: EdgeInsets.symmetric(vertical: 30),
//         width: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             colors: [
//               Colors.orange.shade900,
//               Colors.orange.shade800,
//               Colors.orange.shade400,
//             ]
//           ),
//         ),



//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(height: 8,),
//             Padding(
//               padding: EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Login", style: TextStyle(color: Colors.white, fontSize: 40),),
//                   SizedBox(height: 10,),
//                   Text("Welcome Back", style: TextStyle(color: Colors.white, fontSize: 20),),
//                 ],
//               ),
//             ),
            

//             SizedBox(height: 10,),
//             Expanded(
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.only(topLeft: Radius.circular(60), topRight: Radius.circular(60)),
//                 ),

//                 child: Padding(
//                   padding: EdgeInsets.all(20),

//                   child: Column(
//                     children: [
//                       SizedBox(height: 10,),
//                       Container(
//                         padding: EdgeInsets.all(20),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(10),
//                           boxShadow: [BoxShadow(
//                             color: Color.fromRGBO(255, 95, 27, .3),
//                             blurRadius: 20,
//                             offset: Offset(0, 10)
//                           )]
//                         ),

//                         child: Column(
//                           children: [
//                             Container(
//                               padding: EdgeInsets.all(10),
//                               decoration: BoxDecoration(
//                                 border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
//                               ),

//                               child: TextField(
//                                 decoration: InputDecoration(
//                                   hintText: "Email or Phone number",
//                                   hintStyle: TextStyle(color: Colors.grey),
//                                   border: InputBorder.none
//                                 ),
//                               ),
//                             ),
//                              Container(
//                               padding: EdgeInsets.all(10),
//                               decoration: BoxDecoration(
//                                 border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
//                               ),

//                               child: TextField(
//                                 decoration: InputDecoration(
//                                   hintText: "Password",
//                                   hintStyle: TextStyle(color: Colors.grey),
//                                   border: InputBorder.none
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),

//                       ),


//                       SizedBox(height: 40,),
//                       Text("Forgot Password?", style: TextStyle(color: Colors.grey),),
//                       SizedBox(height: 40,),


//                       Container(
//                         height: 50,
//                         margin: EdgeInsets.symmetric(horizontal: 50),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(50),
//                           color: Colors.orange.shade900,
//                         ),

//                         child: Center(
//                           child: Text("Login", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
//                         ),
//                       ),


//                       SizedBox(height: 30,),
//                       Text("Continue with social media", style: TextStyle(color: Colors.grey),),
//                       SizedBox(height: 30,),

//                       Row(
//                         children: [
                          
//                           Expanded(
//                             child: Container(
//                               height: 50,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(50),
//                                 color: Colors.blue
//                               ),
                            
//                               child: Center(
//                                 child: Text("Facebook", style: TextStyle(color: Colors.white),),
//                               ),
//                             ),
//                           ),

//                           SizedBox(width: 30,),

//                            Expanded(
//                              child: Container(
//                               height: 50,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(50),
//                                 color: Colors.black
//                               ),
                             
                             
//                               child: Center(
//                                 child: Text("Github", style: TextStyle(color: Colors.white),),
//                               ),
//                             ),
//                            ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//           ],
//         ),
//       ),
//     );
//   }
// }



// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         padding: EdgeInsets.symmetric(vertical: 0),
//         width: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             colors: [
//               Colors.orange.shade900,
//               Colors.orange.shade800,
//               Colors.orange.shade400,
//               // Colors.yellow.shade900,
//             ],
//           ),
//         ),

//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(height: 80),
//             Padding(
//               padding: EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Login',
//                     style: TextStyle(color: Colors.white, fontSize: 40),
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     'Welcome Back',
//                     style: TextStyle(color: Colors.white, fontSize: 18),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 20),
//             Expanded(
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(60),
//                     topRight: Radius.circular(60),
//                   ),
//                 ),
//                 child: Padding(
//                   padding: EdgeInsets.all(20),
//                   child: Column(
//                     children: [
//                       SizedBox(height: 60),
//                       Container(
//                         padding: EdgeInsets.all(20),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(10),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Color.fromRGBO(225, 95, 27, .3),
//                               blurRadius: 20,
//                               offset: Offset(0, 10),
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                           children: [
//                             Container(
//                               padding: EdgeInsets.all(10),
//                               decoration: BoxDecoration(
//                                 border: Border(
//                                   bottom: BorderSide(
//                                     color: Colors.grey.shade200,
//                                   ),
//                                 ),
//                               ),
//                               child: TextField(
//                                 decoration: InputDecoration(
//                                   hintText: "Email or Phone number",
//                                   hintStyle: TextStyle(color: Colors.grey),
//                                   border: InputBorder.none,
//                                 ),
//                               ),
//                             ),
//                             Container(
//                               padding: EdgeInsets.all(10),
//                               decoration: BoxDecoration(
//                                 border: Border(
//                                   bottom: BorderSide(
//                                     color: Colors.grey.shade200,
//                                   ),
//                                 ),
//                               ),
//                               child: TextField(
//                                 decoration: InputDecoration(
//                                   hintText: "Password",
//                                   hintStyle: TextStyle(color: Colors.grey),
//                                   border: InputBorder.none,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 20),
//                       Text(
//                         'Forgot Password?',
//                         style: TextStyle(color: Colors.grey),
//                       ),
//                       SizedBox(height: 20),
//                       Container(
//                         height: 50,
//                         margin: EdgeInsets.symmetric(horizontal: 50),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(50),
//                           color: Colors.orange.shade900,
//                         ),
//                         child: Center(
//                           child: Text(
//                             "Login",
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                       // SizedBox(height: 80),
//                       SizedBox(height: 20),
//                       Text(
//                         'Continue with social media',
//                         style: TextStyle(color: Colors.grey),
//                       ),
//                       SizedBox(height: 20),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: Container(
//                               height: 50,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(50),
//                                 color: Colors.blue,
//                               ),
//                               child: Center(
//                                 child: Text(
//                                   "Facebook",
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 30),
//                           Expanded(
//                             child: Container(
//                               height: 50,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(50),
//                                 color: Colors.black,
//                               ),
//                               child: Center(
//                                 child: Text(
//                                   "Github",
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }













