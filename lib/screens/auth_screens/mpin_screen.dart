import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oncash_partner/utils/common_import.dart';

class MPInScreen extends StatefulWidget {
  const MPInScreen({super.key});

  @override
  State<MPInScreen> createState() => _MPInScreenState();
}

class _MPInScreenState extends State<MPInScreen> {
  final MPINController mpinController = MPINController.to;
  final AuthController authController = AuthController.to;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  FocusNode otpFocus = FocusNode();

  final TextEditingController mpinCtrl = TextEditingController();
  final TextEditingController confirmMpinController = TextEditingController();
  final TextEditingController resetMpinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    AppSizes.init(context);

    final String? isFrom = Get.arguments as String?;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.screenWidth > 600 ? 40.0 : 20.0,
                vertical: 20.0,
              ),
              child: Form(
                key: formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CommonText(
                      isFrom == "token" ? "Enter MPIN" : "Create MPIN",
                      color: AppColors.primaryColor,
                      fontSize: AppSizes.titleFont,
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w600,
                    ),

                    SizedBox(height: AppSizes.mediumSpacing),

                    Obx(
                          () => PinCodeTextField(
                        appContext: context,
                        length: 4,
                        controller: mpinCtrl,
                        autoFocus: true,
                        focusNode: otpFocus,
                        keyboardType: TextInputType.number,
                        animationType: AnimationType.fade,
                        showCursor: true,
                        enableActiveFill: true,
                        cursorColor: Colors.grey[800],
                        textStyle: TextStyle(
                          fontSize: AppSizes.pinTextFontSize,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                        backgroundColor: Colors.transparent,
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(AppSizes.borderRadiusValue),
                          fieldHeight: AppSizes.pinBoxSize,
                          fieldWidth: AppSizes.pinBoxSize,
                          fieldOuterPadding: EdgeInsets.symmetric(
                            horizontal: AppSizes.pinOuterPadding,
                          ),
                          activeFillColor: Colors.white,
                          selectedFillColor: Colors.white,
                          inactiveFillColor: Colors.white,
                          borderWidth: 1.5,
                          activeColor: mpinController.hasError.value
                              ? Colors.red
                              : AppColors.primaryColor,
                          selectedColor: mpinController.hasError.value
                              ? Colors.red
                              : AppColors.primaryColor,
                          inactiveColor: mpinController.hasError.value
                              ? Colors.red
                              : AppColors.primaryColor,
                          errorBorderColor: Colors.red,
                          activeBoxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 8),
                              blurRadius: 20,
                              spreadRadius: 2,
                              color: Colors.black.withOpacity(0.2),
                            ),
                          ],
                          inActiveBoxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 6),
                              blurRadius: 16,
                              spreadRadius: 2,
                              color: Colors.black.withOpacity(0.15),
                            ),
                          ],
                        ),
                        onChanged: (value) {},
                        onCompleted: (value) async {
                          if (value.length == 4) {
                            mpinController.hasError.value = false;

                            if (isFrom == 'token') {
                              if (formKey.currentState!.validate()) {
                                await mpinController.verifyMPIN(value);
                              }
                            } else {
                              FocusScope.of(context).nextFocus();
                            }
                          }
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter MPIN';
                          }
                          if (value.length != 4) {
                            return 'MPIN must be 4 digits';
                          }
                          return null;
                        },
                      ),
                    ),

                    if (isFrom == "token")
                      Align(
                        alignment: Alignment.centerRight,
                        child: InkWell(
                          onTap: () {
                            Get.offNamed('/otp');
                            mpinController.isReset.value = true;
                            authController.handleLogin(SessionStorage.phone);
                          },
                          child: CommonText(
                            "Reset MPIN",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: AppSizes.isLargeScreen ? 18 : 16,
                              color: AppColors.primaryColor,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),

                    if (isFrom != "token") ...[
                      SizedBox(height: AppSizes.largeVerticalSpacing),
                      CommonText(
                        "Confirm MPIN",
                        color: AppColors.primaryColor,
                        fontSize: AppSizes.titleFont,
                        textAlign: TextAlign.center,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: AppSizes.largeVerticalSpacing),
                      PinCodeTextField(
                        appContext: context,
                        length: 4,
                        controller: confirmMpinController,
                        keyboardType: TextInputType.number,
                        animationType: AnimationType.fade,
                        showCursor: true,
                        enableActiveFill: true,
                        cursorColor: Colors.grey[800],
                        textStyle: TextStyle(
                          fontSize: AppSizes.pinTextFontSize,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                        backgroundColor: Colors.transparent,
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(AppSizes.borderRadiusValue),
                          fieldHeight: AppSizes.pinBoxSize,
                          fieldWidth: AppSizes.pinBoxSize,
                          fieldOuterPadding: EdgeInsets.symmetric(
                            horizontal: AppSizes.pinOuterPadding,
                          ),
                          activeFillColor: Colors.white,
                          selectedFillColor: Colors.white,
                          inactiveFillColor: Colors.white,
                          borderWidth: 1.5,
                          activeColor: AppColors.primaryColor,
                          selectedColor: AppColors.primaryColor,
                          inactiveColor: AppColors.primaryColor,
                          errorBorderColor: Colors.red,
                          activeBoxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 8),
                              blurRadius: 20,
                              spreadRadius: 2,
                              color: Colors.black.withOpacity(0.2),
                            ),
                          ],
                          inActiveBoxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 6),
                              blurRadius: 16,
                              spreadRadius: 2,
                              color: Colors.black.withOpacity(0.15),
                            ),
                          ],
                        ),
                        onChanged: (value) {},
                        onCompleted: (value) {
                          if (value != mpinCtrl.text) {
                            Get.snackbar(
                              "Error",
                              "MPINs do not match",
                              backgroundColor: AppColors.lightRed.withOpacity(0.7),
                            );
                            confirmMpinController.clear();
                          }
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter MPIN';
                          }
                          if (value.length != 4) {
                            return 'MPIN must be 4 digits';
                          }
                          if (value != mpinCtrl.text) {
                            return 'MPINs do not match';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: AppSizes.largeVerticalSpacing),
                    ],

                    SizedBox(height: AppSizes.smallSpacing),

                    Obx(
                          () => mpinController.isLoading.value
                          ? const AppCommonLoader(
                        loaderColor: AppColors.primaryColor,
                        loaderSize: 30,
                      )
                          : CommonButton(
                        onPressed: () async {
                          if (mpinCtrl.text.length != 4) {
                            mpinController.hasError.value = true;
                            return;
                          }

                          if (isFrom == 'token') {
                            if (formKey.currentState!.validate()) {
                              await mpinController.verifyMPIN(mpinCtrl.text);
                            }
                          } else {
                            if (formKey.currentState!.validate()) {
                              if (mpinCtrl.text == confirmMpinController.text) {
                                await mpinController.setMPIN(
                                  mpinCtrl.text,
                                  confirmMpinController.text,
                                );
                              }
                            }
                          }
                        },
                        elevation: 5,
                        borderRadius: 30.0,
                        color: AppColors.primaryColor,
                        text: "Continue",
                        textStyle: TextStyle(
                          fontSize: AppSizes.buttonFontSize,
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    SizedBox(height: AppSizes.mediumSpacing),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}