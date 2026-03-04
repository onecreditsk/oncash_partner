import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:oncash_partner/utils/common_import.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController phoneNumberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    AppSizes.init(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.whiteColor,
      body: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              AuthEllipticalContainer(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSizes.screenWidth * 0.05),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: AppSizes.mediumSpacing),

                    CommonText(
                      "Sign In",
                      color: AppColors.primaryColor,
                      fontSize: AppSizes.titleFont,
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w500,
                    ),

                    SizedBox(height: AppSizes.mediumSpacing),

                    CommonTextField(
                      controller: phoneNumberController,
                      shadowColor: AppColors.greyColor.withOpacity(0.4),
                      borderRadius: 30.0,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter mobile number';
                        }
                        if (value.length != 10) {
                          return 'Mobile number must be 10 digits';
                        }
                        if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                          return 'Please enter a valid mobile number';
                        }
                        return null;
                      },
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                      elevation: 7,
                      fillColor: AppColors.whiteColor,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 12, right: 8),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '+91',
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.greyColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 12),
                            SizedBox(
                              height: 32,
                              child: VerticalDivider(
                                color: Colors.black,
                                thickness: 1.5,
                                width: 1.2,
                              ),
                            ),
                            const SizedBox(width: 8),
                          ],
                        ),
                      ),
                      hintText: "Enter Mobile no",
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      textStyle: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.greyColor,
                        height: 2,
                        letterSpacing: 1.2,
                      ),
                      keyboardType: TextInputType.phone,
                    ),

                    SizedBox(height: AppSizes.mediumSpacing),

                    CommonButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          Get.toNamed('/otp');
                          AuthController.to.handleLogin(phoneNumberController.text);
                        }
                      },
                      elevation: 5,
                      borderRadius: 30.0,
                      color: AppColors.primaryColor,
                      text: "Get OTP",
                      textStyle: TextStyle(
                        fontSize: AppSizes.buttonFont * 1.2,
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}