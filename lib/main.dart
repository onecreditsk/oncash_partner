import 'package:oncash_partner/screens/auth_screens/otp_screen.dart';
import 'package:oncash_partner/utils/common_import.dart';
import 'firebase_options.dart';

@pragma('vm:entry-point')

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  debugPrint("Handling a background message: ${message.messageId}");
  if (message.data['type'] == 'force_logout') {
    await _performForceLogout();
  }
}

Future<void> _performForceLogout() async {
  await SessionStorage.clearAll();
  final box = GetStorage('persistent_auth_box');
  Get.offAllNamed('/login');
  await box.erase();
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  await GetStorage.init('persistent_auth_box');

  if (Platform.isAndroid) {
    final status = await Permission.notification.status;
    if (status.isDenied) {
      await Permission.notification.request();
    }
  }
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Init local notifications
  await _initLocalNotifications();

  runApp(const MyApp());

  // Unified FCM init (Android + iOS)
  WidgetsBinding.instance.addPostFrameCallback((_) {
    _initUnifiedFCM();
  });
}

Future<void> _initLocalNotifications() async {
  const AndroidInitializationSettings androidInit =
  AndroidInitializationSettings('@mipmap/ic_launcher');

  const DarwinInitializationSettings iosInit = DarwinInitializationSettings(
    requestAlertPermission: false,
    requestBadgePermission: false,
    requestSoundPermission: false,
  );

  const InitializationSettings initSettings =
  InitializationSettings(android: androidInit, iOS: iosInit);

  await flutterLocalNotificationsPlugin.initialize(
    initSettings,
    onDidReceiveNotificationResponse: (NotificationResponse response) {
      debugPrint('Notification tapped: ${response.payload}');
    },
  );

  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'Used for important notifications',
    importance: Importance.max,
    playSound: true,
  );

  final androidPlugin = flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>();
  await androidPlugin?.createNotificationChannel(channel);
}

Future<void> _initUnifiedFCM() async {
  try {
    debugPrint('🔥 Unified FCM init');
    final settings = await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    debugPrint('🔐 Permission status: ${settings.authorizationStatus}');
    if (settings.authorizationStatus != AuthorizationStatus.authorized &&
        settings.authorizationStatus != AuthorizationStatus.provisional) {
      debugPrint('🚫 Notifications not authorized');
      return;
    }

    // iOS foreground presentation
    if (Platform.isIOS) {
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
    }

    // Token refresh
    FirebaseMessaging.instance.onTokenRefresh.listen((token) async {
      debugPrint('🔄 FCM Token refreshed');
      await _storeAndSendToken(token);
    });

    // Initial token
    final token = await FirebaseMessaging.instance.getToken();
    if (token != null && token.isNotEmpty) {
      debugPrint('✅ FCM Token: $token');
      await _storeAndSendToken(token);
    }

    // Handlers
    FirebaseMessaging.onMessage.listen(_showLocalNotification);

    debugPrint('✅ Unified FCM ready');
  } catch (e) {
    debugPrint('❌ Push init error: $e');
  }
}

Future<void> _storeAndSendToken(String token) async {
  final platform = Platform.isIOS ? 'ios' : 'android';

  debugPrint('🔥 FCM TOKEN STORED → $platform');

  await SessionStorage.saveFcmToken(token);

  final box = GetStorage('persistent_auth_box');
  await box.write('push_token', token);
  await box.write('platform', platform);
  await box.write('token_type', 'fcm');
  await box.write('token_time', DateTime.now().toIso8601String());

}

void _showLocalNotification(RemoteMessage message) {
  if (message.notification == null) return;

  flutterLocalNotificationsPlugin.show(
    message.hashCode,
    message.notification!.title ?? 'Notification',
    message.notification!.body ?? '',
    const NotificationDetails(
      android: AndroidNotificationDetails(
        'high_importance_channel',
        'High Importance Notifications',
        channelDescription: 'Used for important notifications',
        icon: '@mipmap/ic_launcher',
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    ),
    payload: message.data.toString(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'OnCash Partner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: SplashScreen(),
      initialBinding: BindingsBuilder(() {
        Get.put(AuthController());
        Get.put(MPINController());
      }),
      getPages: [
        GetPage(name: '/login', page: () => LoginScreen(), binding: AuthBinding()),
        GetPage(name: '/otp', page: () => OtpScreen(), binding: AuthBinding()),
        GetPage(name: '/nav_bar', page: () => BottomNavBar(), binding: AuthBinding()),
        GetPage(name: '/leads_screen', page: () => LeadsScreen(), binding: AuthBinding()),
        GetPage(name: '/executive_list', page: () => ExecutiveList(), binding: AuthBinding()),
        GetPage(name: '/add_executive_list', page: () => AddExecutive(), binding: AuthBinding()),
        GetPage(name: '/pick_leads_screen', page: () => PickLeadsScreen(), binding: AuthBinding()),
        GetPage(name: '/pick_leads_detail', page: () => PickDetails(), binding: AuthBinding()),
        GetPage(name: '/profile_screen', page: () => ProfileScreen(), binding: AuthBinding()),
        GetPage(name: '/history_screen', page: () => HistoryScreen(), binding: AuthBinding()),
        GetPage(name: '/support', page: () => SupportScreen(), binding: AuthBinding()),
        GetPage(name: '/edit_executive', page: () => EditExecutive(), binding: AuthBinding()),
        GetPage(name: '/add_executive', page: () => AddExecutive(), binding: AuthBinding()),
        GetPage(name: '/cancel_lead', page: () => CancelLead(), binding: AuthBinding()),
        GetPage(name: '/mpin_screen', page: () => MPInScreen(), binding: AuthBinding()),
        GetPage(name: '/notification_screen', page: () => NotificationScreen(), binding: AuthBinding()),
      ],
    );
  }
}


