// lib/utils/common_export.dart
// Common barrel file - export this single file in most screens/widgets

// Flutter & Dart core
export 'package:flutter/material.dart';
export 'package:flutter/services.dart';
export 'dart:io';
export 'dart:async';

export 'package:firebase_core/firebase_core.dart';
export 'package:firebase_messaging/firebase_messaging.dart';
export 'package:flutter_local_notifications/flutter_local_notifications.dart';
export 'package:oncash_partner/screens/home_screens/notification_screen.dart';
export 'package:oncash_partner/screens/leads_screens/pick_details.dart';
export 'package:permission_handler/permission_handler.dart';
export 'package:oncash_partner/components/common_loader.dart';
export 'package:oncash_partner/components/common_no_data_found.dart';
export 'package:oncash_partner/models/cancel_lead_reason_response_model.dart';
export 'package:oncash_partner/models/all_leads_response_model.dart';



// GetX - Core & Navigation (most commonly used)
export 'package:get/get_core/src/get_main.dart';
export 'package:get/get_instance/src/extension_instance.dart';
export 'package:get/get_state_manager/src/simple/get_controllers.dart';
export 'package:get/get_navigation/src/extension_navigation.dart';
export 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
export 'package:get/get_rx/src/rx_types/rx_types.dart';

// App-specific common utilities & components
export 'package:oncash_partner/utils/colors.dart';
export 'package:oncash_partner/components/cached_network_image.dart';
export 'package:oncash_partner/components/common_button.dart';
export 'package:oncash_partner/components/common_text.dart';
export 'package:oncash_partner/components/common_textfield.dart';
export 'package:oncash_partner/components/common_appbar.dart';

// Third-party packages
export 'package:pin_code_fields/pin_code_fields.dart';
export 'package:image_picker/image_picker.dart';
export 'package:url_launcher/url_launcher_string.dart';
export 'package:connectivity_plus/connectivity_plus.dart';
export 'package:get/get_navigation/src/snackbar/snackbar.dart';
export 'package:oncash_partner/utils/network_connection.dart';
export 'package:loading_animation_widget/loading_animation_widget.dart';


// Controllers (commonly used across screens)
export 'package:oncash_partner/screens/auth_screens/auth_controllers/auth_controller.dart';
export 'package:oncash_partner/screens/home_screens/home_controllers/home_controller.dart';
export 'package:oncash_partner/screens/leads_screens/lead_controllers/lead_controller.dart';
export 'package:oncash_partner/components/leads_widgets/lead_list_item.dart';

// Main navigation & root screens (useful in main.dart and deep links)
export 'package:get/get_instance/src/bindings_interface.dart';
export 'package:get/get_navigation/src/root/get_material_app.dart';
export 'package:get/get_navigation/src/routes/get_route.dart';
export 'package:oncash_partner/screens/auth_screens/bottom_nav_bar.dart';
export 'package:oncash_partner/screens/auth_screens/login.dart';

// Home module screens
export 'package:oncash_partner/screens/home_screens/home_screen.dart';
export 'package:oncash_partner/screens/executive_screens/add_executive.dart';
export 'package:oncash_partner/screens/executive_screens/executive_list.dart';

// Leads module screens
export 'package:oncash_partner/screens/leads_screens/leads_screen.dart';
export 'package:oncash_partner/screens/leads_screens/leads_detail_view.dart';


//
export 'package:oncash_partner/screens/profile_screens/profile_controller/profile_controller.dart';
export 'package:get/get_utils/src/get_utils/get_utils.dart';
export 'package:oncash_partner/screens/executive_screens/executive_controller/executive_controller.dart';


//API Call
export 'dart:convert';
export 'package:oncash_partner/api_service/api_url.dart';
export 'package:http/http.dart';
export 'package:get_storage/get_storage.dart';
export 'package:oncash_partner/api_service/status_code_handler.dart';
export 'package:oncash_partner/api_service/api_service.dart';

// export 'package:firebase_core/firebase_core.dart';
// export 'package:firebase_messaging/firebase_messaging.dart';
export 'package:oncash_partner/screens/auth_screens/mpin_screen.dart';
export 'package:oncash_partner/screens/executive_screens/executive_edit.dart';
export 'package:oncash_partner/screens/home_screens/history_screens/history_list.dart';
export 'package:oncash_partner/screens/leads_screens/cancel_lead.dart';
export 'package:oncash_partner/screens/leads_screens/pick_leads_screen.dart';
export 'package:oncash_partner/screens/profile_screens/edit_profile.dart';
export 'package:oncash_partner/screens/profile_screens/profile_screen.dart';
export 'package:oncash_partner/screens/profile_screens/support.dart';
export 'package:oncash_partner/splash_screen.dart';
export 'package:url_launcher/url_launcher.dart';
export 'package:curved_navigation_bar/curved_navigation_bar.dart';
export 'package:oncash_partner/screens/profile_screens/profile_menu.dart';
export 'package:oncash_partner/utils/common_controller.dart';
export 'package:lottie/lottie.dart';
export 'package:oncash_partner/components/auth_elliptical_container.dart';
export 'package:package_info_plus/package_info_plus.dart';
export 'package:oncash_partner/utils/common_controller.dart';
