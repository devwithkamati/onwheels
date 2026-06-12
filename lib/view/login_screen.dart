import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/login_controller.dart';
import '../utils/appColors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LoginController controller = Get.put(LoginController());
  // final TextEditingController mobileController = TextEditingController();
  //
  // final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SingleChildScrollView(
        child: Column(
          children: [
            /// TOP HEADER
            Container(
              height: 320,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.primary, AppColors.secondary],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(45),
                  bottomRight: Radius.circular(45),
                ),
              ),

              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 20),
                    Container(
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Image.asset("assets/icons/appstore.png"),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "OnWheels",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Premium Vehicle Services",
                      style: TextStyle(color: Colors.white70, fontSize: 15),
                    ),
                  ],
                ),
              ),
            ),

            /// LOGIN CARD
            Transform.translate(
              offset: const Offset(0, -10),

              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),

                child: Container(
                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.08),
                        blurRadius: 25,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),

                  child: Column(
                    children: [
                      const Text(
                        "Welcome Back",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.secondary,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        "Login to continue",
                        style: TextStyle(color: AppColors.textSecondary),
                      ),

                      const SizedBox(height: 30),

                      /// MOBILE FIELD
                      // buildField(
                      //   controller: mobileController,
                      //   hint: "Mobile Number",
                      //   icon: Icons.phone_android,
                      // ),
                      buildField(
                        controller: controller.mobileController,
                        hint: "Mobile Number",
                        icon: Icons.phone_android,
                      ),

                      /// PASSWORD FIELD
                      // buildField(
                      //   controller: passwordController,
                      //   hint: "Password",
                      //   icon: Icons.lock_outline,
                      //   isPassword: hidePassword,
                      //   suffix: IconButton(
                      //     onPressed: () {
                      //       setState(() {
                      //         hidePassword = !hidePassword;
                      //       });
                      //     },
                      //     icon: Icon(
                      //       hidePassword
                      //           ? Icons.visibility_off
                      //           : Icons.visibility,
                      //       color: AppColors.primary,
                      //     ),
                      //   ),
                      // ),
                      buildField(
                        controller: controller.passwordController,
                        hint: "Password",
                        icon: Icons.lock_outline,
                        isPassword: hidePassword,
                        suffix: IconButton(
                          onPressed: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                          icon: Icon(
                            hidePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: AppColors.primary,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: const Text(
                            "Forgot Password?",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      /// LOGIN BUTTON
                      // Container(
                      //   width: double.infinity,
                      //   height: 58,
                      //
                      //   decoration: BoxDecoration(
                      //     gradient: const LinearGradient(
                      //       colors: [AppColors.primary, AppColors.secondary],
                      //     ),
                      //     borderRadius: BorderRadius.circular(18),
                      //   ),
                      //
                      //   child: ElevatedButton(
                      //     onPressed: () {
                      //       // Login API
                      //       Get.to(() => const DashBoardScreen());
                      //     },
                      //
                      //     style: ElevatedButton.styleFrom(
                      //       backgroundColor: Colors.transparent,
                      //       shadowColor: Colors.transparent,
                      //     ),
                      //
                      //     child: const Row(
                      //       mainAxisAlignment: MainAxisAlignment.center,
                      //       children: [
                      //         Text(
                      //           "LOGIN",
                      //           style: TextStyle(
                      //             fontSize: 17,
                      //             fontWeight: FontWeight.bold,
                      //             color: Colors.white,
                      //             letterSpacing: 1,
                      //           ),
                      //         ),
                      //
                      //         SizedBox(width: 10),
                      //
                      //         Icon(
                      //           Icons.arrow_forward_rounded,
                      //           color: Colors.white,
                      //           size: 22,
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      Obx(
                        () => Container(
                          width: double.infinity,
                          height: 58,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppColors.primary, AppColors.secondary],
                            ),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: ElevatedButton(
                            onPressed: controller.isLoading.value
                                ? null
                                : () {
                                    controller.loginApi();
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                            ),
                            child: controller.isLoading.value
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "LOGIN",
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Icon(
                                        Icons.arrow_forward_rounded,
                                        color: Colors.white,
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
            ),
          ],
        ),
      ),
    );
  }

  Widget buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    Widget? suffix,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: TextField(
        controller: controller,
        obscureText: isPassword,

        decoration: InputDecoration(
          hintText: hint,

          prefixIcon: Icon(icon, color: AppColors.primary),

          suffixIcon: suffix,

          filled: true,
          fillColor: AppColors.background,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: AppColors.border),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: AppColors.primary, width: 2),
          ),
        ),
      ),
    );
  }
}
