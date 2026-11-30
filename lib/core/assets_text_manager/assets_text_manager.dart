// import 'package:flutter/material.dart';
// class TextManager {

//     static Locale _locale = const Locale('ar');

//   static void setLocale(Locale locale) {
//     _locale = locale;
//   }

//   static String get lang => _locale.languageCode;

//   static const String appName = "وصال";
//   static const String appNameE = "Wesal";
//   static const String textContinue = "استمر";
//   static const String next = "التالي";
//   static const String never = "ابدا";
//   static const String login = "تسجيل الدخول";
//   static const String register = "إنشاء حساب";
//   static const String passportNumber = "رقم الجواز";
//   static const String iDNumber = "رقم الهوية";
//   static const String forgotPassword = "هل نسيت كلمة السر؟";

//   static const String wasalDesigned =
//       "وصــــــــــــــــــــــــــــــــــــــــــــال مصمم ليسهل عليك التنقل، التواصل، وتتبع المناسك خطوة بخطوة";
//   static const String welcomeToWesal = "مرحبا بك في وصال";
//   static const String skip = "تخطي";
//   static const String communicateEasily = "تواصل بسهولة";
//   static const String trackYourFriends =
//       "تابع مواقع أصدقائك سواء كنتم في الحرم، أو في الفندق، لن تضيع بعد الان لأنكم دائما على الخريطة";
//   static const String knowYourHotel = "تعرف على فندقك";
//   static const String theAppShows =
//       "يظهر لك التطبيق اسم الفندق، موقعه على الخريطة، والمسافة إلى الحرم.";

//   static const String constantCommunication = "تواصل دائم";
//   static const String sendDirectMessages =
//       "أرسل رسائل مباشرة لأصدقائك شارك المواقع، الصور، والتنبيهات بسهولة.";
//   static const String createNewAccount = "إنشاء حساب جديد";
//   static const String changePassword = "تغيير كلمة المرور";

//   static const String chooseNationality = "اختر الجنسية";
//   static const String nationality = "الجنسية";
//   static const String name = "الاسم";
//   static const String namePassport = "اسمك من جواز السفر";
//   static const String password = "كلمة السر";
//   static const String confirmPassword = "تأكيد كلمة السر";
//   static const String type = "النوع";
//   static const String male = "ذكر";
//   static const String female = "انثي";
//   static const String hpassword = "*******";
//   static const String selectDateBirth = "حدد تاريخ الميلاد";
//   static const String dateDirth = "تاريخ الميلاد";
//   static const String enteraccountName = "قم بكتابة اسم الحساب";
//   static const String accountName = "اسم الحساب";
//   static const String writePhoneNumber = "قم بكتابة رقم الهاتف";
//   static const String phoneNumber = "رقم الهاتف";
//   static const String ProfilePicture = 'قم باختيار صورة للملف الشخصي';
//   static const String services = "الخدمات";
//   static const String SanctuaryServices = "خدمات الحرم";
//   static const String friends = "اصدقاء";
//   static const String allFriends = "الاصدقاء";
//   static const String allGroups = "المجموعات";

//   static const String groups = "مجموعات";
//   static const String entePhoneNumber = "ادخل رقم الهاتف";
//   static const String addFriends = "اضافة اصدقاء";

//   static const String findGroups = "ابحث عن مجموعات";

//   static const String visits = "الزيارات";

//   static const String restaurants = "المطاعم";
//   static const String malls = "المولات";
//   static const String medicalServices = 'خدمات طبية';

//   static const String TransportationServices = 'خدمات النقل';
//   static const String HajjServices = "خدمات الحج";
//   static const String mobileCars = 'سيارات متنقلة';

//   static const String theQurans = 'المصاحف';

//   static const String guidanceOffice = "مكتب الارشاد";

//   static const String theNobleGarden = "الروضة الشريفة";
//   static const String theDoors = "الابواب";
//   static const String safaAndMarwa = "الصفا و المروة";
//   static const String searchForHotels = 'ابحث عن الفنادق';
//   static const String thePrice = "السعر";
//   static const String book = "احجز";
//   static const String description = "الوصف";

//   static const String hotelAddress = "عنوان الفندق";
//   static const String payment = "الدفع";
//   static const String bookedSuccessfully = "تم حجز الفندق بنجاح";

//   static const String HomePage = "الصفحة الرئيسية";
//   static const String shareLocation = "هل ترغب في مشاركة موقعك؟";
//   static const String shareLogout= "هل ترغب في تسجيل الخروج؟";

//   static const String no = "لا";
//   static const String yes = "نعم";
//   static const String searchFriends = "ابحث عن الأصدقاء";
//   static const String editData = "تعديل البيانات";
//   static const String Profile = "الملف الشخصي";
//   static const String aboutTheApp = "عن التطبيق";

//   static const String settings = "الإعدادات";
//   static const String logout = "تسجيل الخروج";
//   static const String help = "المساعدة";
//   static const String changePasswordText = "تغيير كلمة المرور";
//   static const String myHotels = "الفنادق الخاصة بي";

//   static const String myProfile = "ملفي الشخصي";
//   static const String myProfileText = "ملفي الشخصي";
//   static const String aboutTheAppText = "عن التطبيق";
//   static const String modeApp = "وضع التطبيق";
//   static const String language = "اللغة";
//   static const String lightMode = "وضع فاتح";
//   static const String darkMode = "وضع دكن";
//   static const String systemMode = "وضع الجهاز";
// }

import 'package:flutter/material.dart';
import 'package:wesal_app/view/profile/language/language.dart';

class TextManager {
  // اللغة الحالية
  static Locale _locale = const Locale('ar');

  static void setLocale(Locale locale) {
    _locale = locale;
  }

  static String get lang => _locale.languageCode;

  // مثال: بدل ما تعمل appName / appNameE
  static String get appName => lang == 'ar' ? "وصــــــال" : "Wesal";

  static String get textContinue => lang == 'ar' ? "استمر" : "Continue";
  static String get next => lang == 'ar' ? "التالي" : "Next";
  static String get never => lang == 'ar' ? "ابدا" : "Never";
  static String get login => lang == 'ar' ? "تسجيل الدخول" : "Login";
  static String get register => lang == 'ar' ? "إنشاء حساب" : "Register";
  static String get passportNumber =>
      lang == 'ar' ? "رقم الجواز" : "Passport Number";
  static String get iDNumber => lang == 'ar' ? "رقم الهوية" : "ID Number";
  static String get forgotPassword =>
      lang == 'ar' ? "هل نسيت كلمة السر" : "Forgot Password";

  static String get wasalDesigned => lang == 'ar'
      ? "وصــــــــــــــــــــــــــــــــــــــــــــال مصمم ليسهل عليك التنقل، التواصل، وتتبع المناسك خطوة بخطوة"
      : "Wesal is designed to make it easier for you to move, communicate, and track rituals step by step";

  static String get welcomeToWesal =>
      lang == 'ar' ? "مرحبا بك في وصال" : "Welcome to Wesal" ;
  static String get skip => lang == 'ar' ? "تخطي" : "Skip";
  static String get communicateEasily =>
      lang == 'ar' ? "تواصل بسهولة" : "Communicate Easily";
  static String get trackYourFriends => lang == 'ar'
      ? "تابع مواقع أصدقائك سواء كنتم في الحرم، أو في الفندق، لن تضيع بعد الان لأنكم دائما على الخريطة"
      : "Track your friends' locations whether in Haram or hotel – never get lost again!";
  static String get knowYourHotel =>
      lang == 'ar' ? "تعرف على فندقك" : "Know Your Hotel";
  static String get theAppShows => lang == 'ar'
      ? "يظهر لك التطبيق اسم الفندق، موقعه على الخريطة، والمسافة إلى الحرم."
      : "The app shows you your hotel's name, location on the map, and distance to Haram.";

  static String get constantCommunication =>
      lang == 'ar' ? "تواصل دائم" : "Constant Communication";
  static String get sendDirectMessages => lang == 'ar'
      ? "أرسل رسائل مباشرة لأصدقائك شارك المواقع، الصور، والتنبيهات بسهولة."
      : "Send direct messages to your friends and share locations, photos, and alerts easily.";
  static String get createNewAccount =>
      lang == 'ar' ? "إنشاء حساب جديد" : "Create New Account";
  static String get changePassword =>
      lang == 'ar' ? "تغيير كلمة المرور" : "Change Password";

  static String get chooseNationality =>
      lang == 'ar' ? "اختر الجنسية" : "Choose Nationality";
  static String get nationality => lang == 'ar' ? "الجنسية" : "Nationality";
  static String get name => lang == 'ar' ? "الاسم" : "Name";
  static String get namePassport =>
      lang == 'ar' ? "اسمك من جواز السفر" : "Your name from passport";
  static String get password => lang == 'ar' ? "كلمة السر" : "Password";
  static String get confirmPassword =>
      lang == 'ar' ? "تأكيد كلمة السر" : "Confirm Password";
  static String get type => lang == 'ar' ? "النوع" : "Type";
  static String get male => lang == 'ar' ? "ذكر" : "Male";
  static String get female => lang == 'ar' ? "انثي" : "Female";
  static String get selectDateBirth =>
      lang == 'ar' ? "حدد تاريخ الميلاد" : "Select Birth Date";
  static String get dateDirth => lang == 'ar' ? "تاريخ الميلاد" : "Birth Date";

  static String get enteraccountName =>
      lang == 'ar' ? "قم بكتابة اسم الحساب" : "Enter account name";
  static String get accountName => lang == 'ar' ? "اسم الحساب" : "Account Name";
  static String get writePhoneNumber =>
      lang == 'ar' ? "قم بكتابة رقم الهاتف" : "Enter phone number";
  static String get phoneNumber => lang == 'ar' ? "رقم الهاتف" : "Phone Number";
  static String get profilePicture => lang == 'ar'
      ? "قم باختيار صورة للملف الشخصي"
      : "Choose a profile picture";

  static String get services => lang == 'ar' ? "الخدمات" : "Services";
  static String get sanctuaryServices =>
      lang == 'ar' ? "خدمات الحرم" : "Sanctuary Services";
  static String get friends => lang == 'ar' ? "اصدقاء" : "Friends";
  static String get allFriends => lang == 'ar' ? "الاصدقاء" : "All Friends";
  static String get allGroups => lang == 'ar' ? "المجموعات" : "Groups";
  static String get groups => lang == 'ar' ? "مجموعات" : "Groups";
  static String get entePhoneNumber =>
      lang == 'ar' ? "ادخل رقم الهاتف" : "Enter phone number";
  static String get addFriends => lang == 'ar' ? "اضافة اصدقاء" : "Add Friends";
  static String get findGroups =>
      lang == 'ar' ? "ابحث عن مجموعات" : "Find Groups";

  static String get visits => lang == 'ar' ? "الزيارات" : "Visits";
  static String get restaurants => lang == 'ar' ? "المطاعم" : "Restaurants";
  static String get malls => lang == 'ar' ? "المولات" : "Malls";
  static String get medicalServices =>
      lang == 'ar' ? "خدمات طبية" : "Medical Services";
  static String get transportationServices =>
      lang == 'ar' ? "خدمات النقل" : "Transportation Services";
  static String get hajjServices =>
      lang == 'ar' ? "خدمات الحج" : "Hajj Services";
  static String get mobileCars =>
      lang == 'ar' ? "سيارات متنقلة" : "Mobile Cars";
  static String get theQurans => lang == 'ar' ? "المصاحف" : "Qurans";
  static String get guidanceOffice =>
      lang == 'ar' ? "مكتب الارشاد" : "Guidance Office";
  static String get theNobleGarden =>
      lang == 'ar' ? "الروضة الشريفة" : "The Noble Garden";
  static String get theDoors => lang == 'ar' ? "الابواب" : "Doors";
  static String get safaAndMarwa =>
      lang == 'ar' ? "الصفا و المروة" : "Safa and Marwa";
  static String get searchForHotels =>
      lang == 'ar' ? "ابحث عن الفنادق" : "Search for Hotels";
  static String get thePrice => lang == 'ar' ? "السعر" : "Price";
  static String get book => lang == 'ar' ? "احجز" : "Book";
  static String get description => lang == 'ar' ? "الوصف" : "Description";

  static String get hotelAddress =>
      lang == 'ar' ? "عنوان الفندق" : "Hotel Address";
  static String get payment => lang == 'ar' ? "الدفع" : "Payment";
  static String get bookedSuccessfully =>
      lang == 'ar' ? "تم حجز الفندق بنجاح" : "Hotel booked successfully";

  static String get homePage => lang == 'ar' ? "الصفحة الرئيسية" : "Home Page";
  static String get shareLocation => lang == 'ar'
      ? "هل ترغب في مشاركة موقعك؟"
      : "Do you want to share your location?";
  static String get shareLogout =>
      lang == 'ar' ? "هل ترغب في تسجيل الخروج؟" : "Do you want to logout?";
  static String get languageChange =>
      lang == 'ar' ? "تغيير اللغة" : "Language change";

  static String get no => lang == 'ar' ? "لا" : "No";
  static String get yes => lang == 'ar' ? "نعم" : "Yes";
  static String get searchFriends =>
      lang == 'ar' ? "ابحث عن الأصدقاء" : "Search Friends";
  static String get editData => lang == 'ar' ? "تعديل البيانات" : "Edit Data";
  static String get profile => lang == 'ar' ? "الملف الشخصي" : "Profile";
  static String get aboutTheApp => lang == 'ar' ? "عن التطبيق" : "About App";

  static String get settings => lang == 'ar' ? "الإعدادات" : "Settings";
  static String get logout => lang == 'ar' ? "تسجيل الخروج" : "Logout";
  // static String get help => lang == 'ar' ? "المساعدة" : "Help";
  static String get emergencyNumbers =>
      lang == 'ar' ? "أرقام الطوارئ" : "Emergency Numbers";
  static String get changePasswordText =>
      lang == 'ar' ? "تغيير كلمة المرور" : "Change Password";
  static String get myHotels =>
      lang == 'ar' ? "الفنادق الخاصة بي" : "My Hotels";

  static String get myProfile => lang == 'ar' ? "ملفي الشخصي" : "My Profile";
  static String get myProfileText =>
      lang == 'ar' ? "ملفي الشخصي" : "My Profile";
  static String get aboutTheAppText =>
      lang == 'ar' ? "عن التطبيق" : "About the App";
  static String get modeApp => lang == 'ar' ? "وضع التطبيق" : "App Mode";
  static String get language => lang == 'ar' ? "اللغة" : "Language";
  static String get lightMode => lang == 'ar' ? "وضع فاتح" : "Light Mode";
  static String get darkMode => lang == 'ar' ? "وضع دكن" : "Dark Mode";
  static String get systemMode => lang == 'ar' ? "وضع الجهاز" : "System Mode";
  static String get hpassword => lang == 'ar' ? "********" : "*******";

  // ---------------------- Hotels ----------------------
  static String get hotelFairmont => lang == 'ar'
      ? "فندق ساعة مكة فيرمونت"
      : "Makkah Clock Royal Tower Fairmont";

  static String get hotelLocation =>
      lang == 'ar' ? "ضمن أبراج البيت" : "Inside Abraj Al-Bait";

  static String get hotelPrice => lang == 'ar' ? "600" : "600";

  static String get pricePerNight =>
      lang == 'ar' ? "ريال / ليلة" : "SAR / Night";
  static String get hotelIntercontinental =>
      lang == 'ar' ? "فندق إنتركونتيننتال" : "Intercontinental Hotel";

  static String get hotelLocationIntercontinental =>
      lang == 'ar' ? "متفرع من شارع الستين" : "Off Al-Sittin Street";

  static String get hotelPriceIntercontinental => lang == 'ar' ? "900" : "900";

  // ---------------------- Navigation ----------------------

  static String get hotels => lang == 'ar' ? "الفنادق" : "Hotels";

  static String get haram => lang == 'ar' ? "الحرم" : "Haram";

  static String get home => lang == 'ar' ? "الرئيسية" : "Home";

  static String get madinah => lang == 'ar' ? "المدينة" : "Madinah";

  static String get makkah => lang == 'ar' ? "مكة" : "Makkah";

  // ---------------------- Location Words ----------------------
  static String get location => lang == 'ar' ? "الموقع" : "Location";

  static String get zamzam => lang == 'ar' ? "زمزم" : "Zamzam";

  static String get personalInfo =>
      lang == 'ar' ? "معلومات شخصية" : "Personal Information";

  static String get idNumber => lang == 'ar' ? "رقم الهوية" : "ID Number";

  static String get birthDate =>
      lang == 'ar' ? "تاريخ الميلاد" : "Date of Birth";

  static String get lastName => lang == 'ar'
      ? "محمد احمد محمد احمد محمد"
      : "Mohamed Ahmed Mohamed Ahmed Mohamed";

  static String get nearHaram =>
      lang == 'ar' ? "بجوار الحرم مباشرة" : "Directly next to Al-Haram";
  static String get fairmontDescription => lang == 'ar'
      ? "فندق ساعة مكة فيرمونت واحد من أبرز الفنادق الفاخرة في مكة المكرمة، ويمتاز بموقعه الفريد داخل برج الساعة، على بعد خطوات من المسجد الحرام."
      : "Makkah Clock Royal Tower Fairmont is one of the most luxurious hotels in Makkah, distinguished by its unique location inside the Clock Tower, just steps away from Al-Masjid Al-Haram.";

  static String get emergencyNote => lang == 'ar'
      ? "في حالة الطوارئ اتصل بالرقم المناسب أو انسخه واضغط لصقه في هاتفك."
      : "In case of emergency, call the appropriate number or copy and paste it into your phone.";

  static String get emergencyNumbersSaudi => lang == 'ar'
      ? "أرقام الطوارئ - السعودية"
      : "Emergency Numbers - Saudi Arabia";

  // ..............
  static String get emergencyGeneral =>
      lang == 'ar' ? "الطوارئ (عام)" : "Emergency (General)";

  static String get trafficPolice => lang == 'ar' ? "المرور" : "Traffic Police";

  static String get ambulance => lang == 'ar' ? "الإسعاف" : "Ambulance";

  static String get civilDefense =>
      lang == 'ar' ? "الدفاع المدني" : "Civil Defense";

  static String get emergencyNow =>
      lang == 'ar' ? "اتصل بالطوارئ الآن" : "Call Emergency Now";

  static String get roadSecurity =>
      lang == 'ar' ? "أمن الطرق" : "Road Security";

  static String get citc => lang == 'ar'
      ? "هيئة الاتصالات وتقنية المعلومات"
      : "CITC (Communications and IT Commission)";

  static String get unifiedEmergency => lang == 'ar'
      ? "الطوارئ – مركز العمليات الموحد"
      : "Unified Emergency Center";

  static String get passportsAuthority =>
      lang == 'ar' ? "الجوازات" : "Passports Authority";

  static String get hajjMinistry =>
      lang == 'ar' ? "وزارة الحج والعمرة" : "Ministry of Hajj and Umrah";

  static String get healthHotline =>
      lang == 'ar' ? "الخط الساخن لوزارة الصحة" : "Ministry of Health Hotline";
  static String get aboutTitle => lang == 'ar' ? "عن التطبيق" : "About the App";

  static String get aboutDescription => lang == 'ar'
      ? "يوفر تطبيق نسك تجربة رقمية متكاملة للحجاج والمعتمرين من خلال خرائط تفاعلية دقيقة للأماكن المقدسة مثل مكة، منى، عرفات، ومزدلفة، مما يساعد على سهولة التنقل وتحديد المواقع. كما يضم دليلًا رقميًا شاملًا لمناسك الحج والعمرة بخطوات واضحة وإرشادات تفصيلية، إضافةً إلى تنبيهات فورية حول أوقات الصلاة، الأخبار المهمة، والتعليمات الصادرة من الجهات المختصة. يهدف التطبيق إلى تسهيل رحلة النسك وجعلها أكثر سلاسة وطمأنينة، مع توفير خدمات إضافية مثل الحجز والدفع الإلكتروني، ودعم الشركاء الاستراتيجيين لضمان استمرارية التطوير والنمو."
      : "The Nusuk app provides a comprehensive digital experience for pilgrims and Umrah performers through precise interactive maps of the holy sites such as Makkah, Mina, Arafat, and Muzdalifah, making it easier to navigate and locate places. It also includes a complete digital guide to Hajj and Umrah rituals with clear steps and detailed instructions, along with instant alerts about prayer times, important news, and official instructions. The app aims to simplify the pilgrimage journey and make it smoother and more reassuring, while offering additional services such as booking, online payments, and supporting strategic partners to ensure continuous development and growth.";

  static String get today => lang == 'ar' ? "اليوم" : "Today";

  static String get dateExample =>
      lang == 'ar' ? "13 إبريل 2024" : "13 April 2024";

  // 🛏️ نوع الغرفة
  static String get roomType => lang == 'ar' ? "نوع الغرفة" : "Room Type";

  static String get single => lang == 'ar' ? "فرد" : "Single";

  static String get double => lang == 'ar' ? "فردين" : "Double";

  // 💰 العملة
  static String get currency => lang == 'ar' ? "ريال" : "SAR";

  // 🏠 الغرف
  static String get bedrooms => lang == 'ar' ? "غرف النوم" : "Bedrooms";

  static String get rooms => lang == 'ar' ? "الغرف" : "Rooms";

  // 🚿 الحمامات
  static String get bathrooms => lang == 'ar' ? "الحمامات" : "Bathrooms";

  // 🏊‍♂️ حمامات السباحة
  static String get pools => lang == 'ar' ? "حمامات السباحة" : "Swimming Pools";

  static String get meter => lang == 'ar' ? "متر" : "Meter";
  static String get walk => lang == 'ar' ? "مشي" : "Walk";
  static String get setLocation => lang == 'ar' ? "حدد الموقع" : "Set Location";

  // الوقت
  static String get minute => lang == 'ar' ? "دقيقة" : "Minute";

  static String get minutes => lang == 'ar' ? "دقائق" : "Minutes";

  static String get hour => lang == 'ar' ? "ساعة" : "Hour";

  static String get lessThanMinute =>
      lang == 'ar' ? "أقل من دقيقة" : "Less than a minute";

  static String get egyptian => lang == 'ar' ? "مصري" : "Egyptian";

  static String get saudi => lang == 'ar' ? "سعودي" : "Saudi";

  static String get syrian => lang == 'ar' ? "سوري" : "Syrian";

  static String get jordanian => lang == 'ar' ? "أردني" : "Jordanian";

  static String get libyan => lang == 'ar' ? "ليبي" : "Libyan";

  static String get yemeni => lang == 'ar' ? "يمني" : "Yemeni";
}
