import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oncash_partner/utils/common_import.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      Get.snackbar('Error', 'Could not launch $url', backgroundColor: AppColors.errorRed);
    }
  }

  @override
  Widget build(BuildContext context) {
    AppSizes.init(context);

    Widget _buildContactCard({
      required IconData icon,
      required String title,
      required String subtitle,
      required Color color,
      required VoidCallback onTap,
    }) {
      return Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: EdgeInsets.all(AppSizes.cardPadding),
            child: Row(
              children: [
                CircleAvatar(
                  radius: AppSizes.contactAvatarRadius,
                  backgroundColor: color.withOpacity(0.15),
                  child: Icon(icon, color: color, size: AppSizes.contactIconSize),
                ),
                SizedBox(width: AppSizes.cardPadding),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: AppSizes.contactTitleFontSize,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: AppSizes.contactSubtitleFontSize,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: Colors.grey, size: AppSizes.arrowIconSize),
              ],
            ),
          ),
        ),
      );
    }

    Widget _buildFaqCard({required String question, required String answer}) {
      return Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(
            horizontal: AppSizes.cardPadding,
            vertical: AppSizes.verticalItemSpacing,
          ),
          childrenPadding: EdgeInsets.symmetric(
            horizontal: AppSizes.cardPadding,
            vertical: AppSizes.verticalItemSpacing,
          ).copyWith(bottom: AppSizes.cardPadding),
          backgroundColor: Colors.white,
          collapsedBackgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            question,
            style: TextStyle(
              fontSize: AppSizes.faqQuestionFontSize,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          children: [
            Text(
              answer,
              style: TextStyle(
                fontSize: AppSizes.faqAnswerFontSize,
                color: Colors.grey[800],
                height: 1.5,
              ),
            ),
          ],
        ),
      );
    }

    return Obx(
          () => Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: CommonAppBar(
          showBackButton: true,
          title: "Support",
          showNotificationWithDot: true,
        ),
        body: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.mainHorizontalPadding,
              vertical: AppSizes.verticalSectionSpacing / 2,
            ),
            child: Center(
              child: SizedBox(
                width: AppSizes.contentWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Text(
                      "How can we help you?",
                      style: TextStyle(
                        fontSize: AppSizes.headerFontSize / 1.2,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: AppSizes.verticalItemSpacing / 2),
                    Text(
                      "Get in touch with us for any queries or issues.",
                      style: TextStyle(
                        fontSize: AppSizes.subHeaderFontSize,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(height: AppSizes.verticalSectionSpacing),

                    // Contact Us Section
                    Text(
                      "Contact Us",
                      style: TextStyle(
                        fontSize: AppSizes.sectionTitleFontSize,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkGreenColor,
                      ),
                    ),
                    SizedBox(height: AppSizes.verticalItemSpacing),

                    _buildContactCard(
                      icon: Icons.phone,
                      title: "Call Us",
                      subtitle: "+91 ${ProfileController.to.companyPhone.value}",
                      color: Colors.blue,
                      onTap: () => _launchUrl('tel:+91${ProfileController.to.companyPhone.value}'),
                    ),
                    SizedBox(height: AppSizes.verticalItemSpacing),

                    _buildContactCard(
                      icon: Icons.email,
                      title: "Email Us",
                      subtitle: ProfileController.to.email.value,
                      color: Colors.orange,
                      onTap: () => _launchUrl('mailto:support@oncash.in?subject=Support%20Request'),
                    ),
                    SizedBox(height: AppSizes.verticalItemSpacing),

                    _buildContactCard(
                      icon: Icons.chat,
                      title: "WhatsApp",
                      subtitle: "+91 ${ProfileController.to.wtsapp.value}",
                      color: Colors.green,
                      onTap: () => _launchUrl('https://wa.me/91${ProfileController.to.wtsapp.value}?text=Hello%20OnCash%20Support'),
                    ),
                    SizedBox(height: AppSizes.verticalSectionSpacing),

                    // FAQ Section
                    Text(
                      "Frequently Asked Questions",
                      style: TextStyle(
                        fontSize: AppSizes.sectionTitleFontSize,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkGreenColor,
                      ),
                    ),
                    SizedBox(height: AppSizes.verticalItemSpacing),

                    _buildFaqCard(
                      question: "How do I update my shop details?",
                      answer:
                      "Go to Profile → Edit Profile. You can update shop name, location, contact, email, business hours, and services. Changes to email or phone require OTP verification.",
                    ),
                    SizedBox(height: AppSizes.verticalItemSpacing),

                    _buildFaqCard(
                      question: "What should I do if I forgot my password?",
                      answer:
                      "On the login screen, tap 'Forgot Password?' and enter your registered mobile number or email. You'll receive an OTP to reset your password.",
                    ),
                    SizedBox(height: AppSizes.verticalItemSpacing),

                    _buildFaqCard(
                      question: "Can I add multiple executives to my shop?",
                      answer:
                      "Yes! Go to Profile → Executives to add and manage team members who can process transactions on your behalf.",
                    ),
                    SizedBox(height: AppSizes.verticalItemSpacing),

                    _buildFaqCard(
                      question: "How do I change my profile picture?",
                      answer:
                      "In Edit Profile, tap the camera icon on your profile picture to select a new image from your gallery.",
                    ),

                    SizedBox(height: AppSizes.largeVerticalSpacing),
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