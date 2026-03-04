
import 'package:oncash_partner/utils/common_import.dart';
import 'package:otp_autofill/otp_autofill.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  late OTPInteractor _otpInteractor;
  final _formKey = GlobalKey<FormState>();
  final _otpFocusNode = FocusNode();
  final AuthController authController = Get.find<AuthController>();
  final MPINController mpinController = Get.find<MPINController>();
  final TextEditingController otpController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      authController.startTimer();
    });
    if (Platform.isAndroid) {
      _initInteractor();
      OTPTextEditController(
        codeLength: 4,
        otpInteractor: _otpInteractor,
        onCodeReceive: (code) {
          otpController.text = code;
          if (code.length == 4) {
            authController.verifyOtp(otpController.text);
          }
        },
      ).startListenUserConsent(
            (code) {
          final exp = RegExp(r'(\d{4})');
          return exp.stringMatch(code ?? '') ?? '';
        },
      );
    }
  }

  Future<void> _initInteractor() async {
    _otpInteractor = OTPInteractor();
    final appSignature = await _otpInteractor.getAppSignature();

  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isLargeScreen = screenWidth > 600;
    final double maxContentWidth = 480.0;
    final double pinSize = isLargeScreen ? 96.0 : 64.0;
    final double pinOuterPadding = isLargeScreen ? 20.0 : 8.0;
    final double normalFontSize = isLargeScreen ? 18.0 : 16.0;
    final double pinTextSize = isLargeScreen ? 36.0 : 24.0;
    final double buttonFontSize = isLargeScreen ? 22.0 : 20.0;
    final double horizontalPadding = isLargeScreen ? 40.0 : 16.0;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthEllipticalContainer(),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 30,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: screenHeight * 0.01),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CommonText(
                              "OTP Sent to",
                              color: AppColors.greyColor,
                              fontSize: normalFontSize,
                              fontWeight: FontWeight.w500,
                            ),
                            const SizedBox(width: 6),
                            CommonText(
                              SessionStorage.phone ?? '',
                              color: AppColors.blackColor,
                              fontSize: normalFontSize,
                              fontWeight: FontWeight.w500,
                            ),
                            const SizedBox(width: 6),
                            InkWell(
                              onTap: () {
                                Get.back();
                                SessionStorage.savePhone(phone: "");
                              },
                              child: CommonText(
                                "Edit number",
                                color: AppColors.blueColor,
                                fontSize: normalFontSize,
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        PinCodeTextField(
                          appContext: context,
                          length: 4,
                          focusNode: _otpFocusNode,
                          controller: otpController,
                          keyboardType: TextInputType.number,
                          animationType: AnimationType.fade,
                          showCursor: true,
                          enableActiveFill: true,
                          cursorColor: Colors.grey[800],
                          textStyle: TextStyle(
                            fontSize: pinTextSize,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                          backgroundColor: Colors.transparent,
                          pinTheme: PinTheme(
                            shape: PinCodeFieldShape.circle,
                            borderRadius: BorderRadius.circular(20),
                            fieldHeight: pinSize,
                            fieldWidth: pinSize,
                            fieldOuterPadding: EdgeInsets.symmetric(
                              horizontal: pinOuterPadding/2,
                            ),
                            activeFillColor: Colors.white,
                            selectedFillColor: Colors.white,
                            inactiveFillColor: Colors.white,
                            borderWidth: 0,
                            activeColor: AppColors.primaryColor,
                            selectedColor: Colors.transparent,
                            inactiveColor: Colors.grey,
                            errorBorderColor: Colors.red,
                            activeBoxShadow: [
                              BoxShadow(
                                offset: const Offset(0, 8),
                                color: Colors.black.withOpacity(0.25),
                                blurRadius: 20,
                                spreadRadius: 4,
                              ),
                            ],
                            inActiveBoxShadow: [
                              BoxShadow(
                                offset: const Offset(0, 6),
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 16,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                          onChanged: (value) {},
                          onCompleted: (value) {
                            if (_formKey.currentState!.validate()) {
                              authController.verifyOtp(value);
                            }
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter OTP';
                            }
                            if (value.length != 4) {
                              return 'OTP must be 4 digits';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 40),
                        Obx(
                              () => authController.isLoading.value
                              ? Center(
                            child: AppCommonLoader(
                              loaderColor: AppColors.primaryColor,
                              loaderSize: isLargeScreen ? 40 : 30,
                            ),
                          )
                              : CommonButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                authController.verifyOtp(otpController.text);
                              }
                            },
                            elevation: 5,
                            borderRadius: 30.0,
                            color: AppColors.primaryColor,
                            text: "VERIFY & PROCEED",
                            textStyle: TextStyle(
                              fontSize: buttonFontSize,
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                        Obx(
                              () => Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              CommonText(
                                "Didn't receive the OTP ?",
                                color: AppColors.greyColor,
                                fontSize: normalFontSize,
                                fontWeight: FontWeight.w500,
                              ),
                              const SizedBox(width: 6),
                              InkWell(
                                onTap: authController.countdown.value > 0
                                    ? null
                                    : () {
                                  authController.resendOTP();
                                  otpController.clear();
                                },
                                child: CommonText(
                                  "RESEND OTP",
                                  color: authController.countdown.value > 0
                                      ? AppColors.textGrey
                                      : AppColors.lightRed,
                                  fontSize: normalFontSize,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                              if (authController.countdown.value > 0) ...[
                                const SizedBox(width: 6),
                                CommonText(
                                  "(${authController.countdown.value}s)",
                                  color: AppColors.leafGreen,
                                  fontSize: normalFontSize,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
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