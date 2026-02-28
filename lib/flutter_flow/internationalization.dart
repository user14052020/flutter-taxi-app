import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['it', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.languageCode;
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) {
    final translations = kTranslationsMap[key];
    if (translations == null || translations.isEmpty) {
      return '';
    }

    final preferredLocales = <String>[
      locale.toString(),
      locale.languageCode,
      'it',
      'en',
    ];

    for (final localeKey in preferredLocales) {
      final value = translations[localeKey];
      if (value != null && value.trim().isNotEmpty) {
        return value;
      }
    }

    for (final value in translations.values) {
      if (value.trim().isNotEmpty) {
        return value;
      }
    }

    return '';
  }

  String getVariableText({
    String? itText = '',
    String? enText = '',
  }) {
    final texts = [itText ?? '', enText ?? ''];
    final selected = texts[languageIndex];
    if (selected.trim().isNotEmpty) {
      return selected;
    }

    for (final text in texts) {
      if (text.trim().isNotEmpty) {
        return text;
      }
    }

    return '';
  }

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) {
  final parts = language.split('_');
  if (parts.length == 1) {
    return Locale(parts.first);
  }
  if (parts.length == 2) {
    return Locale(parts[0], parts[1]);
  }
  return Locale.fromSubtags(
    languageCode: parts[0],
    scriptCode: parts[1],
    countryCode: parts[2],
  );
}

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // HomePage
  {
    '1xq27gx0': {
      'it': 'Book Ride',
      'en': '',
    },
    't5u8ioyl': {
      'it': '4',
      'en': '',
    },
    'ac83lktx': {
      'it': 'What\'s your destination?',
      'en': '',
    },
    'kycdgy8v': {
      'it': 'Home',
      'en': '',
    },
    'xs89qt5m': {
      'it': 'Edit',
      'en': '',
    },
    'dikv1zdm': {
      'it': '15',
      'en': '',
    },
    '5g1lixir': {
      'it': 'miles',
      'en': '',
    },
    'cqnyrrzp': {
      'it': 'Office',
      'en': '',
    },
    'nti3e6yp': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    'kez6sk62': {
      'it': 'Edit',
      'en': '',
    },
    'ppcfyxvd': {
      'it': 'Home',
      'en': '',
    },
    'v67vo81d': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'xnxprv43': {
      'it': 'Edit',
      'en': '',
    },
    'wlzbwtef': {
      'it': 'Type of the ride',
      'en': '',
    },
    'lgxzoovo': {
      'it': 'Scooter',
      'en': '',
    },
    'kc6ufyj7': {
      'it': '\$',
      'en': '',
    },
    'yrze8iq3': {
      'it': '6.00',
      'en': '',
    },
    'b5cg5ich': {
      'it': '1 Seats Capacity',
      'en': '',
    },
    'bq08hxk8': {
      'it': 'Scooter',
      'en': '',
    },
    's75d2i92': {
      'it': '\$',
      'en': '',
    },
    '7hve4b37': {
      'it': '6.00',
      'en': '',
    },
    'ekbqwglo': {
      'it': '1 Seats Capacity',
      'en': '',
    },
    'kmf6jbo7': {
      'it': 'Car',
      'en': '',
    },
    'nbvxjo7b': {
      'it': '\$',
      'en': '',
    },
    '4ckyspg8': {
      'it': '10.00',
      'en': '',
    },
    'q52tbrkm': {
      'it': '3 Seats Capacity',
      'en': '',
    },
    'n7dxyhgq': {
      'it': 'Car',
      'en': '',
    },
    '87ta4sgr': {
      'it': '\$',
      'en': '',
    },
    'bssnmhm7': {
      'it': '10.00',
      'en': '',
    },
    'bendknmp': {
      'it': '3 Seats Capacity',
      'en': '',
    },
    'b7kohxdg': {
      'it': 'Family',
      'en': '',
    },
    'mduf2531': {
      'it': '\$',
      'en': '',
    },
    'l4hfh9vp': {
      'it': '12.00',
      'en': '',
    },
    'hlqdhkm7': {
      'it': '5 Seats Capacity',
      'en': '',
    },
    '6fg6tv6g': {
      'it': 'Family',
      'en': '',
    },
    'k960sylv': {
      'it': '\$',
      'en': '',
    },
    'lsd31poh': {
      'it': '12.00',
      'en': '',
    },
    'r9em70ob': {
      'it': '5 Seats Capacity',
      'en': '',
    },
    's546gc1u': {
      'it': 'VIP',
      'en': '',
    },
    'cmp85ddj': {
      'it': '\$',
      'en': '',
    },
    'zjat2nqv': {
      'it': '20.00',
      'en': '',
    },
    'fvjcnhtu': {
      'it': '2 Seats Capacity',
      'en': '',
    },
    '8ho1lsem': {
      'it': 'VIP',
      'en': '',
    },
    'ocmpj5uc': {
      'it': '\$',
      'en': '',
    },
    '4j6jyrfw': {
      'it': '20.00',
      'en': '',
    },
    't3d77ba3': {
      'it': '2 Seats Capacity',
      'en': '',
    },
    'vrrdfwrg': {
      'it': 'Payment method',
      'en': '',
    },
    'qa37r5bt': {
      'it': 'Cash',
      'en': '',
    },
    '2auuaxme': {
      'it': 'Cash',
      'en': '',
    },
    '9eibugpj': {
      'it': 'Visa',
      'en': '',
    },
    'wnmjruuq': {
      'it': '1234',
      'en': '',
    },
    'y1o0wzbg': {
      'it': 'Change',
      'en': '',
    },
    'becozy1p': {
      'it': 'Wallet',
      'en': '',
    },
    '2rwr2ief': {
      'it': 'Balance',
      'en': '',
    },
    'x1xwuoda': {
      'it': '₣',
      'en': '',
    },
    'g11b7b1b': {
      'it': '80.00',
      'en': '',
    },
    'vqt0tv1p': {
      'it': 'Add credit',
      'en': '',
    },
    'selwiag1': {
      'it': 'Search for a driver',
      'en': '',
    },
    '3ixz1gyt': {
      'it': 'Later',
      'en': '',
    },
    '71yfun3i': {
      'it': 'Estimated Cost',
      'en': '',
    },
    'acpqut1u': {
      'it': 'Home',
      'en': '',
    },
  },
  // SplashScreen
  {
    '22j2wppi': {
      'it': 'MEC',
      'en': '',
    },
    '7032xezu': {
      'it': 'TRANS',
      'en': '',
    },
    'cnd8znss': {
      'it': 'Home',
      'en': '',
    },
  },
  // GetStarted
  {
    '284luoxl': {
      'it': 'Welcome to Your ',
      'en': '',
    },
    '595iosgm': {
      'it': 'MecTrans',
      'en': '',
    },
    '2luuu5h6': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur\nadipiscing elit, sed do eiusmod tempor incididunt',
      'en': '',
    },
    '86s8qbs8': {
      'it': 'Let\'s Get Started',
      'en': '',
    },
    'm9zix8u7': {
      'it': 'Already have an account? ',
      'en': '',
    },
    'vydmpm6k': {
      'it': 'Sign In',
      'en': '',
    },
    '5pb6m7j6': {
      'it': 'Home',
      'en': '',
    },
  },
  // Onboarding
  {
    'wmk86tml': {
      'it': 'Skip',
      'en': '',
    },
    'jlk3q0e1': {
      'it': 'Book a Ride ',
      'en': '',
    },
    'dvsj58ya': {
      'it': 'Anywhere,\nAnytime!',
      'en': '',
    },
    'cjpyq996': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur\nadipiscing elit, sed do eiusmod tempor incididunt',
      'en': '',
    },
    '0l4gmsw6': {
      'it': 'Skip',
      'en': '',
    },
    '69hcimyq': {
      'it': 'Choose Your Comfort:\n',
      'en': '',
    },
    'wqcjvxdl': {
      'it': 'Enjoy a Luxurious Ride',
      'en': '',
    },
    '5b0c3qis': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur\nadipiscing elit, sed do eiusmod tempor incididunt',
      'en': '',
    },
    'ybrpxtjk': {
      'it': 'Elevate Your ',
      'en': '',
    },
    'kx4mw772': {
      'it': 'Ride Tracking\nExperience',
      'en': '',
    },
    'x0rtqn16': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur\nadipiscing elit, sed do eiusmod tempor incididunt',
      'en': '',
    },
    'lz7phwe1': {
      'it': 'Home',
      'en': '',
    },
  },
  // CreateAccount
  {
    '067f0x0s': {
      'it': 'Create Account',
      'en': '',
    },
    'u3o8tv8j': {
      'it':
          'Fill your information below or register\nwith your social account.',
      'en': '',
    },
    'd5sb1sa9': {
      'it': 'Name',
      'en': '',
    },
    'spic4qay': {
      'it': 'Ex. John Doe',
      'en': '',
    },
    'w4gt0vvp': {
      'it': 'Email',
      'en': '',
    },
    'kkvyfqm2': {
      'it': 'example@gmail.com',
      'en': '',
    },
    'g89c9dut': {
      'it': 'Password',
      'en': '',
    },
    'j3d4w3l0': {
      'it': '************',
      'en': '',
    },
    'jvyta7ok': {
      'it': 'Agree with',
      'en': '',
    },
    'clmt77k9': {
      'it': ' ',
      'en': '',
    },
    't43g8mia': {
      'it': 'Terms & Condition',
      'en': '',
    },
    'eetj0hg6': {
      'it': 'Sign Up',
      'en': '',
    },
    'k9az70hl': {
      'it': 'Or sign up with',
      'en': '',
    },
    'haoxf0wx': {
      'it': 'Already have an account?',
      'en': '',
    },
    'buf5eomo': {
      'it': ' ',
      'en': '',
    },
    'p5q4r8ev': {
      'it': 'Sign In',
      'en': '',
    },
    'aj514plf': {
      'it': 'Home',
      'en': '',
    },
  },
  // Login
  {
    'o8jchdzr': {
      'it': 'Sign In',
      'en': '',
    },
    'dtowd299': {
      'it': 'Hi! Welcome back. you\'ve been missed',
      'en': '',
    },
    'lv4ndxru': {
      'it': 'Email',
      'en': '',
    },
    'ni9orfs9': {
      'it': 'example@gmail.com',
      'en': '',
    },
    'irgow4nr': {
      'it': 'Password',
      'en': '',
    },
    'ssqt214d': {
      'it': '************',
      'en': '',
    },
    'grvuq3i5': {
      'it': 'Forqot Password?',
      'en': '',
    },
    '8h75x2w1': {
      'it': 'Sign In',
      'en': '',
    },
    '2oauwxwq': {
      'it': 'Or sign in with',
      'en': '',
    },
    'v6kvy8ea': {
      'it': 'Don\'t have an account?',
      'en': '',
    },
    'k4cl6uoj': {
      'it': ' ',
      'en': '',
    },
    'kcbq7uo1': {
      'it': 'Sign Up',
      'en': '',
    },
    'xix23zkx': {
      'it': 'Home',
      'en': '',
    },
  },
  // NewPassword
  {
    'aw6abkmo': {
      'it': 'New Password',
      'en': '',
    },
    'zclgpkxh': {
      'it':
          'Your new password must be different\nfrom previously used passwords.',
      'en': '',
    },
    '066bkoz0': {
      'it': 'Password',
      'en': '',
    },
    '6idic5wf': {
      'it': '************',
      'en': '',
    },
    'tj56a56r': {
      'it': 'Confirm Password',
      'en': '',
    },
    'jrkly0w4': {
      'it': '************',
      'en': '',
    },
    'zm4yusmn': {
      'it': 'Create New Password',
      'en': '',
    },
    'j8e0tihy': {
      'it': 'Home',
      'en': '',
    },
  },
  // VerifyCode
  {
    'knqiudin': {
      'it': 'Verify Code',
      'en': '',
    },
    'ifn4zoo8': {
      'it': 'Please enter the code we just sent to email',
      'en': '',
    },
    'rd3sq7t0': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    '9gydsqff': {
      'it': 'Didn\'t receive OTP?',
      'en': '',
    },
    '96caldy7': {
      'it': 'Resend coae',
      'en': '',
    },
    '7xda5sd2': {
      'it': 'Verify',
      'en': '',
    },
    '29dra1qd': {
      'it': 'Home',
      'en': '',
    },
  },
  // CompleteProfile
  {
    '5bkxcn28': {
      'it': 'Complete Your Profile',
      'en': '',
    },
    'bjhq5486': {
      'it':
          'Don\'t worry. only you can see your personal\ndata. No one else Will be able to see it.',
      'en': '',
    },
    '06n02jqh': {
      'it': 'Phone Number',
      'en': '',
    },
    'ye1gor5h': {
      'it': '+1',
      'en': '',
    },
    '6qivobsy': {
      'it': '+1',
      'en': '',
    },
    'itgp008q': {
      'it': 'Search...',
      'en': '',
    },
    'dp55fge6': {
      'it': '+1',
      'en': '',
    },
    '79tj742o': {
      'it': '+2',
      'en': '',
    },
    '6het4mbr': {
      'it': '+3',
      'en': '',
    },
    '71gtw7kd': {
      'it': '+4',
      'en': '',
    },
    '7m2xji0l': {
      'it': '+5',
      'en': '',
    },
    '0i9n0886': {
      'it': '+6',
      'en': '',
    },
    'tuv8gh6w': {
      'it': '+766',
      'en': '',
    },
    '4auh0ort': {
      'it': '+966',
      'en': '',
    },
    'f6h3gev4': {
      'it': '+977',
      'en': '',
    },
    'b9dw3xzu': {
      'it': 'Enter Phone Number',
      'en': '',
    },
    'h6r8iy6h': {
      'it': 'Gender',
      'en': '',
    },
    'xfnns91w': {
      'it': 'Select',
      'en': '',
    },
    'wx4z7vvx': {
      'it': 'Search...',
      'en': '',
    },
    'l4nan03k': {
      'it': 'Female',
      'en': '',
    },
    '55vspxun': {
      'it': 'Male',
      'en': '',
    },
    '8ia2v4ha': {
      'it': 'Complete Profile',
      'en': '',
    },
    '2clraggi': {
      'it': 'Home',
      'en': '',
    },
  },
  // EnableLocation
  {
    'b3a395y3': {
      'it': 'Enable Location Access',
      'en': '',
    },
    '5k6yw96x': {
      'it':
          'To ensure a seamless and efficient experience, allow us access to your location.',
      'en': '',
    },
    '161pt7dl': {
      'it': 'Allow Location Access',
      'en': '',
    },
    't544y6xk': {
      'it': 'Maybe Later',
      'en': '',
    },
    'k9ddfwrp': {
      'it': 'Home',
      'en': '',
    },
  },
  // Pick-up
  {
    '0m366oyq': {
      'it': 'Pick-up',
      'en': '',
    },
    '96vetfxf': {
      'it': 'Confirm Location',
      'en': '',
    },
    'ha82irx1': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'dfijclfg': {
      'it': 'Home',
      'en': '',
    },
  },
  // SearchDriver
  {
    'ems9jeuf': {
      'it': 'Searching Ride...',
      'en': '',
    },
    'q3z8i92r': {
      'it': 'This may take a few seconds...',
      'en': '',
    },
    '4b34qlqi': {
      'it': 'Searching Ride',
      'en': '',
    },
    'd6crbvgz': {
      'it': 'Cancel the trip',
      'en': '',
    },
    '3ob5zs7y': {
      'it': 'Home',
      'en': '',
    },
  },
  // ChooseDriver
  {
    '8dvhnzft': {
      'it': 'Choose a driver',
      'en': '',
    },
    'fnp2u98a': {
      'it': 'Home',
      'en': '',
    },
    'mgzjrgij': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    '0xzoszm9': {
      'it': 'Edit',
      'en': '',
    },
    '11a687v7': {
      'it': '15',
      'en': '',
    },
    'oy7kanyw': {
      'it': 'miles',
      'en': '',
    },
    'jawv31tm': {
      'it': 'Office',
      'en': '',
    },
    'tmtk6g6h': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    '0utblv1l': {
      'it': 'Edit',
      'en': '',
    },
    'lderly9c': {
      'it': 'Home',
      'en': '',
    },
    '8x2g5z2e': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    '9v1ccanx': {
      'it': 'Edit',
      'en': '',
    },
    '45qtg0yj': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'lnfz4c4z': {
      'it': '4.9',
      'en': '',
    },
    'qiw85fp1': {
      'it': '/5',
      'en': '',
    },
    'akcjbx28': {
      'it': 'EXCELENT DRIVER',
      'en': '',
    },
    '0xyep19a': {
      'it': 'Mitsubishi',
      'en': '',
    },
    'utohpq30': {
      'it': 'sedan',
      'en': '',
    },
    '7whg7p59': {
      'it': '2 Min',
      'en': '',
    },
    '0c9tfgk8': {
      'it': 'Younes',
      'en': '',
    },
    'm26p70bm': {
      'it': '4.0',
      'en': '',
    },
    'cqu0pawb': {
      'it': '/5',
      'en': '',
    },
    'kbxnsd08': {
      'it': 'Toyota',
      'en': '',
    },
    '2a2mwosm': {
      'it': 'sedan',
      'en': '',
    },
    '5zso4eh1': {
      'it': '5 Min',
      'en': '',
    },
    'olrynee6': {
      'it': 'Ahmed',
      'en': '',
    },
    'q6cmnjlm': {
      'it': '4.0',
      'en': '',
    },
    'iv07oiuv': {
      'it': '/5',
      'en': '',
    },
    'n3noinne': {
      'it': 'Renault',
      'en': '',
    },
    '0oghy969': {
      'it': 'sedan',
      'en': '',
    },
    'lde60pe0': {
      'it': '6 Min',
      'en': '',
    },
    'mc7g2i5r': {
      'it': 'Waled Ali',
      'en': '',
    },
    'pa1v1n95': {
      'it': '5.0',
      'en': '',
    },
    'w32lr3ct': {
      'it': '/5',
      'en': '',
    },
    '4sdoi5ze': {
      'it': 'EXCELENT DRIVER',
      'en': '',
    },
    'coj6zq38': {
      'it': 'Hyundai',
      'en': '',
    },
    'aff14l36': {
      'it': 'sedan',
      'en': '',
    },
    'lnonq604': {
      'it': '10 Min',
      'en': '',
    },
    'zku99zlu': {
      'it': 'Aya Mohamed',
      'en': '',
    },
    '8ot1u1oi': {
      'it': '4.0',
      'en': '',
    },
    'u78jges0': {
      'it': '/5',
      'en': '',
    },
    'trgcq7uv': {
      'it': 'BYD',
      'en': '',
    },
    'zzdmtbi2': {
      'it': 'sedan',
      'en': '',
    },
    'somb7s52': {
      'it': '11 Min',
      'en': '',
    },
    '6bo7hjig': {
      'it': 'Younes',
      'en': '',
    },
    '1xm20erb': {
      'it': '4.0',
      'en': '',
    },
    'ats08lpu': {
      'it': '/5',
      'en': '',
    },
    'ywarwswv': {
      'it': 'Toyota',
      'en': '',
    },
    'q6255mnk': {
      'it': 'sedan',
      'en': '',
    },
    'o88grz7c': {
      'it': '5 Min',
      'en': '',
    },
    'ixongu5c': {
      'it': 'Home',
      'en': '',
    },
  },
  // WaitYourDriver
  {
    'tqaaau5u': {
      'it': 'Wait Your Driver',
      'en': '',
    },
    '6vtpuzur': {
      'it': '\$10.00 are your estimated fares for your ride',
      'en': '',
    },
    'q21bzdhq': {
      'it': 'Arriving in',
      'en': '',
    },
    'mcyeopzm': {
      'it': '2 Min',
      'en': '',
    },
    'ce9f0tlb': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'gx2qs68g': {
      'it': '4.9',
      'en': '',
    },
    'x63wxfw1': {
      'it': '/5',
      'en': '',
    },
    'tm1fw9cu': {
      'it': 'EXCELENT DRIVER',
      'en': '',
    },
    'wsa068xh': {
      'it': 'Mitsubishi',
      'en': '',
    },
    'odwco276': {
      'it': 'sedan',
      'en': '',
    },
    'bs54iztb': {
      'it': 'Car Number',
      'en': '',
    },
    '44gb64lo': {
      'it': 'GR 678-UVWX',
      'en': '',
    },
    'w65gf1kl': {
      'it': 'Home',
      'en': '',
    },
    'e0uviq4r': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'e0l3887c': {
      'it': 'Edit',
      'en': '',
    },
    'u52b2zie': {
      'it': '15',
      'en': '',
    },
    'x19cowsi': {
      'it': 'miles',
      'en': '',
    },
    'ws91ksrt': {
      'it': 'Office',
      'en': '',
    },
    'mdfmq71j': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    '70y32tfh': {
      'it': 'Edit',
      'en': '',
    },
    'swune757': {
      'it': 'Cancel Ride',
      'en': '',
    },
    'gbceakr8': {
      'it': 'Home',
      'en': '',
    },
  },
  // CancelTaxiBooking
  {
    'asgm1uc0': {
      'it': 'Cancel Taxi Booking',
      'en': '',
    },
    'i04oqg7j': {
      'it': 'Please select the reason for cancellations:',
      'en': '',
    },
    'dtqjgfd9': {
      'it': 'Schedule Change',
      'en': '',
    },
    'qpncdrob': {
      'it': 'Book Another Cab',
      'en': '',
    },
    '3669u23q': {
      'it': 'Found a better alternative',
      'en': '',
    },
    'xxre3vx2': {
      'it': 'Driver is taking too long',
      'en': '',
    },
    'amsv34zp': {
      'it': 'My Reason is not listed',
      'en': '',
    },
    'i8jwobyu': {
      'it': 'Other',
      'en': '',
    },
    'hoyfza1a': {
      'it': 'Other',
      'en': '',
    },
    'd8osz3es': {
      'it': 'Enter your Reason',
      'en': '',
    },
    'r5jeckgt': {
      'it': 'Cancel Ride',
      'en': '',
    },
    '1h2r22er': {
      'it': 'Home',
      'en': '',
    },
  },
  // InWay
  {
    'oo88mfgx': {
      'it': 'in the way',
      'en': '',
    },
    'bwdvk1m0': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'pcc5epxf': {
      'it': '4.9',
      'en': '',
    },
    's4imrlth': {
      'it': '/5',
      'en': '',
    },
    'n7mlgsik': {
      'it': 'EXCELENT DRIVER',
      'en': '',
    },
    'glno420l': {
      'it': 'Mitsubishi',
      'en': '',
    },
    'vxjfqtp2': {
      'it': 'sedan',
      'en': '',
    },
    'wokm90sq': {
      'it': 'Car Number',
      'en': '',
    },
    'y90t23rx': {
      'it': 'GR 678-UVWX',
      'en': '',
    },
    'esai3ftf': {
      'it': 'Use in Case of Emergency',
      'en': '',
    },
    'qiicmo9k': {
      'it': 'call police\nControl Room',
      'en': '',
    },
    '9ibaeypf': {
      'it': 'Alert Your\nEmergency Contacts',
      'en': '',
    },
    'at0bp6qi': {
      'it': 'Company Tracks Location Data for a Safer and Smooth Ride',
      'en': '',
    },
    'nuwgi0ng': {
      'it': 'Home',
      'en': '',
    },
  },
  // EmergencyContact
  {
    'iimiekb7': {
      'it': 'Emergency Contact',
      'en': '',
    },
    'xeykggn6': {
      'it': 'Select All',
      'en': '',
    },
    'dul8n9uc': {
      'it': 'Robert Alexander',
      'en': '',
    },
    'vsd2kxnm': {
      'it': 'Jane Alexander',
      'en': '',
    },
    '3t5n151u': {
      'it': 'Arlene McCoy',
      'en': '',
    },
    '9d1a8mxf': {
      'it': 'Joshua Doe',
      'en': '',
    },
    '69h1zzem': {
      'it': 'Robert Alexander',
      'en': '',
    },
    'ogm12d0v': {
      'it': 'Send Alert',
      'en': '',
    },
    '1osfhjvx': {
      'it': 'Add New Contact',
      'en': '',
    },
    '4zf29gok': {
      'it': 'Home',
      'en': '',
    },
  },
  // ChatPage
  {
    'vzqtugdy': {
      'it':
          'Lorem Ipsum is simply dummy text of the\nprinting and typesetting industry.',
      'en': '',
    },
    '7yfwihbu': {
      'it': 'Younes Ashour',
      'en': '',
    },
    '2800f71q': {
      'it': '08:04 pm',
      'en': '',
    },
    'bcl4spo3': {
      'it':
          'Lorem Ipsum is simply dummy text of the\nprinting and typesetting industry.',
      'en': '',
    },
    'y2c1l263': {
      'it': '08:04 pm',
      'en': '',
    },
    '54zjxai7': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'cuy44srr': {
      'it': 'Younes Ashour',
      'en': '',
    },
    '4rmj2kt7': {
      'it': '08:05 pm',
      'en': '',
    },
    'jnblz8q4': {
      'it':
          'Lorem Ipsum is simply dummy text of the\nprinting and typesetting industry.',
      'en': '',
    },
    '5kgmnwil': {
      'it': '08:08 pm',
      'en': '',
    },
    'ibdhjspi': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'wbao3jui': {
      'it':
          'Lorem Ipsum is simply dummy text of the\nprinting and typesetting industry.',
      'en': '',
    },
    'p9z1dir3': {
      'it': 'Younes Ashour',
      'en': '',
    },
    'zsffsfrc': {
      'it': '08:04 pm',
      'en': '',
    },
    'ejkl4vmf': {
      'it': '08:08 pm',
      'en': '',
    },
    'ullf9uhq': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'z65tm92s': {
      'it': 'Younes Ashour',
      'en': '',
    },
    'tuuhj6g1': {
      'it': 'Online',
      'en': '',
    },
    '1d310pb2': {
      'it': 'Type a message here...',
      'en': '',
    },
    'dsik4b8s': {
      'it': 'Home',
      'en': '',
    },
  },
  // ArrivedAtDestination
  {
    'a99nxulu': {
      'it': 'in the way',
      'en': '',
    },
    '2lme9ia4': {
      'it': 'Arrived At Destination',
      'en': '',
    },
    '7lb4k3id': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'sh2tmjj8': {
      'it': 'Pay Cash',
      'en': '',
    },
    'yoknkgez': {
      'it': '12.5',
      'en': '',
    },
    'r737mwaa': {
      'it': 'Home',
      'en': '',
    },
  },
  // RateDriver
  {
    '0aw0feqm': {
      'it': 'Rate Driver',
      'en': '',
    },
    '4qtnakrq': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    '51rq3per': {
      'it': '4.9',
      'en': '',
    },
    '8cm88jng': {
      'it': '/5',
      'en': '',
    },
    'o3lf41nw': {
      'it': 'EXCELENT DRIVER',
      'en': '',
    },
    'a7zt4trz': {
      'it': 'Mitsubishi',
      'en': '',
    },
    'be1bt9ce': {
      'it': 'sedan',
      'en': '',
    },
    'g7jl5ist': {
      'it': 'Car Number',
      'en': '',
    },
    'n4nglkli': {
      'it': 'GR 678-UVWX',
      'en': '',
    },
    'uo2nbvqq': {
      'it': 'How was your trip with',
      'en': '',
    },
    '90h6d0aw': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'x9wui23y': {
      'it': 'Your overall rating',
      'en': '',
    },
    'ece70cmq': {
      'it': 'Add detailed review',
      'en': '',
    },
    '3j4ywsz7': {
      'it': 'Enter here',
      'en': '',
    },
    '78yqn3ma': {
      'it': 'Submit',
      'en': '',
    },
    'ykyfov1m': {
      'it': 'Home',
      'en': '',
    },
  },
  // UserMyAccount
  {
    '6ww5yan2': {
      'it': 'My Account',
      'en': '',
    },
    'x12jrkhn': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'nguaeuo0': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    '4dhm5out': {
      'it': 'Transfer to driver account',
      'en': '',
    },
    '5zuxeody': {
      'it': 'My Bookings',
      'en': '',
    },
    'lyu5a0nz': {
      'it': 'Manage Address',
      'en': '',
    },
    'bcd81a8l': {
      'it': 'Emergency Contact',
      'en': '',
    },
    'cw2f994n': {
      'it': 'Settings',
      'en': '',
    },
    'rxc0cy8y': {
      'it': 'Password Manager',
      'en': '',
    },
    '24emxp1y': {
      'it': 'Notifications',
      'en': '',
    },
    'oq4znf2z': {
      'it': 'Light Mode',
      'en': '',
    },
    'j2l00slb': {
      'it': 'Dark Mode',
      'en': '',
    },
    'swjsuppy': {
      'it': 'Privacy Policy',
      'en': '',
    },
    'i7j9hx73': {
      'it': 'Log out',
      'en': '',
    },
    'a2pvflte': {
      'it': 'Admin',
      'en': '',
    },
    'nnuuegg0': {
      'it': '(Big screen only)',
      'en': '',
    },
    'vq670x28': {
      'it': 'Home',
      'en': '',
    },
  },
  // HelpCenter
  {
    'x1fxr3bt': {
      'it': 'Help Center',
      'en': '',
    },
    'va3lqrc4': {
      'it': 'Search',
      'en': '',
    },
    'f7llfb54': {
      'it': 'FAQ',
      'en': '',
    },
    'rjf8iw0x': {
      'it': 'Is this social media app free to use?',
      'en': '',
    },
    'e886ajc1': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur adipiscing\nelit. sed do eiusmod tempor incididunt ut labore et\ndolore magna aliqua.',
      'en': '',
    },
    'aqs10u0u': {
      'it': 'How can I unfollow a user?',
      'en': '',
    },
    't4jmbel2': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur adipiscing\nelit. sed do eiusmod tempor incididunt ut labore et\ndolore magna aliqua.',
      'en': '',
    },
    '016a5qmt': {
      'it': 'How can I stay updated on new features?',
      'en': '',
    },
    'fgiqqh3i': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur adipiscing\nelit. sed do eiusmod tempor incididunt ut labore et\ndolore magna aliqua.',
      'en': '',
    },
    'cv7trosi': {
      'it': 'HOW can I verify my account on this app?',
      'en': '',
    },
    '1ugel491': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur adipiscing\nelit. sed do eiusmod tempor incididunt ut labore et\ndolore magna aliqua.',
      'en': '',
    },
    'xa9y4tvw': {
      'it': 'How do I contact customer support?',
      'en': '',
    },
    '3st72w15': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur adipiscing\nelit. sed do eiusmod tempor incididunt ut labore et\ndolore magna aliqua.',
      'en': '',
    },
    '5lxqixdn': {
      'it': 'What if I encounter technical problems?',
      'en': '',
    },
    'xpc1sigw': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur adipiscing\nelit. sed do eiusmod tempor incididunt ut labore et\ndolore magna aliqua.',
      'en': '',
    },
    'prx0sugp': {
      'it': 'How to add app review?',
      'en': '',
    },
    'vvi6avdn': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur adipiscing\nelit. sed do eiusmod tempor incididunt ut labore et\ndolore magna aliqua.',
      'en': '',
    },
    'hh2c5m2j': {
      'it': 'Contact Us',
      'en': '',
    },
    'cpygft7p': {
      'it': 'Customer Service',
      'en': '',
    },
    'tf6ybkvg': {
      'it': 'WhatsApp',
      'en': '',
    },
    '8l76bb9a': {
      'it': 'Website',
      'en': '',
    },
    '11tv3zpz': {
      'it': 'Facebook',
      'en': '',
    },
    'easj403z': {
      'it': 'X.com',
      'en': '',
    },
    '943mrrsi': {
      'it': 'Instagram',
      'en': '',
    },
    '9g7oc479': {
      'it': 'Home',
      'en': '',
    },
  },
  // ManageAccount
  {
    'esmtgcce': {
      'it': 'Your Profile',
      'en': '',
    },
    'z2tcpx3s': {
      'it': 'Name',
      'en': '',
    },
    '26d6jdax': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'qxs4ihno': {
      'it': 'Phone Number',
      'en': '',
    },
    'aksoij71': {
      'it': '+201090229396',
      'en': '',
    },
    'ugrrre9y': {
      'it': 'Change',
      'en': '',
    },
    'yv78kaw3': {
      'it': 'DOB',
      'en': '',
    },
    't4tc1wqd': {
      'it': '08/05/2025',
      'en': '',
    },
    'x8lgbgik': {
      'it': 'Gender',
      'en': '',
    },
    'up4bre9k': {
      'it': 'Male',
      'en': '',
    },
    '27gbip7i': {
      'it': 'Select...',
      'en': '',
    },
    'z2sr03o9': {
      'it': 'Search...',
      'en': '',
    },
    'w3hpbyc8': {
      'it': 'Female',
      'en': '',
    },
    '5gqsrdwp': {
      'it': 'Male',
      'en': '',
    },
    '7hdabwsl': {
      'it': 'save',
      'en': '',
    },
    'h4tyq540': {
      'it': 'Home',
      'en': '',
    },
  },
  // PasswordManager
  {
    'zy8wz6xw': {
      'it': 'Password Manager',
      'en': '',
    },
    'd145l99p': {
      'it': 'Current Password',
      'en': '',
    },
    '7krc767j': {
      'it': '************',
      'en': '',
    },
    's2ib1qov': {
      'it': 'Forgot Password?',
      'en': '',
    },
    'rfy91qv8': {
      'it': 'New Password',
      'en': '',
    },
    'yligah02': {
      'it': '************',
      'en': '',
    },
    'gkpiat29': {
      'it': 'confirm New Password',
      'en': '',
    },
    'p72pdofe': {
      'it': '************',
      'en': '',
    },
    'btjqxz1y': {
      'it': 'Update Password',
      'en': '',
    },
    'oxvq94e1': {
      'it': 'Home',
      'en': '',
    },
  },
  // PaymentMethodsPage
  {
    'a50rynnz': {
      'it': 'Payment methods',
      'en': '',
    },
    'i4o4tf3y': {
      'it': 'Payment methods',
      'en': '',
    },
    'yhwkulpg': {
      'it': 'Default method',
      'en': '',
    },
    '27d5m4xl': {
      'it': '**** **** **** 1234',
      'en': '',
    },
    'ah4lohkv': {
      'it': '**** **** **** 1122',
      'en': '',
    },
    'ug16y7pj': {
      'it': '**** **** **** 0123',
      'en': '',
    },
    'lmdhny83': {
      'it': '1234',
      'en': '',
    },
    'n3um2r6d': {
      'it': 'Add new',
      'en': '',
    },
    't4cfmsvm': {
      'it': 'Payment methods',
      'en': '',
    },
    'j49qfgjo': {
      'it': 'OrangePay',
      'en': '',
    },
    'zy3pav7n': {
      'it': 'Paypal',
      'en': '',
    },
    'fatxnuag': {
      'it': 'Paypal',
      'en': '',
    },
    'tzibeqnx': {
      'it': 'Add new',
      'en': '',
    },
    'y2f815nn': {
      'it': 'Home',
      'en': '',
    },
  },
  // PrivacyPolicy
  {
    'bmswasfe': {
      'it': 'Privacy Policy',
      'en': '',
    },
    'sns83vsa': {
      'it': 'Cancelation Policy',
      'en': '',
    },
    '5x7b4hbu': {
      'it':
          'SUNU TAXI collects and processes only the personal data necessary to provide access to the application and to connect passengers with drivers. By using the application, you consent to the collection of identification data, contact details, location data and technical information about your device for service provision, safety, support and statistical purposes.',
      'en': '',
    },
    'qlijjpp6': {
      'it': 'Data controller',
      'en': '',
    },
    '1ldoynlz': {
      'it':
          '\nThe data controller is MECTRANS, Agrement N°DK 06-06-00440 MEF, BP 17 277 / Dakar Liberté, Tel: +221 33 834 71 71, Fax: +221 33 824 51 06, Email: mectrans@mectrans.sn.',
      'en': '',
    },
    'tp0r94l1': {
      'it':
          'POLITIQUE DE CONFIDENTIALITÉ\n\n1-Dispositions générales\nLa présente politique régit le traitement et la protection des données personnelles des utilisateurs de la plateforme SUNU TAXI, en application de la loi n°2008-12 du 25 Janvier 2008 sur la protection des données à caractère personnel.\nElle définit également leurs droits et le point de contact pour obtenir plus d’informations sur le traitement que nous opérons.\n2-Quels sont nos principes de traitement des données ?\nNous nous engageons à respecter les principes de protection des données suivants :\n-Le traitement est juste, légitime et transparent\n-Le traitement est limité à l’objectif\n-Le traitement est effectué avec le minimum de données\n-Le traitement est limité à une période de temps\n3-Qui sont les responsables du traitement que nous opérons ?\nCette politique de protection s’applique aux traitements de données personnelles par la MECTRANS, agissant en tant que responsable de traitement.\n4-Quelles données collectons-nous ?\nPour mieux vous servir, nous collectons les données ci-après :\n-Nom, numéro de téléphone, WhatsApp, adresse e-mail (si fournie)\n-Détails de la course : itinéraire, date, heure, coût, mode de paiement\n-Informations techniques : données de l\'appareil, adresse IP, journaux d\'utilisation\n5-Comment utilisons-nous vos données ?\nLa MECTRANS utilise les données personnelles aux fins suivantes :\nPour créer et gérer votre profil\nPour traiter les commandes de courses et informer les chauffeurs\nPour communiquer via WhatsApp et/ou d\'autres applications de messagerie\nPour vous contacter concernant le service et l\'assistance\nPour nous conformer aux prescriptions légales en vigueur.\n6-Comment vos données sont-elles partagées ?\nDans le cadre du service offert, les données personnelles peuvent être transférées :\n-aux chauffeurs pour effectuer les courses\n-aux partenaires techniques pour le fonctionnement de l\'application (hébergement, assistance pour l\'application de messagerie, etc.)\n-aux organismes étatiques, si la loi l\'exige.\nNous ne vendons pas vos données et nous ne les partageons pas avec des annonceurs tiers.\n7-Comment vos données sont-elles protégées ?\nNous mettons en œuvre des mesures techniques et organisationnelles adéquates pour protéger raisonnablement vos informations contre l’accès non autorisé ou accidentel, la perte, l’altération, la divulgation ou la destruction.\nSeuls les employés et les sous-traitants de la MECTRANS ont accès aux données, et ce, uniquement dans le cadre de leurs fonctions.\n8-Comment vos données sont-elles conservées ?\nNous conservons vos données uniquement pendant la durée nécessaire aux fins susmentionnées conformément aux exigences légales.\n9-Quels sont vos droits ?\nDans le cadre du traitement de vos données, vous avez : \n-un droit à l’information\n-un droit d’accès \n-un droit de rectification et de suppression\n-un droit d’opposition\n-un droit au retrait de votre consentement\n10-Modification de la politique de confidentialité\nLA MECTRANS se réserve le droit de modifier sa politique de confidentialité. La nouvelle version entre en vigueur dès sa publication sur le site web ou dans l\'application.\n11-Comment nous contacter ?\nPour toute question relative au traitement de vos données personnelles, veuillez nous contacter par cette adresse suivante : mectrans@orange.sn\n\n',
      'en': '',
    },
    '5m62x5zw': {
      'it': 'Home',
      'en': '',
    },
  },
  // ManageAddress
  {
    'udxzf361': {
      'it': 'Manage Address',
      'en': '',
    },
    'nd5n8bov': {
      'it': 'Home',
      'en': '',
    },
    'wwbq1jcz': {
      'it': '1901 Thornridge Cir. Shiloh, Hawaii 81063',
      'en': '',
    },
    'h1anc9v7': {
      'it': 'Office',
      'en': '',
    },
    'povzmqjg': {
      'it': '4517 Washington Ave. Manchester, Kentu...',
      'en': '',
    },
    '8me98tip': {
      'it': 'Parents House',
      'en': '',
    },
    '2l9c9wl5': {
      'it': '1901 Thornridge Cir. Shiloh, Hawaii 81063',
      'en': '',
    },
    'vs2jwzh6': {
      'it': 'Home',
      'en': '',
    },
    'mym7r24m': {
      'it': '8502 Preston Rd. Inglewood, Maine 98380',
      'en': '',
    },
    'epqx00qq': {
      'it': 'Add New Address',
      'en': '',
    },
    'qfovp9yj': {
      'it': 'Apply',
      'en': '',
    },
    'e1bhsvka': {
      'it': 'Home',
      'en': '',
    },
  },
  // AddAddress
  {
    'rechun8m': {
      'it': 'Add Address',
      'en': '',
    },
    'wkyeluib': {
      'it': 'Confirm Location',
      'en': '',
    },
    'npvxftbs': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'gbj5mjcl': {
      'it': 'Home',
      'en': '',
    },
  },
  // UserWallet
  {
    'bpwl2v7r': {
      'it': 'Wallet',
      'en': '',
    },
    'mlc6gs2h': {
      'it': 'Wallet Balance',
      'en': '',
    },
    '6deytmn3': {
      'it': '₣',
      'en': '',
    },
    'saaxbmfs': {
      'it': '1200.00',
      'en': '',
    },
    '7kntk3an': {
      'it': 'Add Money',
      'en': '',
    },
    'v0t3c6rl': {
      'it': 'Today',
      'en': '',
    },
    'abquxtlk': {
      'it': 'Money Added to Wallet',
      'en': '',
    },
    '8a0mqwp9': {
      'it': '+',
      'en': '',
    },
    'e9bn0ih3': {
      'it': '₣',
      'en': '',
    },
    '83jh8h0c': {
      'it': '1200.00',
      'en': '',
    },
    'y6nn8ze8': {
      'it': '24 Seotember | 7:30 AM',
      'en': '',
    },
    '11lh08f8': {
      'it': 'Balance \$12,000.00',
      'en': '',
    },
    'uz28tlr4': {
      'it': 'Yesterday',
      'en': '',
    },
    'ek482or3': {
      'it': 'Booking No #34234',
      'en': '',
    },
    '26bvsxjd': {
      'it': '+',
      'en': '',
    },
    'kcha81yz': {
      'it': '₣',
      'en': '',
    },
    '1d2fov0p': {
      'it': '500.00',
      'en': '',
    },
    '383xo8ue': {
      'it': '23 Seotember 5:30 AM',
      'en': '',
    },
    'iy5zg0il': {
      'it': 'Balance Sl 1,250.00',
      'en': '',
    },
    '3kixpz6j': {
      'it': '22 September 2025',
      'en': '',
    },
    'qv6i205b': {
      'it': 'Refund for Booking #34234',
      'en': '',
    },
    '5vic75p2': {
      'it': '+',
      'en': '',
    },
    'yq8kdabd': {
      'it': '₣',
      'en': '',
    },
    '1c14wve8': {
      'it': '4000.00',
      'en': '',
    },
    '1o5y49iv': {
      'it': '22 Seotember | 6:30 AM',
      'en': '',
    },
    'mlp9a8y1': {
      'it': 'Balance \$12,000.00',
      'en': '',
    },
    'ugsm5ejc': {
      'it': 'Home',
      'en': '',
    },
  },
  // UserAddMoney
  {
    'b8y75xpk': {
      'it': 'Add Money',
      'en': '',
    },
    'jc8bs3x7': {
      'it': 'Wallet Balance',
      'en': '',
    },
    '8j8b3kty': {
      'it': '₣',
      'en': '',
    },
    'h3drxt8z': {
      'it': '1200.00',
      'en': '',
    },
    '7nugka3g': {
      'it': '+ ₣100',
      'en': '',
    },
    '6va9oxrg': {
      'it': '+ ₣200',
      'en': '',
    },
    'ea4p44n3': {
      'it': '+ ₣500',
      'en': '',
    },
    'ku68b9hq': {
      'it': '+ ₣1000',
      'en': '',
    },
    'sdgqkove': {
      'it': '+ ₣2000',
      'en': '',
    },
    'l33h7cuz': {
      'it': '+ ₣3000',
      'en': '',
    },
    'asq29rcv': {
      'it': '+ ₣4000',
      'en': '',
    },
    'fw879sq5': {
      'it': '+ ₣5000',
      'en': '',
    },
    '2xqszb88': {
      'it': '+ ₣6000',
      'en': '',
    },
    'krxro3i7': {
      'it': 'Enter Arnount',
      'en': '',
    },
    'qx79kgpf': {
      'it': 'Add Money',
      'en': '',
    },
    'b91vwthk': {
      'it': 'Home',
      'en': '',
    },
  },
  // EditingEmergencyContact
  {
    'h9ap2gxg': {
      'it': 'Emergency Contact',
      'en': '',
    },
    'x1e8bysn': {
      'it': 'Select All',
      'en': '',
    },
    'mse436bl': {
      'it': 'Robert Alexander',
      'en': '',
    },
    'm3kvj82p': {
      'it': 'Jane Alexander',
      'en': '',
    },
    '889e0y4g': {
      'it': 'Arlene McCoy',
      'en': '',
    },
    'q6yfypm2': {
      'it': 'Joshua Doe',
      'en': '',
    },
    '4i2olnve': {
      'it': 'Robert Alexander',
      'en': '',
    },
    'adk58ce1': {
      'it': 'Add New Contact',
      'en': '',
    },
    'tcwk0bcj': {
      'it': 'Home',
      'en': '',
    },
  },
  // UserNotificationsPage
  {
    '94ou06fo': {
      'it': 'Notifications',
      'en': '',
    },
    'gwslncvf': {
      'it': 'Sales up to 70%',
      'en': '',
    },
    'p8w2kydf': {
      'it': 'Now',
      'en': '',
    },
    '69alm0vx': {
      'it': 'Lorem Ipsum is samply dummy text ot\nthe printing and typesetting',
      'en': '',
    },
    '7vwj1w40': {
      'it': 'Limited offer',
      'en': '',
    },
    '0unj7ee8': {
      'it': '30m',
      'en': '',
    },
    '8dmzw7ev': {
      'it': 'Lorem Ipsum is samply dummy text ot\nthe printing and typesetting',
      'en': '',
    },
    'afy1w2cq': {
      'it': 'your Packaqe has arri...',
      'en': '',
    },
    's6ji9gyc': {
      'it': '3h',
      'en': '',
    },
    'f6f77kt1': {
      'it': 'Lorem Ipsum is samply dummy text ot\nthe printing and typesetting',
      'en': '',
    },
    'da6x1ei4': {
      'it': 'Limited offer',
      'en': '',
    },
    'gr6xne33': {
      'it': '1d',
      'en': '',
    },
    '33itx84y': {
      'it': 'Lorem Ipsum is samply dummy text ot\nthe printing and typesetting',
      'en': '',
    },
    'a7pgb44i': {
      'it': 'your Packaqe has arri...',
      'en': '',
    },
    'mr2fskgq': {
      'it': '2d',
      'en': '',
    },
    '7uamn3wa': {
      'it': 'Lorem Ipsum is samply dummy text ot\nthe printing and typesetting',
      'en': '',
    },
    'awzn4n7j': {
      'it': 'Home',
      'en': '',
    },
  },
  // UserBookings
  {
    'ihcii959': {
      'it': 'Bookings',
      'en': '',
    },
    'p5caz7fb': {
      'it': 'Active',
      'en': '',
    },
    'y58nbw55': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    '7550k2qn': {
      'it': '4.9',
      'en': '',
    },
    'yarrhndy': {
      'it': '/5',
      'en': '',
    },
    'm8c3hidt': {
      'it': 'Mitsubishi',
      'en': '',
    },
    't7ygiqzj': {
      'it': 'sedan',
      'en': '',
    },
    'xaxgxuke': {
      'it': '4.5 Mile',
      'en': '',
    },
    'ofov7xfb': {
      'it': '4 mins',
      'en': '',
    },
    '2oy69il3': {
      'it': '₣6.00',
      'en': '',
    },
    '8eu4gaqk': {
      'it': 'Date & Time',
      'en': '',
    },
    'ip4ienno': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    'mpxkcec5': {
      'it': 'Home',
      'en': '',
    },
    '5tiplfb3': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'izdpitcd': {
      'it': 'Office',
      'en': '',
    },
    '35ksf9w3': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    'bgfecmwt': {
      'it': 'Car Number',
      'en': '',
    },
    'rjsj492p': {
      'it': 'GR 678-UVWX',
      'en': '',
    },
    '8ubjt80c': {
      'it': 'Cancel',
      'en': '',
    },
    '1aip92m6': {
      'it': 'Reschedule',
      'en': '',
    },
    'rine892i': {
      'it': 'Completed',
      'en': '',
    },
    'raouj4x3': {
      'it': 'Younes',
      'en': '',
    },
    'e2ohx3b7': {
      'it': '4.0',
      'en': '',
    },
    'a1885x4q': {
      'it': '/5',
      'en': '',
    },
    'e1hvdu3z': {
      'it': 'Toyota',
      'en': '',
    },
    'zhg1gsrq': {
      'it': 'sedan',
      'en': '',
    },
    'wjgegj0a': {
      'it': '4.5 Mile',
      'en': '',
    },
    'g6yeed5n': {
      'it': '4 mins',
      'en': '',
    },
    'kkqbs0os': {
      'it': '\$6.00',
      'en': '',
    },
    'bjxuehoj': {
      'it': 'Date & Time',
      'en': '',
    },
    'uh29i951': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    '1mjenp1v': {
      'it': 'Home',
      'en': '',
    },
    '85s2308n': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    '0okxw5p5': {
      'it': 'Office',
      'en': '',
    },
    'hga776i4': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    'o12fjnel': {
      'it': 'Car Number',
      'en': '',
    },
    'd13uslcy': {
      'it': 'GR 678-UVWX',
      'en': '',
    },
    'pu5d7wts': {
      'it': 'Aya Mohamed',
      'en': '',
    },
    'fd49qpen': {
      'it': '4.0',
      'en': '',
    },
    'f8fjsof9': {
      'it': '/5',
      'en': '',
    },
    '0g34qwok': {
      'it': 'BYD',
      'en': '',
    },
    'gp0l9kim': {
      'it': 'sedan',
      'en': '',
    },
    'l5k27hg6': {
      'it': '4.5 Mile',
      'en': '',
    },
    'jhrsemi0': {
      'it': '4 mins',
      'en': '',
    },
    'bnqc0ajo': {
      'it': '\$6.00',
      'en': '',
    },
    'bbbzv87b': {
      'it': 'Date & Time',
      'en': '',
    },
    'yjqflbxt': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    '98e9otj2': {
      'it': 'Home',
      'en': '',
    },
    'cmb4asd1': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'ufadea4t': {
      'it': 'Office',
      'en': '',
    },
    '0znv6rs8': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    'hvdtn2ga': {
      'it': 'Car Number',
      'en': '',
    },
    'tfdsonen': {
      'it': 'GR 678-UVWX',
      'en': '',
    },
    '9e2om1aa': {
      'it': 'Ahmed',
      'en': '',
    },
    'kx9zjq6z': {
      'it': '4.0',
      'en': '',
    },
    'jvumo4kh': {
      'it': '/5',
      'en': '',
    },
    'htwdt0ya': {
      'it': 'Renault',
      'en': '',
    },
    '2q7rll5b': {
      'it': 'sedan',
      'en': '',
    },
    'y79zczjs': {
      'it': '4.5 Mile',
      'en': '',
    },
    'drpv5vc1': {
      'it': '4 mins',
      'en': '',
    },
    '4dvb9x17': {
      'it': '\$6.00',
      'en': '',
    },
    '1vmfhcgw': {
      'it': 'Date & Time',
      'en': '',
    },
    'uxejp7rv': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    'x2xl97i2': {
      'it': 'Home',
      'en': '',
    },
    'cxgz9smn': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'ng0c2knd': {
      'it': 'Office',
      'en': '',
    },
    'gxc13528': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    '098yn062': {
      'it': 'Car Number',
      'en': '',
    },
    '8rozzvc9': {
      'it': 'GR 678-UVWX',
      'en': '',
    },
    'twljsj5h': {
      'it': 'Cancelled',
      'en': '',
    },
    'p343xoy0': {
      'it': 'Cancelled by Driver',
      'en': '',
    },
    '2bgt8dj3': {
      'it': 'Ahmed',
      'en': '',
    },
    'xi90tktk': {
      'it': '4.0',
      'en': '',
    },
    'k8xbmdev': {
      'it': '/5',
      'en': '',
    },
    'd7of8lyb': {
      'it': 'Renault',
      'en': '',
    },
    'ftpazb22': {
      'it': 'sedan',
      'en': '',
    },
    'v2rg91gq': {
      'it': '4.5 Mile',
      'en': '',
    },
    'a1tbfslc': {
      'it': '4 mins',
      'en': '',
    },
    'crbwdcnv': {
      'it': '\$6.00',
      'en': '',
    },
    'omj48g8m': {
      'it': 'Date & Time',
      'en': '',
    },
    '8zqb536i': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    'yowq3kh1': {
      'it': 'Home',
      'en': '',
    },
    'eoer1w6c': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    '9cm9ubwj': {
      'it': 'Office',
      'en': '',
    },
    'ue2rju11': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    'kz4v8f8f': {
      'it': 'Car Number',
      'en': '',
    },
    'aswej0z2': {
      'it': 'GR 678-UVWX',
      'en': '',
    },
    'arvt888r': {
      'it': 'Cancelled by You',
      'en': '',
    },
    '9gr4820t': {
      'it': 'Aya Mohamed',
      'en': '',
    },
    'z96nixkt': {
      'it': '4.0',
      'en': '',
    },
    'q41ovgt4': {
      'it': '/5',
      'en': '',
    },
    '2rpgvl7u': {
      'it': 'BYD',
      'en': '',
    },
    'ga7wt343': {
      'it': 'sedan',
      'en': '',
    },
    'b110jh1t': {
      'it': '4.5 Mile',
      'en': '',
    },
    'd6ue4zuq': {
      'it': '4 mins',
      'en': '',
    },
    'iybg5tvr': {
      'it': '\$6.00',
      'en': '',
    },
    '67d1y5b0': {
      'it': 'Date & Time',
      'en': '',
    },
    'dwg10x8x': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    '5dtcooug': {
      'it': 'Home',
      'en': '',
    },
    'j336vtip': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'qj549yxh': {
      'it': 'Office',
      'en': '',
    },
    'mwgep3ej': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    'lzluexav': {
      'it': 'Car Number',
      'en': '',
    },
    'kq41drvr': {
      'it': 'GR 678-UVWX',
      'en': '',
    },
    '2dvx0bjs': {
      'it': 'Cancelled by You',
      'en': '',
    },
    'nwwmwabt': {
      'it': 'Younes',
      'en': '',
    },
    '6qcrvqc9': {
      'it': '4.0',
      'en': '',
    },
    'aqsvg45v': {
      'it': '/5',
      'en': '',
    },
    '6g1mz3yp': {
      'it': 'Toyota',
      'en': '',
    },
    'nqx0s297': {
      'it': 'sedan',
      'en': '',
    },
    'jukf3cf4': {
      'it': '4.5 Mile',
      'en': '',
    },
    'nyc8ba86': {
      'it': '4 mins',
      'en': '',
    },
    'afrlwaqv': {
      'it': '\$6.00',
      'en': '',
    },
    'l3kk4vms': {
      'it': 'Date & Time',
      'en': '',
    },
    'm0veybpu': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    'xkqf7ceq': {
      'it': 'Home',
      'en': '',
    },
    't74w982g': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    '1ncd4tb8': {
      'it': 'Office',
      'en': '',
    },
    '3q8scump': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    '2jgq0k0q': {
      'it': 'Car Number',
      'en': '',
    },
    'vq36io5z': {
      'it': 'GR 678-UVWX',
      'en': '',
    },
    'myd3c9hl': {
      'it': 'Home',
      'en': '',
    },
  },
  // SplashScreenDriver
  {
    '2b6kd1ta': {
      'it': 'MEC\nTRANS',
      'en': '',
    },
    'ibeuq9b8': {
      'it': 'Driver',
      'en': '',
    },
    'bhxunbmn': {
      'it': 'Home',
      'en': '',
    },
  },
  // OnboardingDriver
  {
    'o12nzthj': {
      'it': 'Skip',
      'en': '',
    },
    'qy73qwar': {
      'it': 'Get Onboard and Start\n',
      'en': '',
    },
    'yxhpmsc3': {
      'it': 'Accepting Rides Instantly',
      'en': '',
    },
    'pxmlmi6x': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur\nadipiscing elit, sed do eiusmod tempor incididunt',
      'en': '',
    },
    'bt0z9c7e': {
      'it': 'Skip',
      'en': '',
    },
    'btfskpcr': {
      'it': 'Effortlessly Monitor Your\n',
      'en': '',
    },
    '3u7vr6wc': {
      'it': 'Booking Schedule.',
      'en': '',
    },
    '0xjjcx0o': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur\nadipiscing elit, sed do eiusmod tempor incididunt',
      'en': '',
    },
    'ofp2ymns': {
      'it': 'Keep Tabs on ',
      'en': '',
    },
    'tt5ej5iu': {
      'it': 'Your Earnings\n',
      'en': '',
    },
    'x0yoe1wu': {
      'it': 'with Ease',
      'en': '',
    },
    'xe90xuuy': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur\nadipiscing elit, sed do eiusmod tempor incididunt',
      'en': '',
    },
    'lly1db3g': {
      'it': 'Home',
      'en': '',
    },
  },
  // GetStartedDriver
  {
    'n4po3a6y': {
      'it': 'Earn Money ',
      'en': '',
    },
    'z6myz02q': {
      'it': 'MECTRANS',
      'en': '',
    },
    'wy6zia8d': {
      'it':
          'Lorem ipsum dolor sit amet, consectetur\nadipiscing elit, sed do eiusmod tempor incididunt',
      'en': '',
    },
    '813ctsi8': {
      'it': 'Let\'s Get Started',
      'en': '',
    },
    'i8z34pkb': {
      'it': 'Already have an account? ',
      'en': '',
    },
    'nt2p8bbr': {
      'it': 'Sign In',
      'en': '',
    },
    '3lmnscfu': {
      'it': 'Home',
      'en': '',
    },
  },
  // LoginDriver
  {
    '690nljx9': {
      'it': 'Sign In',
      'en': '',
    },
    'a5hacej6': {
      'it': 'Hi! Welcome back. you\'ve been missed',
      'en': '',
    },
    'jbxnep2v': {
      'it': 'Email',
      'en': '',
    },
    '0kfkghqt': {
      'it': 'example@gmail.com',
      'en': '',
    },
    'jxtd54fr': {
      'it': 'Password',
      'en': '',
    },
    'vbva04xw': {
      'it': '************',
      'en': '',
    },
    'vfb8mc5w': {
      'it': 'Forqot Password?',
      'en': '',
    },
    'hlnxh2h5': {
      'it': 'Sign In',
      'en': '',
    },
    'n2qtkjxc': {
      'it': 'Or sign in with',
      'en': '',
    },
    's63a3f6s': {
      'it': 'Don\'t have an account?',
      'en': '',
    },
    'ix6tratf': {
      'it': ' ',
      'en': '',
    },
    '6v36uld2': {
      'it': 'Sign Up',
      'en': '',
    },
    '8sy9zhmy': {
      'it': 'Home',
      'en': '',
    },
  },
  // NewPasswordDriver
  {
    'k0xcwtvi': {
      'it': 'New Password',
      'en': '',
    },
    'q8fq9i24': {
      'it':
          'Your new password must be different\nfrom previously used passwords.',
      'en': '',
    },
    'pe37i2ur': {
      'it': 'Password',
      'en': '',
    },
    'j08jpwz2': {
      'it': '************',
      'en': '',
    },
    'ipcj97sq': {
      'it': 'Confirm Password',
      'en': '',
    },
    'ctpeb6fs': {
      'it': '************',
      'en': '',
    },
    'lpmshonh': {
      'it': 'Create New Password',
      'en': '',
    },
    '9m49gvpl': {
      'it': 'Home',
      'en': '',
    },
  },
  // VerifyCodeDriver
  {
    'rsuglif1': {
      'it': 'Verify Code',
      'en': '',
    },
    '8849jjr1': {
      'it': 'Please enter the code we just sent to email',
      'en': '',
    },
    'qnn9k2k3': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    'awppgf3v': {
      'it': 'Didn\'t receive OTP?',
      'en': '',
    },
    'wetjxdyf': {
      'it': 'Resend coae',
      'en': '',
    },
    's3cnbpwu': {
      'it': 'Verify',
      'en': '',
    },
    'pq6a2y1z': {
      'it': 'Home',
      'en': '',
    },
  },
  // CreateAccountDriver
  {
    '5gao3yd7': {
      'it': 'Create Account',
      'en': '',
    },
    's3e8o854': {
      'it':
          'Fill your information below or register\nwith your social account.',
      'en': '',
    },
    'd5jqn46p': {
      'it': 'Name',
      'en': '',
    },
    'lunl6guo': {
      'it': 'Ex. John Doe',
      'en': '',
    },
    '098soo34': {
      'it': 'Email',
      'en': '',
    },
    'ouqprre2': {
      'it': 'example@gmail.com',
      'en': '',
    },
    '70dnz6bk': {
      'it': 'Password',
      'en': '',
    },
    'm6w5805s': {
      'it': '************',
      'en': '',
    },
    '9ghu271q': {
      'it': 'Agree with',
      'en': '',
    },
    '404c3kgg': {
      'it': ' ',
      'en': '',
    },
    '3vjilcwo': {
      'it': 'Terms & Condition',
      'en': '',
    },
    'e9rhbp8d': {
      'it': 'Sign Up',
      'en': '',
    },
    'iv9ndo8f': {
      'it': 'Or sign up with',
      'en': '',
    },
    'nwf4f83c': {
      'it': 'Already have an account?',
      'en': '',
    },
    '9nh9i2g5': {
      'it': ' ',
      'en': '',
    },
    'juyqec87': {
      'it': 'Sign In',
      'en': '',
    },
    'hwn98707': {
      'it': 'Home',
      'en': '',
    },
  },
  // CompleteProfileDriver
  {
    '68qyzs0u': {
      'it': 'Complete Your Profile',
      'en': '',
    },
    'kd2xkb8p': {
      'it':
          'Don\'t worry. only you can see your personal\ndata. No one else Will be able to see it.',
      'en': '',
    },
    '085mx4zp': {
      'it': 'Phone Number',
      'en': '',
    },
    'huaitvm1': {
      'it': '+1',
      'en': '',
    },
    '9udo1084': {
      'it': '+1',
      'en': '',
    },
    'uz3zd3nd': {
      'it': 'Search...',
      'en': '',
    },
    'gf8ruu1p': {
      'it': '+1',
      'en': '',
    },
    'mtgv6m0u': {
      'it': '+2',
      'en': '',
    },
    'iob8dila': {
      'it': '+3',
      'en': '',
    },
    'ctsqi23o': {
      'it': '+4',
      'en': '',
    },
    'gql7ww3r': {
      'it': '+5',
      'en': '',
    },
    '5aqguio2': {
      'it': '+6',
      'en': '',
    },
    '1ztyhmqo': {
      'it': '+766',
      'en': '',
    },
    'x96pvyfk': {
      'it': '+966',
      'en': '',
    },
    'ty4eeraa': {
      'it': '+977',
      'en': '',
    },
    'ting8csr': {
      'it': 'Enter Phone Number',
      'en': '',
    },
    '4zyte8nu': {
      'it': 'Gender',
      'en': '',
    },
    'pjgma596': {
      'it': 'Select',
      'en': '',
    },
    'ortrcl5h': {
      'it': 'Search...',
      'en': '',
    },
    'foar9bz0': {
      'it': 'Female',
      'en': '',
    },
    '44se6igh': {
      'it': 'Male',
      'en': '',
    },
    '7w3e3fa7': {
      'it': 'Complete Profile',
      'en': '',
    },
    'zcea0fwp': {
      'it': 'Home',
      'en': '',
    },
  },
  // RequirementsDriver
  {
    '2cvz28qw': {
      'it': 'Driver Requirements',
      'en': '',
    },
    'ob7a7a4h': {
      'it': 'Welcome!, Esther',
      'en': '',
    },
    'uxh0tbk0': {
      'it': 'Required Steps',
      'en': '',
    },
    '9toy6in6': {
      'it': 'Profile Picture',
      'en': '',
    },
    '7wgnsmen': {
      'it': 'Bank Account Details',
      'en': '',
    },
    'od4d42fo': {
      'it': 'Driving Details',
      'en': '',
    },
    's1j6hd3f': {
      'it': 'Submitted Steps',
      'en': '',
    },
    '89liy946': {
      'it': 'Government ID',
      'en': '',
    },
    '0qbqhbt8': {
      'it': 'Car Information',
      'en': '',
    },
    't55vd2f9': {
      'it': 'Done',
      'en': '',
    },
    'sbb6mxp0': {
      'it': 'Home',
      'en': '',
    },
  },
  // ProfilePictureDriver
  {
    'a7a7spdu': {
      'it': 'Profile Picture',
      'en': '',
    },
    'jhnmlavv': {
      'it': 'Please Upload a Clear Selfie',
      'en': '',
    },
    'j4jg1ewm': {
      'it': 'The Selfie Should have the applicants face alone',
      'en': '',
    },
    'wdihc8ti': {
      'it': 'Upload PDF / JPEG / PNG',
      'en': '',
    },
    'z14y57bg': {
      'it': 'Profile Picture',
      'en': '',
    },
    'g86ds5ec': {
      'it': 'Upload Documents',
      'en': '',
    },
    '653s3wal': {
      'it': 'Profile',
      'en': '',
    },
    'ebisvtzi': {
      'it': 'JPG',
      'en': '',
    },
    '31juwuwq': {
      'it': '250 kb',
      'en': '',
    },
    'ckq8qob3': {
      'it': 'Done',
      'en': '',
    },
    'r02f8tev': {
      'it': 'Home',
      'en': '',
    },
  },
  // BankAccountDetailsDriver
  {
    '2no3g8gf': {
      'it': 'Bank Account Details',
      'en': '',
    },
    'u9hhh213': {
      'it':
          'Upload Bank Document (Passbook, Cancelled\nCheque, Bank Statement, or Digital Account\nScreenshot)',
      'en': '',
    },
    'wq7al145': {
      'it': 'Upload PDF / JPEG / PNG',
      'en': '',
    },
    'qm5klwg0': {
      'it': 'Attach Bank Account Details',
      'en': '',
    },
    'dxojcx00': {
      'it': 'Upload Documents',
      'en': '',
    },
    'bszyl0j6': {
      'it': 'Bank Cheque',
      'en': '',
    },
    'frhkhg9s': {
      'it': 'JPG',
      'en': '',
    },
    'nmatcjmr': {
      'it': '420 kb',
      'en': '',
    },
    'bl8brjna': {
      'it': 'Done',
      'en': '',
    },
    'lds588ej': {
      'it': 'Home',
      'en': '',
    },
  },
  // LicenseDriver
  {
    '52eogrc0': {
      'it': 'Driving License',
      'en': '',
    },
    'fjrinj4d': {
      'it': 'Photocopies and printouts of documents will not be accepted.',
      'en': '',
    },
    '5qw4m3ta': {
      'it': 'The photo and all details must be clearly visible.',
      'en': '',
    },
    'ale0a0ig': {
      'it':
          'Only documents that are less than IO MB in size and in JPG, JPEG, PNG, or PDF format will be accepted,',
      'en': '',
    },
    '0lftlcfe': {
      'it': 'Attach Driving License',
      'en': '',
    },
    '8agrqsk5': {
      'it': 'Upload Documents',
      'en': '',
    },
    'e7wfe26u': {
      'it': 'Front',
      'en': '',
    },
    'z6ayvfyc': {
      'it': 'JPG',
      'en': '',
    },
    'qklcr8mm': {
      'it': '420 kb',
      'en': '',
    },
    'sfcltbno': {
      'it': 'Back',
      'en': '',
    },
    '6asyfr7w': {
      'it': 'JPG',
      'en': '',
    },
    'cepuwa9a': {
      'it': '420 kb',
      'en': '',
    },
    'emtewuiq': {
      'it': 'Done',
      'en': '',
    },
    '82sqny3r': {
      'it': 'Home',
      'en': '',
    },
  },
  // GovernmentIDDriver
  {
    'fnaaxf1d': {
      'it': 'Government ID',
      'en': '',
    },
    'f57kcgby': {
      'it': 'Photocopies and printouts of documents will not be accepted.',
      'en': '',
    },
    '43qzn4dq': {
      'it': 'The photo and all details must be clearly visible.',
      'en': '',
    },
    'lfbf7qhf': {
      'it':
          'Only documents that are less than IO MB in size and in JPG, JPEG, PNG, or PDF format will be accepted,',
      'en': '',
    },
    '6tr10g0a': {
      'it': 'Profile Picture',
      'en': '',
    },
    '9kfxewjh': {
      'it': 'Upload Documents',
      'en': '',
    },
    'tx1gyvw9': {
      'it': 'GOV ID',
      'en': '',
    },
    'jp7z2mq2': {
      'it': 'JPG',
      'en': '',
    },
    'hl3nujrq': {
      'it': '420 kb',
      'en': '',
    },
    'jpbvnbj0': {
      'it': 'Done',
      'en': '',
    },
    '35y00l5o': {
      'it': 'Home',
      'en': '',
    },
  },
  // EnableLocationDriver
  {
    'hi0znpd9': {
      'it': 'Enable Location Access',
      'en': '',
    },
    'omf7jany': {
      'it':
          'To ensure a seamless and efficient experience, allow us access to your location.',
      'en': '',
    },
    'dqhxpsoh': {
      'it': 'Allow Location Access',
      'en': '',
    },
    '2gqfspy0': {
      'it': 'Maybe Later',
      'en': '',
    },
    '4snmnt62': {
      'it': 'Home',
      'en': '',
    },
  },
  // HomePageDriver
  {
    'fvt307ix': {
      'it': 'Pre - Booked',
      'en': '',
    },
    '4xx2dufi': {
      'it': '10',
      'en': '',
    },
    'xfa4cx3z': {
      'it': 'Today Earned',
      'en': '',
    },
    'nn1dvqtb': {
      'it': '₣512.00',
      'en': '',
    },
    'gauu7l7l': {
      'it': 'Start working',
      'en': '',
    },
    '7v1ubzbb': {
      'it': '4',
      'en': '',
    },
    '3bpiah99': {
      'it': 'Home',
      'en': '',
    },
  },
  // SearchClientDriver
  {
    'aq2xh25b': {
      'it': 'Searching Ride...',
      'en': '',
    },
    '43slpgr0': {
      'it': 'Searching Client',
      'en': '',
    },
    'xk29ms87': {
      'it': 'Home',
      'en': '',
    },
  },
  // RideRequestDriver
  {
    'n3d3llyh': {
      'it': 'Ride Request',
      'en': '',
    },
    'wrkt6h1w': {
      'it': 'Ride Request',
      'en': '',
    },
    'gp2qx6ca': {
      'it': '2 mins Away',
      'en': '',
    },
    'ufof0xrz': {
      'it': 'Aya Ali',
      'en': '',
    },
    'q0xxwwo1': {
      'it': 'Cash Payment',
      'en': '',
    },
    'n4vtc5eu': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    '7av0222e': {
      'it': '15',
      'en': '',
    },
    '2e67h4km': {
      'it': 'miles',
      'en': '',
    },
    'tvqur4pw': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    'wzqgsoag': {
      'it': 'Decline',
      'en': '',
    },
    'ctqxoubv': {
      'it': 'Accept',
      'en': '',
    },
    '1a5p4u4w': {
      'it': 'Seconds',
      'en': '',
    },
    'vslotw6o': {
      'it': 'Home',
      'en': '',
    },
  },
  // ClientLocationDriver
  {
    '3qpw6cfa': {
      'it': 'Client Location',
      'en': '',
    },
    '6udf03mi': {
      'it': 'Ride Request',
      'en': '',
    },
    'fhnfftei': {
      'it': '2 mins Away',
      'en': '',
    },
    'x2gvgdv5': {
      'it': 'Aya Ali',
      'en': '',
    },
    'eik6zoxp': {
      'it': 'Cash Payment',
      'en': '',
    },
    'kx2x49du': {
      'it': 'Continue',
      'en': '',
    },
    '0n05n6gs': {
      'it': 'Home',
      'en': '',
    },
  },
  // ClientDestinationDriver
  {
    'drep4sp5': {
      'it': 'Destination',
      'en': '',
    },
    'nlgrcxq8': {
      'it': 'Home',
      'en': '',
    },
  },
  // CollectCashDriver
  {
    'sfzka2qt': {
      'it': 'Collect Cash',
      'en': '',
    },
    '8gvvk1lu': {
      'it': 'Collect Cash',
      'en': '',
    },
    'j58ncm96': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    '751ci93j': {
      'it': '15',
      'en': '',
    },
    's9t4b7vv': {
      'it': 'miles',
      'en': '',
    },
    'd87r94eq': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    'g9g3ghoc': {
      'it': 'Aya Ali',
      'en': '',
    },
    'xvd6gg5g': {
      'it': 'Cash Payment',
      'en': '',
    },
    'odn1tsec': {
      'it': 'Total Amount',
      'en': '',
    },
    'auvktfgh': {
      'it': '₣12.5',
      'en': '',
    },
    '57wve64h': {
      'it': 'Cash Collected',
      'en': '',
    },
    'cuvfoc9h': {
      'it': 'Home',
      'en': '',
    },
  },
  // RateClientDriver
  {
    'm07krabm': {
      'it': 'Rate Driver',
      'en': '',
    },
    'afxrhgw6': {
      'it': 'Aya Ali',
      'en': '',
    },
    'b24xnuhl': {
      'it': '₣12.50',
      'en': '',
    },
    'ljx9a60l': {
      'it': '12 Miles',
      'en': '',
    },
    'x3ogmbwe': {
      'it': 'How was your trip with',
      'en': '',
    },
    'quo0wbwg': {
      'it': 'Aya Ali',
      'en': '',
    },
    '4sop7u0a': {
      'it': 'Your overall rating',
      'en': '',
    },
    't0ho15ko': {
      'it': 'Add detailed review',
      'en': '',
    },
    'ofomp1hq': {
      'it': 'Enter here',
      'en': '',
    },
    '8t1fjbov': {
      'it': 'Submit',
      'en': '',
    },
    '8v9t6hfl': {
      'it': 'Home',
      'en': '',
    },
  },
  // MyAccountDriver
  {
    'rvxf7uox': {
      'it': 'My Account',
      'en': '',
    },
    '7udgb0uj': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'mj4tmifm': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    'ky4fsnit': {
      'it': 'Transfer to Client account',
      'en': '',
    },
    'yvhb1qwa': {
      'it': 'Your Rides',
      'en': '',
    },
    'pjsb3rhh': {
      'it': 'Settings',
      'en': '',
    },
    'dmtfpzgm': {
      'it': 'Password Manager',
      'en': '',
    },
    'rdcr0bg5': {
      'it': 'Notifications',
      'en': '',
    },
    '7iwcrws4': {
      'it': 'Light Mode',
      'en': '',
    },
    'zr4mv4ta': {
      'it': 'Dark Mode',
      'en': '',
    },
    'a2m5wmfq': {
      'it': 'Log out',
      'en': '',
    },
    'lhnom7sy': {
      'it': 'Home',
      'en': '',
    },
  },
  // ManageAccountDriver
  {
    'viar1ck6': {
      'it': 'Your Profile',
      'en': '',
    },
    'ntvk9d1f': {
      'it': 'Name',
      'en': '',
    },
    'jeqyni4p': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'r2oro00x': {
      'it': 'Phone Number',
      'en': '',
    },
    'lr9caisj': {
      'it': '+201090229396',
      'en': '',
    },
    '8mhewkel': {
      'it': 'Change',
      'en': '',
    },
    'ujper7pc': {
      'it': 'DOB',
      'en': '',
    },
    'e3mcxl6a': {
      'it': '08/05/2025',
      'en': '',
    },
    'bjh5kutg': {
      'it': 'Gender',
      'en': '',
    },
    'suw0tjs6': {
      'it': 'Male',
      'en': '',
    },
    '2w5t0cl9': {
      'it': 'Select...',
      'en': '',
    },
    'qg2n4xjx': {
      'it': 'Search...',
      'en': '',
    },
    'ui5u4wx7': {
      'it': 'Female',
      'en': '',
    },
    'fizpl9bc': {
      'it': 'Male',
      'en': '',
    },
    '4tqo54ud': {
      'it': 'save',
      'en': '',
    },
    'h28ys3t6': {
      'it': 'Home',
      'en': '',
    },
  },
  // WalletDriver
  {
    'k0lg07px': {
      'it': 'Wallet',
      'en': '',
    },
    'rl4ybj47': {
      'it': 'Wallet Balance',
      'en': '',
    },
    '5pedbvih': {
      'it': '\$',
      'en': '',
    },
    'stqsrvhi': {
      'it': '1200.00',
      'en': '',
    },
    'az35tzbs': {
      'it': 'Withdraw money',
      'en': '',
    },
    'ytgtajoi': {
      'it': 'Today',
      'en': '',
    },
    'ubih1bnz': {
      'it': 'Earnings',
      'en': '',
    },
    '90lgi5w8': {
      'it': '+',
      'en': '',
    },
    'j7d61ywb': {
      'it': '\$',
      'en': '',
    },
    'fgznhq05': {
      'it': '1200.00',
      'en': '',
    },
    'mukejh6t': {
      'it': '24 Seotember | 7:30 AM',
      'en': '',
    },
    'ljch92w6': {
      'it': 'Balance \$12,000.00',
      'en': '',
    },
    'eosqz2mp': {
      'it': 'Yesterday',
      'en': '',
    },
    '3v7f17me': {
      'it': 'Withdrawn money No #34234',
      'en': '',
    },
    'dldosedb': {
      'it': '+',
      'en': '',
    },
    '5kofkyok': {
      'it': '\$',
      'en': '',
    },
    'o0vuw41v': {
      'it': '500.00',
      'en': '',
    },
    'cdfbv5ss': {
      'it': '23 Seotember 5:30 AM',
      'en': '',
    },
    'vrjpmk1y': {
      'it': 'Balance Sl 1,250.00',
      'en': '',
    },
    'gla5xqhl': {
      'it': '22 September 2025',
      'en': '',
    },
    '1czrjw56': {
      'it': 'Earnings',
      'en': '',
    },
    'd7nt9pzq': {
      'it': '+',
      'en': '',
    },
    'k995mg85': {
      'it': '\$',
      'en': '',
    },
    '08bm8bvw': {
      'it': '500.00',
      'en': '',
    },
    'pwwnte8q': {
      'it': '22 Seotember | 6:30 AM',
      'en': '',
    },
    'chrhq19c': {
      'it': 'Balance \$12,000.00',
      'en': '',
    },
    'nwg2fq5p': {
      'it': 'Home',
      'en': '',
    },
  },
  // BookingsDriver
  {
    'xsdk6pjj': {
      'it': 'Bookings',
      'en': '',
    },
    'g2xwacpu': {
      'it': 'Active',
      'en': '',
    },
    'elbfzd9k': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    '72la85tk': {
      'it': '4.9',
      'en': '',
    },
    'u6epzky5': {
      'it': '/5',
      'en': '',
    },
    'e6oizz6g': {
      'it': 'CRN : ',
      'en': '',
    },
    'i4vu2pc3': {
      'it': '#854HG23',
      'en': '',
    },
    'km9yhox0': {
      'it': '4.5 Mile',
      'en': '',
    },
    'lls2v71s': {
      'it': '4 mins',
      'en': '',
    },
    'xxhmvjzu': {
      'it': '₣8.00',
      'en': '',
    },
    'z3e3asfd': {
      'it': 'Date & Time',
      'en': '',
    },
    'qyemu27e': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    'bpfpalxh': {
      'it': 'Home',
      'en': '',
    },
    'ndkfjg4j': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    '08pyl0s9': {
      'it': 'Office',
      'en': '',
    },
    'mei6k55w': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    '3dfjbtn9': {
      'it': 'Cancel',
      'en': '',
    },
    'rxadefgt': {
      'it': 'Reschedule',
      'en': '',
    },
    '3pcoix8d': {
      'it': 'Completed',
      'en': '',
    },
    '3zd1jp2h': {
      'it': 'Younes',
      'en': '',
    },
    'jefojjy7': {
      'it': '4.0',
      'en': '',
    },
    'zz4o6vhj': {
      'it': '/5',
      'en': '',
    },
    '3c9btpob': {
      'it': 'CRN : ',
      'en': '',
    },
    '3c6qb2nt': {
      'it': '#854HG22',
      'en': '',
    },
    '6ag9ec5d': {
      'it': '4.5 Mile',
      'en': '',
    },
    'ku81l243': {
      'it': '4 mins',
      'en': '',
    },
    'g2qzn3mu': {
      'it': '\$6.00',
      'en': '',
    },
    'mo5uft3q': {
      'it': 'Date & Time',
      'en': '',
    },
    'ixtt2eqo': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    'uogt879m': {
      'it': 'Home',
      'en': '',
    },
    'qxg5xvwj': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'edoulnw9': {
      'it': 'Office',
      'en': '',
    },
    'mwydmcdw': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    '9mutd5m3': {
      'it': 'Aya Mohamed',
      'en': '',
    },
    'kb5640i2': {
      'it': '4.0',
      'en': '',
    },
    'bar33f6j': {
      'it': '/5',
      'en': '',
    },
    '0drullt2': {
      'it': 'CRN : ',
      'en': '',
    },
    'el5fd8ic': {
      'it': '#854HG21',
      'en': '',
    },
    '92ismlw6': {
      'it': '4.5 Mile',
      'en': '',
    },
    'ioaft2kq': {
      'it': '4 mins',
      'en': '',
    },
    '8zvypaix': {
      'it': '\$6.00',
      'en': '',
    },
    's5dqpygz': {
      'it': 'Date & Time',
      'en': '',
    },
    'qe0kqfm7': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    'uodpeo2r': {
      'it': 'Home',
      'en': '',
    },
    '5uvvu995': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'bqjmaxn3': {
      'it': 'Office',
      'en': '',
    },
    'v4u64m2n': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    'bxfd7x5v': {
      'it': 'Ahmed',
      'en': '',
    },
    'qfudyvsn': {
      'it': '4.0',
      'en': '',
    },
    'zactrn8c': {
      'it': '/5',
      'en': '',
    },
    'r0hdw7cb': {
      'it': 'Renault',
      'en': '',
    },
    'rvpxf5ig': {
      'it': 'sedan',
      'en': '',
    },
    '61nmfxe6': {
      'it': 'CRN : ',
      'en': '',
    },
    '0gn7gk3d': {
      'it': '#854HG23',
      'en': '',
    },
    'tbtkbcfh': {
      'it': '4.5 Mile',
      'en': '',
    },
    '6whwcu67': {
      'it': '4 mins',
      'en': '',
    },
    'l57z8kxk': {
      'it': '\$6.00',
      'en': '',
    },
    'k1svmg8e': {
      'it': 'Date & Time',
      'en': '',
    },
    'gylw7gtc': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    'oot2b6fl': {
      'it': 'Home',
      'en': '',
    },
    'z230tpog': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    't47ovp1f': {
      'it': 'Office',
      'en': '',
    },
    '9gtyg81t': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    '27pckhak': {
      'it': 'Cancelled',
      'en': '',
    },
    'xfmyuxsb': {
      'it': 'Cancelled by Client',
      'en': '',
    },
    'q080295r': {
      'it': 'Ahmed',
      'en': '',
    },
    'w5tlrv8f': {
      'it': '4.0',
      'en': '',
    },
    '4xqtmai3': {
      'it': '/5',
      'en': '',
    },
    '0r2eilz0': {
      'it': 'CRN : ',
      'en': '',
    },
    'ott4zunl': {
      'it': '#854HG20',
      'en': '',
    },
    'd0y79ziz': {
      'it': '4.5 Mile',
      'en': '',
    },
    'hzrvz6fl': {
      'it': '4 mins',
      'en': '',
    },
    'dwui748p': {
      'it': '\$6.00',
      'en': '',
    },
    'vda8vu6u': {
      'it': 'Date & Time',
      'en': '',
    },
    '4ev20qjl': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    'ljqi7lnz': {
      'it': 'Home',
      'en': '',
    },
    'eamaqaum': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'tiwrta0s': {
      'it': 'Office',
      'en': '',
    },
    '6qau75jf': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    '04vqjv3j': {
      'it': 'Cancelled by You',
      'en': '',
    },
    '7gakyo9o': {
      'it': 'Aya Mohamed',
      'en': '',
    },
    'dbddc21c': {
      'it': '4.0',
      'en': '',
    },
    'wpef6zqr': {
      'it': '/5',
      'en': '',
    },
    '4d0bpzx0': {
      'it': 'CRN : ',
      'en': '',
    },
    '1yqlvrm2': {
      'it': '#854HG23',
      'en': '',
    },
    'xazp7aew': {
      'it': '4.5 Mile',
      'en': '',
    },
    'rd11qrne': {
      'it': '4 mins',
      'en': '',
    },
    'mypp7pp5': {
      'it': '\$6.00',
      'en': '',
    },
    'nirl5cop': {
      'it': 'Date & Time',
      'en': '',
    },
    'k7vzuip3': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    'hqw9ismh': {
      'it': 'Home',
      'en': '',
    },
    'wwzgsaa8': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'z4pxxfa9': {
      'it': 'Office',
      'en': '',
    },
    '8csp7t0g': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    'mybx4a6z': {
      'it': 'Cancelled by You',
      'en': '',
    },
    'sxqszuhx': {
      'it': 'Younes',
      'en': '',
    },
    'vkrujnbo': {
      'it': '4.0',
      'en': '',
    },
    'zjey1yhy': {
      'it': '/5',
      'en': '',
    },
    'ffvqg0m6': {
      'it': 'CRN : ',
      'en': '',
    },
    'nc0yigrk': {
      'it': '#854HG19',
      'en': '',
    },
    'k6hllub5': {
      'it': '4.5 Mile',
      'en': '',
    },
    'kekm725b': {
      'it': '4 mins',
      'en': '',
    },
    'jq2hqvf5': {
      'it': '\$6.00',
      'en': '',
    },
    'ota68r4k': {
      'it': 'Date & Time',
      'en': '',
    },
    'lck5agal': {
      'it': 'Oct 18.2025 | 08:00 AM',
      'en': '',
    },
    'yn7ypavp': {
      'it': 'Home',
      'en': '',
    },
    'w6no18ah': {
      'it': '6391 Elgin St. Celina, Delawa...',
      'en': '',
    },
    'bm7urew2': {
      'it': 'Office',
      'en': '',
    },
    'y0h0dt99': {
      'it': '1901 Thornridge Cir. Sh...',
      'en': '',
    },
    'g44ms0qd': {
      'it': 'Home',
      'en': '',
    },
  },
  // CarDocuments
  {
    'v57rw0ea': {
      'it': 'Car Documents',
      'en': '',
    },
    'te9rbcy4': {
      'it': 'Car PUC',
      'en': '',
    },
    'fqydq828': {
      'it': 'Car information',
      'en': '',
    },
    '0spclb37': {
      'it': 'Done',
      'en': '',
    },
    '8poc47b0': {
      'it': 'Home',
      'en': '',
    },
  },
  // CarPUC
  {
    'rrgc07bc': {
      'it': 'Car PUC',
      'en': '',
    },
    'fh6pegde': {
      'it': 'Upload Valid PUC Slip',
      'en': '',
    },
    '9zaa0jcu': {
      'it': 'Upload PDF / JPEG / PNG',
      'en': '',
    },
    'e181lnq6': {
      'it': 'Attach PUC Details',
      'en': '',
    },
    'vxla5g3b': {
      'it': 'Upload Documents',
      'en': '',
    },
    'vswg316r': {
      'it': 'Profile',
      'en': '',
    },
    'ov3m8dus': {
      'it': 'JPG',
      'en': '',
    },
    'tennk1st': {
      'it': '250 kb',
      'en': '',
    },
    '6t8p3k2m': {
      'it': 'Done',
      'en': '',
    },
    'hs3tvy6a': {
      'it': 'Home',
      'en': '',
    },
  },
  // CarInformation
  {
    '95cjsx5k': {
      'it': 'Car Information',
      'en': '',
    },
    '00kq6prb': {
      'it': 'Car Name',
      'en': '',
    },
    '4sc0zxvr': {
      'it': 'Ex. Maruti Suzuki Swift (VXI)',
      'en': '',
    },
    'mi285hcv': {
      'it': 'Car Type',
      'en': '',
    },
    'j6vm6icm': {
      'it': 'Select Type...',
      'en': '',
    },
    '83h28yav': {
      'it': 'Search...',
      'en': '',
    },
    'jelbttw6': {
      'it': 'Scooter',
      'en': '',
    },
    'k45no5v7': {
      'it': 'Car',
      'en': '',
    },
    'kgwu8r77': {
      'it': 'Family Car',
      'en': '',
    },
    'dl9c9j8m': {
      'it': 'VIO',
      'en': '',
    },
    '1o0yfc2s': {
      'it': 'NO. Of Sects',
      'en': '',
    },
    'kfudgraa': {
      'it': 'Select No. of Seats...',
      'en': '',
    },
    '0n19p95w': {
      'it': 'Search...',
      'en': '',
    },
    'x72u2ssy': {
      'it': '1',
      'en': '',
    },
    'ins59gr5': {
      'it': '2',
      'en': '',
    },
    'yfw8sft4': {
      'it': '3',
      'en': '',
    },
    'w03pxnk0': {
      'it': '4',
      'en': '',
    },
    'w3qblne6': {
      'it': '5',
      'en': '',
    },
    '2uy68ejh': {
      'it': '7',
      'en': '',
    },
    '095hfm5t': {
      'it': 'Car Nuber',
      'en': '',
    },
    'k22q8t3b': {
      'it': 'Enter Car Nuber',
      'en': '',
    },
    's30h9gvt': {
      'it': 'Year of manufacture of the car',
      'en': '',
    },
    'aakbe8rh': {
      'it': 'Enter Year',
      'en': '',
    },
    'rfajygdb': {
      'it': 'Car Images',
      'en': '',
    },
    'lb1c4m0t': {
      'it': 'Add Car Images',
      'en': '',
    },
    'ezine74r': {
      'it': 'save',
      'en': '',
    },
    'uwi6w1p2': {
      'it': 'Home',
      'en': '',
    },
  },
  // CarImages
  {
    'xoptqkof': {
      'it': 'Car Images',
      'en': '',
    },
    'u68d19od': {
      'it': 'Upload Clear Image',
      'en': '',
    },
    'cv2a1qku': {
      'it': 'Upload PDF / JPEG / PNG',
      'en': '',
    },
    'b90oqri4': {
      'it': 'Upload a picture of the car from the front and back',
      'en': '',
    },
    '2d16ho63': {
      'it': 'Upload car photos',
      'en': '',
    },
    'zaig6za7': {
      'it': 'Upload Documents',
      'en': '',
    },
    'i9m316cf': {
      'it': 'Front',
      'en': '',
    },
    'hsb9bdcp': {
      'it': 'JPG',
      'en': '',
    },
    'rvhh5v9d': {
      'it': '420 kb',
      'en': '',
    },
    'mdaenyck': {
      'it': 'Back',
      'en': '',
    },
    '64usyoap': {
      'it': 'JPG',
      'en': '',
    },
    '7t31msrw': {
      'it': '420 kb',
      'en': '',
    },
    'l9mr8mjd': {
      'it': 'Done',
      'en': '',
    },
    'iti0hotw': {
      'it': 'Home',
      'en': '',
    },
  },
  // YourCar
  {
    'ck0yonnc': {
      'it': 'Your Car',
      'en': '',
    },
    '4mu5azkk': {
      'it': 'Under Verification',
      'en': '',
    },
    'lppp9wg4': {
      'it': 'toyota corolla (Red) 2025',
      'en': '',
    },
    '456esvrp': {
      'it': 'Sedan',
      'en': '',
    },
    '0hpaakbt': {
      'it': '4',
      'en': '',
    },
    '4c48x2mu': {
      'it': 'petrol',
      'en': '',
    },
    '8wjsj2ju': {
      'it': 'Last Updated 6 Jun 2023',
      'en': '',
    },
    'vtj7t19h': {
      'it': 'Edit',
      'en': '',
    },
    'rf7d092q': {
      'it': 'Delete',
      'en': '',
    },
    'u9kpbz3g': {
      'it': 'Home',
      'en': '',
    },
  },
  // LoginAdmin
  {
    '52ku1376': {
      'it': 'MEC',
      'en': '',
    },
    '64krhjty': {
      'it': 'TRANS',
      'en': '',
    },
    '8zxn2zga': {
      'it': 'Log In to Admin Panel',
      'en': '',
    },
    'mldopj43': {
      'it': 'Enter your Mail and password below',
      'en': '',
    },
    '9mw4je5r': {
      'it': 'Email',
      'en': '',
    },
    'a99i82ou': {
      'it': 'example@gmail.com',
      'en': '',
    },
    '070w1sa4': {
      'it': 'Password',
      'en': '',
    },
    'e4mi5x7i': {
      'it': '************',
      'en': '',
    },
    '41z9aioe': {
      'it': 'Sign In',
      'en': '',
    },
    'bdjbabag': {
      'it': 'Home',
      'en': '',
    },
  },
  // HomePageAdmin
  {
    'uly1d3jr': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    '0b2wyai3': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    'gw85tz5s': {
      'it': 'MAIN MENU',
      'en': '',
    },
    'qii1khep': {
      'it': 'Dashboard',
      'en': '',
    },
    'yz0q4kjw': {
      'it': 'Orders',
      'en': '',
    },
    '0hw10ff8': {
      'it': 'Rides',
      'en': '',
    },
    'qm3gv8x3': {
      'it': 'Clients',
      'en': '',
    },
    '6gx7ujre': {
      'it': 'Drivers',
      'en': '',
    },
    'h05xu2t9': {
      'it': 'Live map',
      'en': '',
    },
    'akzd6oue': {
      'it': 'Car classes',
      'en': '',
    },
    '7bo4paq0': {
      'it': 'Moderators',
      'en': '',
    },
    'n8zrj223': {
      'it': 'Settings',
      'en': '',
    },
    '5pz91p1r': {
      'it': 'Good morning,',
      'en': '',
    },
    'x47cjhd1': {
      'it': 'Mohamed',
      'en': '',
    },
    'qsxxile2': {
      'it': 'you have',
      'en': '',
    },
    'tjeqw0zw': {
      'it': '3',
      'en': '',
    },
    '8tgmvjf4': {
      'it': 'new message',
      'en': '',
    },
    'ibmhxdud': {
      'it': 'Knowledge base',
      'en': '',
    },
    'q17xctq6': {
      'it': 'Total Orders',
      'en': '',
    },
    'ehz1aluz': {
      'it': 'Total Earnings',
      'en': '',
    },
    'o79tukjq': {
      'it': 'ProfitM',
      'en': '',
    },
    'v08rtzc2': {
      'it': 'Progress score',
      'en': '',
    },
    'blazu50u': {
      'it': 'Avarage grade',
      'en': '',
    },
    'o06p0qm0': {
      'it': 'Exams',
      'en': '',
    },
    'o7yy42yg': {
      'it': 'Progress score',
      'en': '',
    },
    '5f100qcc': {
      'it': 'Top Drivers',
      'en': '',
    },
    'mbcm7ir3': {
      'it': 'Tarek Mohamed',
      'en': '',
    },
    '7wrf8ims': {
      'it': '+201090229396',
      'en': '',
    },
    'niqe6pnn': {
      'it': 'Orders: ',
      'en': '',
    },
    'va9ojuod': {
      'it': '120',
      'en': '',
    },
    'lvfzrg41': {
      'it': 'Income: ',
      'en': '',
    },
    'vs5o5059': {
      'it': '₣402.0',
      'en': '',
    },
    '6mbtbyie': {
      'it': 'Younes Ashour',
      'en': '',
    },
    '3xn6g3or': {
      'it': '+201090229396',
      'en': '',
    },
    'e390zk08': {
      'it': 'Orders: ',
      'en': '',
    },
    'typels1q': {
      'it': '95',
      'en': '',
    },
    '0q8094ab': {
      'it': 'Income: ',
      'en': '',
    },
    'pyz0z45q': {
      'it': '₣323.0',
      'en': '',
    },
    'wi9n88hs': {
      'it': 'Ali Hasan',
      'en': '',
    },
    'v90mzjx6': {
      'it': '+201090229396',
      'en': '',
    },
    'ihdsvlad': {
      'it': 'Orders: ',
      'en': '',
    },
    'd4txcdb6': {
      'it': '73',
      'en': '',
    },
    'h8ab6kl4': {
      'it': 'Income: ',
      'en': '',
    },
    'vjrshf8j': {
      'it': '₣245.0',
      'en': '',
    },
    '396pq8tq': {
      'it': 'Aya',
      'en': '',
    },
    '3xdvp1uu': {
      'it': '+201090229396',
      'en': '',
    },
    'bsm5ikzz': {
      'it': 'Orders: ',
      'en': '',
    },
    'fvgfrqe1': {
      'it': '56',
      'en': '',
    },
    'tds18yqp': {
      'it': 'Income: ',
      'en': '',
    },
    '5iiu6ls5': {
      'it': '₣105.5',
      'en': '',
    },
    'w2sq9rvw': {
      'it': 'Ahmed',
      'en': '',
    },
    'lz3v9ta6': {
      'it': '+201090229396',
      'en': '',
    },
    'vk3b73dn': {
      'it': 'Orders: ',
      'en': '',
    },
    '76z74epk': {
      'it': '45',
      'en': '',
    },
    'bpsorjkf': {
      'it': 'Income: ',
      'en': '',
    },
    'xgjsv5ku': {
      'it': '₣121.0',
      'en': '',
    },
    'dsi6316f': {
      'it': 'user',
      'en': '',
    },
    '7rw2t3u2': {
      'it': 'Car Comfort',
      'en': '',
    },
    'zph1qd3r': {
      'it': 'Ordered Time',
      'en': '',
    },
    'wre0wfd3': {
      'it': 'Mohamed',
      'en': '',
    },
    'yhaegb01': {
      'it': 'foxf.co@gmail.com',
      'en': '',
    },
    '489qwvhk': {
      'it': 'simple',
      'en': '',
    },
    '17du2nt7': {
      'it': '04.12.2025 20:30',
      'en': '',
    },
    'n7csv3zm': {
      'it': 'Start Location',
      'en': '',
    },
    'flmptsc8': {
      'it': '21 Hamidulla New Cairo , Cairo , Egypt',
      'en': '',
    },
    'gks4bz9d': {
      'it': 'Finish Location',
      'en': '',
    },
    '5szv2dj9': {
      'it': '13 Kumarik, Tashkent\n100167, Cairo',
      'en': '',
    },
    'ysrjv407': {
      'it': 'Income',
      'en': '',
    },
    'yrvm4e6x': {
      'it': '\$12.00',
      'en': '',
    },
    'b5y5mfzn': {
      'it': 'Home',
      'en': '',
    },
  },
  // OrdersPageAdmin
  {
    '7v9mcowx': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'mscmv79t': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    'pccuinjr': {
      'it': 'MAIN MENU',
      'en': '',
    },
    '9ec1h6kd': {
      'it': 'Dashboard',
      'en': '',
    },
    '6fv0ie1l': {
      'it': 'Orders',
      'en': '',
    },
    'sqdntlii': {
      'it': 'Rides',
      'en': '',
    },
    'iafz3f7l': {
      'it': 'Clients',
      'en': '',
    },
    'eil0qyqs': {
      'it': 'Drivers',
      'en': '',
    },
    '55y16nav': {
      'it': 'Live map',
      'en': '',
    },
    'bit399fv': {
      'it': 'Car classes',
      'en': '',
    },
    'y1bui03f': {
      'it': 'Moderators',
      'en': '',
    },
    'apkro6f3': {
      'it': 'Settings',
      'en': '',
    },
    '089cyo64': {
      'it': 'Good morning,',
      'en': '',
    },
    'u4wkmfm1': {
      'it': 'Mohamed',
      'en': '',
    },
    'j5kqikys': {
      'it': 'you have',
      'en': '',
    },
    'biv8q4am': {
      'it': '3',
      'en': '',
    },
    'iunns8sk': {
      'it': 'new message',
      'en': '',
    },
    'fh9a3ny1': {
      'it': 'Knowledge base',
      'en': '',
    },
    'rm6gdfyk': {
      'it': 'Phone number:',
      'en': '',
    },
    'kyn4on7k': {
      'it': 'Phone number:',
      'en': '',
    },
    '35v6mblw': {
      'it': '+1',
      'en': '',
    },
    '5mw09y8z': {
      'it': '+1',
      'en': '',
    },
    'u941rp19': {
      'it': 'Search...',
      'en': '',
    },
    '9euwo9rj': {
      'it': '+1',
      'en': '',
    },
    'r17mygvv': {
      'it': '+2',
      'en': '',
    },
    '962qe8aj': {
      'it': '+3',
      'en': '',
    },
    'h64l0kxx': {
      'it': '+4',
      'en': '',
    },
    'mimtwzj9': {
      'it': '+5',
      'en': '',
    },
    'rk1hzhlv': {
      'it': '+6',
      'en': '',
    },
    'k9m4zaid': {
      'it': '+766',
      'en': '',
    },
    '3t514pib': {
      'it': '+966',
      'en': '',
    },
    'lop3oiw6': {
      'it': '+977',
      'en': '',
    },
    'siavx5zd': {
      'it': 'Enter Phone Number',
      'en': '',
    },
    'rs9x1gqe': {
      'it': 'Cash',
      'en': '',
    },
    'kd1kdgz4': {
      'it': 'Cash',
      'en': '',
    },
    '3dwkwci6': {
      'it': 'Search...',
      'en': '',
    },
    'brdr768w': {
      'it': 'Cash',
      'en': '',
    },
    'j8to75kf': {
      'it': 'Wallet',
      'en': '',
    },
    '9gois0ip': {
      'it': 'Visa',
      'en': '',
    },
    'bgfv959b': {
      'it': 'Iagree to the',
      'en': '',
    },
    'lvesetp6': {
      'it': 'terms and conditions',
      'en': '',
    },
    'nyix7gpe': {
      'it': 'Class',
      'en': '',
    },
    'ph2qpex1': {
      'it': 'Class',
      'en': '',
    },
    'd3kpx7zd': {
      'it': 'Start',
      'en': '',
    },
    'ob4n7t2g': {
      'it': 'Comfort',
      'en': '',
    },
    'vb7uhzf9': {
      'it': 'Standard',
      'en': '',
    },
    'glvp2i88': {
      'it': 'Labo',
      'en': '',
    },
    '0ut8scr1': {
      'it': '₣12.00',
      'en': '',
    },
    '83rnith8': {
      'it': '₣14.00',
      'en': '',
    },
    'mdiv57rd': {
      'it': '₣12.00',
      'en': '',
    },
    'lkliqwre': {
      'it': '₣14.00',
      'en': '',
    },
    'a9xmw8by': {
      'it': 'Home',
      'en': '',
    },
  },
  // RidesPageAdmin
  {
    'neckhiez': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'k0rnzwz8': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    'k1dfv6ba': {
      'it': 'MAIN MENU',
      'en': '',
    },
    'lz6xvjxh': {
      'it': 'Dashboard',
      'en': '',
    },
    'mj79p2gc': {
      'it': 'Orders',
      'en': '',
    },
    'l8zg37q5': {
      'it': 'Rides',
      'en': '',
    },
    'vapds8n6': {
      'it': 'Clients',
      'en': '',
    },
    'dg8i4tcz': {
      'it': 'Drivers',
      'en': '',
    },
    '9quj761r': {
      'it': 'Live map',
      'en': '',
    },
    'm0n8evmg': {
      'it': 'Car classes',
      'en': '',
    },
    't6y6jev3': {
      'it': 'Moderators',
      'en': '',
    },
    'u3q00iks': {
      'it': 'Settings',
      'en': '',
    },
    'cs68v8g9': {
      'it': 'Good morning,',
      'en': '',
    },
    'reqz01ze': {
      'it': 'Mohamed',
      'en': '',
    },
    '03t4pppr': {
      'it': 'you have',
      'en': '',
    },
    'cvrhq6w9': {
      'it': '3',
      'en': '',
    },
    'trvf1408': {
      'it': 'new message',
      'en': '',
    },
    'a7t768hc': {
      'it': 'Pending (5)',
      'en': '',
    },
    '7wu7qhkl': {
      'it': 'user',
      'en': '',
    },
    'gwxjwqzl': {
      'it': 'Car Comfort',
      'en': '',
    },
    '8cx1csuk': {
      'it': 'Ordered Time',
      'en': '',
    },
    'v19xgjqm': {
      'it': 'Mohamed',
      'en': '',
    },
    'f0jg4dtu': {
      'it': 'foxf.co@gmail.com',
      'en': '',
    },
    '4w1jcied': {
      'it': 'simple',
      'en': '',
    },
    'kul1solu': {
      'it': '04.12.2025 20:30',
      'en': '',
    },
    '70xp7obm': {
      'it': 'Start Location',
      'en': '',
    },
    'mbo15u1t': {
      'it': '21 Hamidulla New Cairo , Cairo , Egypt',
      'en': '',
    },
    'm04cles7': {
      'it': 'Finish Location',
      'en': '',
    },
    'tda6jh4x': {
      'it': '13 Kumarik, Tashkent\n100167, Cairo',
      'en': '',
    },
    'dybzx13o': {
      'it': 'Income',
      'en': '',
    },
    '6ao00aux': {
      'it': '\$12.00',
      'en': '',
    },
    'hq6ci97t': {
      'it': 'In progress (1)',
      'en': '',
    },
    '5vkzkpjn': {
      'it': 'user',
      'en': '',
    },
    'v2c1uuvj': {
      'it': 'Car Comfort',
      'en': '',
    },
    'bsyyb7co': {
      'it': 'Ordered Time',
      'en': '',
    },
    'r5sjlxzb': {
      'it': 'Mohamed',
      'en': '',
    },
    '452tm3hl': {
      'it': 'foxf.co@gmail.com',
      'en': '',
    },
    '4bzcvhre': {
      'it': 'simple',
      'en': '',
    },
    '3jvyyc7t': {
      'it': '04.12.2025 20:30',
      'en': '',
    },
    'inp7iw42': {
      'it': 'Start Location',
      'en': '',
    },
    'gxjw0g9m': {
      'it': '21 Hamidulla New Cairo , Cairo , Egypt',
      'en': '',
    },
    '98qz9elv': {
      'it': 'Finish Location',
      'en': '',
    },
    '11ghspk3': {
      'it': '13 Kumarik, Tashkent\n100167, Cairo',
      'en': '',
    },
    'rj0xqwwz': {
      'it': 'Income',
      'en': '',
    },
    '64343vtq': {
      'it': '\$12.00',
      'en': '',
    },
    'gsqoq8q0': {
      'it': 'Upcoming (4)',
      'en': '',
    },
    '4ohzf03o': {
      'it': 'user',
      'en': '',
    },
    'rs2stvtb': {
      'it': 'Car Comfort',
      'en': '',
    },
    '281flj1f': {
      'it': 'Ordered Time',
      'en': '',
    },
    '2y4lhvk6': {
      'it': 'Mohamed',
      'en': '',
    },
    'kbuhovnb': {
      'it': 'foxf.co@gmail.com',
      'en': '',
    },
    'ifzc80ng': {
      'it': 'simple',
      'en': '',
    },
    'wpbfz7p7': {
      'it': '04.12.2025 20:30',
      'en': '',
    },
    'epyuwq47': {
      'it': 'Start Location',
      'en': '',
    },
    'yipsplcc': {
      'it': '21 Hamidulla New Cairo , Cairo , Egypt',
      'en': '',
    },
    'lpany8jc': {
      'it': 'Finish Location',
      'en': '',
    },
    '66l84vc3': {
      'it': '13 Kumarik, Tashkent\n100167, Cairo',
      'en': '',
    },
    '2vn6awok': {
      'it': 'Income',
      'en': '',
    },
    'nug5g8sy': {
      'it': '\$12.00',
      'en': '',
    },
    'ky3gzzdj': {
      'it': 'Pre cancelled (26)',
      'en': '',
    },
    'u965tob6': {
      'it': 'user',
      'en': '',
    },
    '4w7eeehh': {
      'it': 'Car Comfort',
      'en': '',
    },
    '8u67cm1c': {
      'it': 'Ordered Time',
      'en': '',
    },
    'dvu4g9d7': {
      'it': 'Mohamed',
      'en': '',
    },
    '05l1usfc': {
      'it': 'foxf.co@gmail.com',
      'en': '',
    },
    'zoztmf22': {
      'it': 'simple',
      'en': '',
    },
    'pqs4rsfe': {
      'it': '04.12.2025 20:30',
      'en': '',
    },
    'tg5fkf3h': {
      'it': 'Start Location',
      'en': '',
    },
    'enn52xcy': {
      'it': '21 Hamidulla New Cairo , Cairo , Egypt',
      'en': '',
    },
    'wz26kddr': {
      'it': 'Finish Location',
      'en': '',
    },
    'ywl666ld': {
      'it': '13 Kumarik, Tashkent\n100167, Cairo',
      'en': '',
    },
    '2pnxstpb': {
      'it': 'Income',
      'en': '',
    },
    '8vr548zv': {
      'it': '\$12.00',
      'en': '',
    },
    'prbvscn5': {
      'it': 'Cancelled by driver (5)',
      'en': '',
    },
    '1hisuawo': {
      'it': 'user',
      'en': '',
    },
    '90lc5u8z': {
      'it': 'Car Comfort',
      'en': '',
    },
    'fzllqmhu': {
      'it': 'Ordered Time',
      'en': '',
    },
    'gg5s4epx': {
      'it': 'Mohamed',
      'en': '',
    },
    '44ouyvms': {
      'it': 'foxf.co@gmail.com',
      'en': '',
    },
    '2judskev': {
      'it': 'simple',
      'en': '',
    },
    'ft3zvjos': {
      'it': '04.12.2025 20:30',
      'en': '',
    },
    'vu25a1py': {
      'it': 'Start Location',
      'en': '',
    },
    'ea5t7mo2': {
      'it': '21 Hamidulla New Cairo , Cairo , Egypt',
      'en': '',
    },
    'obg3ww02': {
      'it': 'Finish Location',
      'en': '',
    },
    'v0l4xf5c': {
      'it': '13 Kumarik, Tashkent\n100167, Cairo',
      'en': '',
    },
    'iuwmxn09': {
      'it': 'Income',
      'en': '',
    },
    '4v9virwx': {
      'it': '\$12.00',
      'en': '',
    },
    'mchurjun': {
      'it': 'Home',
      'en': '',
    },
  },
  // PageClientsAdmin
  {
    '94hmpouk': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'kg0zm8tb': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    'mpojgqhh': {
      'it': 'MAIN MENU',
      'en': '',
    },
    'hkrquesj': {
      'it': 'Dashboard',
      'en': '',
    },
    'k2fxrbr2': {
      'it': 'Orders',
      'en': '',
    },
    'mprngwjs': {
      'it': 'Rides',
      'en': '',
    },
    'zvz2reeb': {
      'it': 'Clients',
      'en': '',
    },
    'phwicf5d': {
      'it': 'Drivers',
      'en': '',
    },
    '9nb83e5y': {
      'it': 'Live map',
      'en': '',
    },
    'r60rq2ht': {
      'it': 'Car classes',
      'en': '',
    },
    'tns96yy6': {
      'it': 'Moderators',
      'en': '',
    },
    'oz7mzqq6': {
      'it': 'Settings',
      'en': '',
    },
    'xwoge3nn': {
      'it': 'Good morning,',
      'en': '',
    },
    'jh0s7soq': {
      'it': 'Mohamed',
      'en': '',
    },
    '8o2eh4tu': {
      'it': 'you have',
      'en': '',
    },
    '2hzxn881': {
      'it': '3',
      'en': '',
    },
    'vz548f6k': {
      'it': 'new message',
      'en': '',
    },
    'o7xdclt3': {
      'it': 'Clients list',
      'en': '',
    },
    '5teh42vm': {
      'it': 'Search by Name',
      'en': '',
    },
    '1rx1b819': {
      'it': 'user',
      'en': '',
    },
    'wtbwde2d': {
      'it': 'Total rides',
      'en': '',
    },
    'bn24xz4e': {
      'it': 'Total finished',
      'en': '',
    },
    'kro38p1z': {
      'it': 'Mohamed',
      'en': '',
    },
    'xst19qjp': {
      'it': 'foxf.co@gmail.com',
      'en': '',
    },
    '7vdcq76k': {
      'it': '132',
      'en': '',
    },
    'e7cq3gsj': {
      'it': '126',
      'en': '',
    },
    'jeuch0hn': {
      'it': 'Home Location',
      'en': '',
    },
    '170c0mbf': {
      'it': '21 Hamidulla New Cairo , Cairo , Egypt',
      'en': '',
    },
    '5afx33xb': {
      'it': 'Work Location',
      'en': '',
    },
    'm748qoo4': {
      'it': '13 Kumarik, Tashkent\n100167, Cairo',
      'en': '',
    },
    'sb8deo8a': {
      'it': ' ',
      'en': '',
    },
    'sp9unqm9': {
      'it': 'Home',
      'en': '',
    },
  },
  // PageDriversAdmin
  {
    '6nl4m056': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'wkqhk7jm': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    'wzpxongj': {
      'it': 'MAIN MENU',
      'en': '',
    },
    's0bwn9nq': {
      'it': 'Dashboard',
      'en': '',
    },
    'rf4ys7hz': {
      'it': 'Orders',
      'en': '',
    },
    'cpajch6l': {
      'it': 'Rides',
      'en': '',
    },
    'z2cggtsy': {
      'it': 'Clients',
      'en': '',
    },
    '97q500rw': {
      'it': 'Drivers',
      'en': '',
    },
    'rz7w8rfg': {
      'it': 'Live map',
      'en': '',
    },
    '2y0u5hx7': {
      'it': 'Car classes',
      'en': '',
    },
    '10mq8s0z': {
      'it': 'Moderators',
      'en': '',
    },
    '4wqtbtve': {
      'it': 'Settings',
      'en': '',
    },
    'ku8j7pz2': {
      'it': 'Good morning,',
      'en': '',
    },
    'eb568fp2': {
      'it': 'Mohamed',
      'en': '',
    },
    'kdcdptov': {
      'it': 'you have',
      'en': '',
    },
    'gxpzpxl6': {
      'it': '3',
      'en': '',
    },
    '2rhbp3c2': {
      'it': 'new message',
      'en': '',
    },
    'hclou4a2': {
      'it': 'Drivers list',
      'en': '',
    },
    '2if1q7k3': {
      'it': 'Search by Name',
      'en': '',
    },
    'enms7eph': {
      'it': 'user',
      'en': '',
    },
    '0p0qrit1': {
      'it': 'Last Name',
      'en': '',
    },
    '8h24a8lp': {
      'it': 'Birthdate',
      'en': '',
    },
    '4l81o6sv': {
      'it': 'Mohamed',
      'en': '',
    },
    'enitmhvi': {
      'it': '+201090229396',
      'en': '',
    },
    '0dv8o42c': {
      'it': 'Tarek',
      'en': '',
    },
    'z4fr3586': {
      'it': '8/5/1985',
      'en': '',
    },
    '9ld5fvyn': {
      'it': 'State',
      'en': '',
    },
    'it2c2ssp': {
      'it': 'Cairo , Egypt',
      'en': '',
    },
    '09xzh4oa': {
      'it': 'Home Location',
      'en': '',
    },
    'aj5z6xe2': {
      'it': '13 Kumarik, Tashkent\n100167, Cairo',
      'en': '',
    },
    '9xfv4on3': {
      'it': ' ',
      'en': '',
    },
    'jj4ynl41': {
      'it': 'Some Time Ago',
      'en': '',
    },
    'yawxp1zh': {
      'it': 'Home',
      'en': '',
    },
  },
  // LiveMapPageAdmin
  {
    'va54ka3a': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'mcfgalmp': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    'f2nmkhde': {
      'it': 'MAIN MENU',
      'en': '',
    },
    '86lk0xbr': {
      'it': 'Dashboard',
      'en': '',
    },
    'b1qhvwya': {
      'it': 'Orders',
      'en': '',
    },
    'tygbov4f': {
      'it': 'Rides',
      'en': '',
    },
    'bps3geds': {
      'it': 'Clients',
      'en': '',
    },
    'gconnv96': {
      'it': 'Drivers',
      'en': '',
    },
    'eot3vj7n': {
      'it': 'Live map',
      'en': '',
    },
    'd9e0fmxq': {
      'it': 'Car classes',
      'en': '',
    },
    'u5xb492d': {
      'it': 'Moderators',
      'en': '',
    },
    'xftqfhnn': {
      'it': 'Settings',
      'en': '',
    },
    'f4gdl8jg': {
      'it': 'Good morning,',
      'en': '',
    },
    '1y4gbkec': {
      'it': 'Mohamed',
      'en': '',
    },
    'zifs7o46': {
      'it': 'you have',
      'en': '',
    },
    'icxvlh73': {
      'it': '3',
      'en': '',
    },
    'olwsfrh0': {
      'it': 'new message',
      'en': '',
    },
    'it1xqmg0': {
      'it': 'Home',
      'en': '',
    },
  },
  // PageCarClassessAdmin
  {
    'afzdbgj8': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'q6jjgepv': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    '7djgn5x0': {
      'it': 'MAIN MENU',
      'en': '',
    },
    '8eu0kmtf': {
      'it': 'Dashboard',
      'en': '',
    },
    '4uodn15w': {
      'it': 'Orders',
      'en': '',
    },
    'so8gk3as': {
      'it': 'Rides',
      'en': '',
    },
    '6d33matm': {
      'it': 'Clients',
      'en': '',
    },
    'ax8ewqk6': {
      'it': 'Drivers',
      'en': '',
    },
    '9g36hi4w': {
      'it': 'Live map',
      'en': '',
    },
    'wc2fsdhg': {
      'it': 'Car Classes',
      'en': '',
    },
    'jf0eyhjx': {
      'it': 'Moderators',
      'en': '',
    },
    'mygnspuu': {
      'it': 'Settings',
      'en': '',
    },
    'x6irsifu': {
      'it': 'Good morning,',
      'en': '',
    },
    'w2p3ccuk': {
      'it': 'Mohamed',
      'en': '',
    },
    'cdx27eiy': {
      'it': 'you have',
      'en': '',
    },
    'kzn3304s': {
      'it': '3',
      'en': '',
    },
    '2gv8t7n4': {
      'it': 'new message',
      'en': '',
    },
    'g107k6zg': {
      'it': 'Car classes list',
      'en': '',
    },
    'x354784j': {
      'it': 'user',
      'en': '',
    },
    'vjv6k9hl': {
      'it': 'Starting value',
      'en': '',
    },
    '9y9508sd': {
      'it': 'Free km',
      'en': '',
    },
    '2tmd4a2k': {
      'it': 'Mohamed',
      'en': '',
    },
    '7b6ztv3g': {
      'it': 'foxf.co@gmail.com',
      'en': '',
    },
    '3jft40d9': {
      'it': '3000',
      'en': '',
    },
    'slqj382q': {
      'it': '2 km',
      'en': '',
    },
    '7kb80t7p': {
      'it': 'Per Km Value',
      'en': '',
    },
    'mkl5s1rw': {
      'it': '1200',
      'en': '',
    },
    'rbvupk94': {
      'it': 'Waiting Time',
      'en': '',
    },
    '2aplnhzh': {
      'it': '2',
      'en': '',
    },
    '7bpsve1h': {
      'it': ' ',
      'en': '',
    },
    'litst1wi': {
      'it': 'Home',
      'en': '',
    },
  },
  // ModeratorsPageAdmin
  {
    'htizu21c': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'w8xi0os0': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    'v83r54ro': {
      'it': 'MAIN MENU',
      'en': '',
    },
    'zg8mho68': {
      'it': 'Dashboard',
      'en': '',
    },
    'dh013mw3': {
      'it': 'Orders',
      'en': '',
    },
    '6m9aqbsm': {
      'it': 'Rides',
      'en': '',
    },
    'ppn54sh6': {
      'it': 'Clients',
      'en': '',
    },
    'ta7zl0nf': {
      'it': 'Drivers',
      'en': '',
    },
    'krg73hh0': {
      'it': 'Live map',
      'en': '',
    },
    'jhmp1zh5': {
      'it': 'Car Classes',
      'en': '',
    },
    '0wnvtnhz': {
      'it': 'Moderators',
      'en': '',
    },
    'getsxr5k': {
      'it': 'Settings',
      'en': '',
    },
    '4gnhw5wx': {
      'it': 'Good morning,',
      'en': '',
    },
    'upach97o': {
      'it': 'Mohamed',
      'en': '',
    },
    'j9q3njy5': {
      'it': 'you have',
      'en': '',
    },
    'hitof2zu': {
      'it': '3',
      'en': '',
    },
    'wohmj9gf': {
      'it': 'new message',
      'en': '',
    },
    'owygnkq3': {
      'it': 'Moderators list',
      'en': '',
    },
    'ejxpcxny': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'kadi1h3v': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    'io51gvz0': {
      'it': '+201090229396',
      'en': '',
    },
    '6i3j7qw0': {
      'it': 'Admin',
      'en': '',
    },
    'wrmd4o9q': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'ngxxchea': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    'cqk027i9': {
      'it': '+201090229396',
      'en': '',
    },
    '8w78jna7': {
      'it': 'Moderator',
      'en': '',
    },
    'btpnhdi8': {
      'it': 'Home',
      'en': '',
    },
  },
  // SettingsPageAdmin
  {
    '15kf9suc': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    '3bwy1k83': {
      'it': 'foxf.com@gmail.com',
      'en': '',
    },
    'v0h1m12s': {
      'it': 'MAIN MENU',
      'en': '',
    },
    '767kb0gu': {
      'it': 'Dashboard',
      'en': '',
    },
    'swwmn65m': {
      'it': 'Orders',
      'en': '',
    },
    'g1jxq6zf': {
      'it': 'Rides',
      'en': '',
    },
    'u5fpo4eu': {
      'it': 'Clients',
      'en': '',
    },
    '92ofhpvq': {
      'it': 'Drivers',
      'en': '',
    },
    'ykeq875o': {
      'it': 'Live map',
      'en': '',
    },
    'ebj9s303': {
      'it': 'Car Classes',
      'en': '',
    },
    'f89z564z': {
      'it': 'Moderators',
      'en': '',
    },
    'aibih196': {
      'it': 'Settings',
      'en': '',
    },
    'eto7zoa9': {
      'it': 'Good morning,',
      'en': '',
    },
    '10urj7n9': {
      'it': 'Mohamed',
      'en': '',
    },
    'wx42ktdf': {
      'it': 'you have',
      'en': '',
    },
    '9ynnro2i': {
      'it': '3',
      'en': '',
    },
    'dbejef9z': {
      'it': 'new message',
      'en': '',
    },
    'a1fsaj1o': {
      'it': 'General settings',
      'en': '',
    },
    'p5p1tgx3': {
      'it': 'Store name',
      'en': '',
    },
    'tnfdfa0v': {
      'it': '',
      'en': '',
    },
    'tgl66erx': {
      'it': 'Store description',
      'en': '',
    },
    'xk2ubyre': {
      'it': '',
      'en': '',
    },
    'fbrnq0rb': {
      'it': 'Store tags',
      'en': '',
    },
    'v9ajfs2f': {
      'it': '',
      'en': '',
    },
    '1uhmyaco': {
      'it': 'Store languages',
      'en': '',
    },
    'dj264ef3': {
      'it': 'Arabic language',
      'en': '',
    },
    '7f3k2mfa': {
      'it': 'English language',
      'en': '',
    },
    'c7e5p7g7': {
      'it': 'French language',
      'en': '',
    },
    'dqfvc1ez': {
      'it': 'Turkish language',
      'en': '',
    },
    't9p0jyf5': {
      'it': 'Indian language',
      'en': '',
    },
    'uvyfj78r': {
      'it': 'Wolof language',
      'en': '',
    },
    'bdy0t9my': {
      'it': 'Arabic language',
      'en': '',
    },
    'r8szh73q': {
      'it': 'English language',
      'en': '',
    },
    '2e07numf': {
      'it': 'French language',
      'en': '',
    },
    '64onbmxe': {
      'it': 'Spanish language',
      'en': '',
    },
    '1x1qmhh7': {
      'it': 'Turkish language',
      'en': '',
    },
    '2cpsok4l': {
      'it': 'Indian language',
      'en': '',
    },
    'c0kc8af2': {
      'it': 'Wolof language',
      'en': '',
    },
    'ido3ih8b': {
      'it': 'Platform commission',
      'en': '',
    },
    '3tqaesgv': {
      'it': 'Platform commission',
      'en': '',
    },
    'byhdkiyk': {
      'it': '',
      'en': '',
    },
    'cfhgs208': {
      'it': '20',
      'en': '',
    },
    'wtcrmraf': {
      'it': 'Save',
      'en': '',
    },
    'exzlyipz': {
      'it': 'Theme settings',
      'en': '',
    },
    'c6va2n2i': {
      'it': 'Upload store logo',
      'en': '',
    },
    'vhekp8w0': {
      'it': 'Activate dark mode',
      'en': '',
    },
    'u2xcqa0h': {
      'it': 'Color settings',
      'en': '',
    },
    'uhz9eo1y': {
      'it': 'Light Mode Theme',
      'en': '',
    },
    'xjqlg9sy': {
      'it': 'Primary',
      'en': '',
    },
    'mopcvyl5': {
      'it': '#90C3FD',
      'en': '',
    },
    'upvpypde': {
      'it': 'Secmdary',
      'en': '',
    },
    '6jm7tndv': {
      'it': '#39D2C0',
      'en': '',
    },
    'qroz9hif': {
      'it': 'Primary Text',
      'en': '',
    },
    'qe707txi': {
      'it': '#14181B',
      'en': '',
    },
    '2bnm3f6y': {
      'it': 'Secondary Text',
      'en': '',
    },
    'fn31tzqn': {
      'it': '#39D2C0',
      'en': '',
    },
    'rrvxmibu': {
      'it': 'Primary Backg..',
      'en': '',
    },
    'uv2eb4yd': {
      'it': '#FFFFFF',
      'en': '',
    },
    'yefj2baa': {
      'it': 'Secondary Bac..',
      'en': '',
    },
    'lmsglucg': {
      'it': '#F5F7FA',
      'en': '',
    },
    'uzd715q3': {
      'it': 'Light Mode Theme',
      'en': '',
    },
    'toljylnt': {
      'it': 'Primary',
      'en': '',
    },
    '24dkfun5': {
      'it': '#90C3FD',
      'en': '',
    },
    '2af53zt3': {
      'it': 'Secmdary',
      'en': '',
    },
    'qkqi8ax1': {
      'it': '#39D2C0',
      'en': '',
    },
    'ukirh6b9': {
      'it': 'Primary Text',
      'en': '',
    },
    '75qf6wqn': {
      'it': '#14181B',
      'en': '',
    },
    '8e4up763': {
      'it': 'Secondary Text',
      'en': '',
    },
    'bs8ngma4': {
      'it': '#39D2C0',
      'en': '',
    },
    '4zvtck2q': {
      'it': 'Primary Backg..',
      'en': '',
    },
    '4t384e1u': {
      'it': '#FFFFFF',
      'en': '',
    },
    'qpyjvwzc': {
      'it': 'Secondary Bac..',
      'en': '',
    },
    'tolm68ru': {
      'it': '#F5F7FA',
      'en': '',
    },
    'zmmvx7p4': {
      'it': 'Save',
      'en': '',
    },
    'xh8r22kw': {
      'it': 'User settings',
      'en': '',
    },
    'e14s8z9i': {
      'it': 'Activate registration',
      'en': '',
    },
    '7ibmoab5': {
      'it': 'Activate the shopping cart',
      'en': '',
    },
    'r3mw8dbe': {
      'it': 'Activate member communication\nvia live chat',
      'en': '',
    },
    '5uice4po': {
      'it': 'Activate product returns',
      'en': '',
    },
    'd32wqke0': {
      'it': 'Activate store content sharing',
      'en': '',
    },
    'fgjrrlht': {
      'it': 'Activate registration',
      'en': '',
    },
    'aqk1f1ci': {
      'it': 'Activate the shopping cart',
      'en': '',
    },
    'h7qmyy45': {
      'it': 'Activate product returns',
      'en': '',
    },
    'z11vmczu': {
      'it': 'Activate store content sharing',
      'en': '',
    },
    '8m7qwc8o': {
      'it': 'Store email',
      'en': '',
    },
    '08cihjnk': {
      'it': '',
      'en': '',
    },
    'gzqw3c48': {
      'it': 'Save',
      'en': '',
    },
    'bsjuqnaj': {
      'it': 'Team work',
      'en': '',
    },
    'x5jq25un': {
      'it': 'Activate sending a note to the Team work',
      'en': '',
    },
    '6mazxpcs': {
      'it': 'Save',
      'en': '',
    },
    '8v1tjkzq': {
      'it': 'Note',
      'en': '',
    },
    'oio0x3ya': {
      'it': '',
      'en': '',
    },
    'hpc143p1': {
      'it': 'Send note',
      'en': '',
    },
    'r0m0dyzd': {
      'it': 'Theme settings',
      'en': '',
    },
    '4wr1innd': {
      'it': 'Upload store logo',
      'en': '',
    },
    'm2nyw269': {
      'it': 'Activate dark mode',
      'en': '',
    },
    'kfcheub5': {
      'it': 'Color settings',
      'en': '',
    },
    'tumubyvz': {
      'it': 'Light Mode Theme',
      'en': '',
    },
    '1g1eui21': {
      'it': 'Primary',
      'en': '',
    },
    '3nwea9zd': {
      'it': '#90C3FD',
      'en': '',
    },
    '1p4tn8v5': {
      'it': 'Secmdary',
      'en': '',
    },
    'qwxjwoc7': {
      'it': '#39D2C0',
      'en': '',
    },
    '7xfvsqk6': {
      'it': 'Primary Text',
      'en': '',
    },
    'bu323ipt': {
      'it': '#14181B',
      'en': '',
    },
    'gcxxs0qx': {
      'it': 'Secondary Text',
      'en': '',
    },
    '33zsu1mn': {
      'it': '#39D2C0',
      'en': '',
    },
    'iw1o3tmi': {
      'it': 'Primary Backg..',
      'en': '',
    },
    'qfxpuqot': {
      'it': '#FFFFFF',
      'en': '',
    },
    'hif83rpu': {
      'it': 'Secondary Bac..',
      'en': '',
    },
    'n1h53pgn': {
      'it': '#F5F7FA',
      'en': '',
    },
    'tyqw20lp': {
      'it': 'Light Mode Theme',
      'en': '',
    },
    'xkk2mi99': {
      'it': 'Primary',
      'en': '',
    },
    '64rf6ykr': {
      'it': '#90C3FD',
      'en': '',
    },
    'bo2kj8q3': {
      'it': 'Secmdary',
      'en': '',
    },
    'rjn7lk4l': {
      'it': '#39D2C0',
      'en': '',
    },
    'n4cgqbsb': {
      'it': 'Primary Text',
      'en': '',
    },
    'jy1mks8h': {
      'it': '#14181B',
      'en': '',
    },
    'px1k3n5z': {
      'it': 'Secondary Text',
      'en': '',
    },
    'kfb667q4': {
      'it': '#39D2C0',
      'en': '',
    },
    'zselrdn7': {
      'it': 'Primary Backg..',
      'en': '',
    },
    'gdhpnjn2': {
      'it': '#FFFFFF',
      'en': '',
    },
    'w0bz91ti': {
      'it': 'Secondary Bac..',
      'en': '',
    },
    'hz6ryrij': {
      'it': '#F5F7FA',
      'en': '',
    },
    '2vjkm2zs': {
      'it': 'Save',
      'en': '',
    },
    'zv2ze8of': {
      'it': 'User settings',
      'en': '',
    },
    '44inzqv4': {
      'it': 'Activate registration',
      'en': '',
    },
    's8mvfbec': {
      'it': 'Activate the shopping cart',
      'en': '',
    },
    'd6bcqzve': {
      'it': 'Activate member communication\nvia live chat',
      'en': '',
    },
    '71kq6aya': {
      'it': 'Activate product returns',
      'en': '',
    },
    'n0laqkql': {
      'it': 'Activate store content sharing',
      'en': '',
    },
    'aeg32ejy': {
      'it': 'Activate registration',
      'en': '',
    },
    'mbo18asw': {
      'it': 'Activate the shopping cart',
      'en': '',
    },
    'rjzv9kff': {
      'it': 'Activate product returns',
      'en': '',
    },
    'f2nmsi71': {
      'it': 'Activate store content sharing',
      'en': '',
    },
    '1jbw7w0y': {
      'it': 'Store email',
      'en': '',
    },
    '5e8evgpr': {
      'it': '',
      'en': '',
    },
    '6ygkgjj2': {
      'it': 'Save',
      'en': '',
    },
    'gf74ahz9': {
      'it': 'Team work',
      'en': '',
    },
    'w488i6gp': {
      'it': 'Activate sending a note to the Team work',
      'en': '',
    },
    'i5wdds0v': {
      'it': 'Save',
      'en': '',
    },
    '68mwdnsa': {
      'it': 'Note',
      'en': '',
    },
    't1nviexk': {
      'it': '',
      'en': '',
    },
    '1n5qbr45': {
      'it': 'Send note',
      'en': '',
    },
    '4fa6cumt': {
      'it': 'Home',
      'en': '',
    },
  },
  // PhoneVerification
  {
    'y7bcm69g': {
      'it': 'Page Title',
      'en': '',
    },
    '8y8sohtx': {
      'it': 'Home',
      'en': '',
    },
  },
  // DriverArrived
  {
    'rm6a78hu': {
      'it': 'The driver arrived',
      'en': '',
    },
    'o6dnq81l': {
      'it': 'Mohamed Tarek',
      'en': '',
    },
    'ag98v3di': {
      'it': '4.9',
      'en': '',
    },
    '717vmkm1': {
      'it': '/5',
      'en': '',
    },
    'a7askyxz': {
      'it': 'EXCELENT DRIVER',
      'en': '',
    },
    'k5a02pbn': {
      'it': 'Mitsubishi',
      'en': '',
    },
    'e22mgwzz': {
      'it': 'sedan',
      'en': '',
    },
    'vv0may0q': {
      'it': 'Waiting fees will be added after',
      'en': '',
    },
    'wd5rla4h': {
      'it': 'On my way',
      'en': '',
    },
    'ci7r28vg': {
      'it': 'Cancel Ride',
      'en': '',
    },
  },
  // BookingCancelledSuccessfully
  {
    'ydy31h7j': {
      'it': 'Booking Cancelled Successfully!',
      'en': '',
    },
    'kw4aqja3': {
      'it': 'Your booking with CRN : ',
      'en': '',
    },
    '2llz0xgb': {
      'it': '#854HG23',
      'en': '',
    },
    'wt0cdh0u': {
      'it': '\nhas been cancelled successfully.',
      'en': '',
    },
    'edr34nuu': {
      'it': 'Got it',
      'en': '',
    },
  },
  // SendAlert
  {
    '285ml4ff': {
      'it': 'Continue to send Alert?',
      'en': '',
    },
    'pbc0i2ch': {
      'it': 'Your booking with CRN : ',
      'en': '',
    },
    '2564ri8v': {
      'it': '#854HG23',
      'en': '',
    },
    '7lc0qgnx': {
      'it': '\nhas been cancelled successfully.',
      'en': '',
    },
    'x00clo32': {
      'it': 'Cancel',
      'en': '',
    },
    'egnspgdr': {
      'it': 'Send Alert',
      'en': '',
    },
  },
  // AddEmergencyContact
  {
    'eu9t5qdv': {
      'it': 'Add Emergency Contact',
      'en': '',
    },
    'xc16insl': {
      'it': 'Select Contacts',
      'en': '',
    },
    'ejjqwfl0': {
      'it': 'Add Emergency Contacts',
      'en': '',
    },
  },
  // PaymentMethods
  {
    'tixo3k1f': {
      'it': 'Credit cards',
      'en': '',
    },
    'v5fysaiz': {
      'it': 'Card holdor name',
      'en': '',
    },
    'qucjvhbm': {
      'it': 'Credit card number',
      'en': '',
    },
    'xsxm8rxo': {
      'it': 'Expiration Date',
      'en': '',
    },
    'o5tstjsn': {
      'it': 'CVV',
      'en': '',
    },
    'ymsftedr': {
      'it': 'Save as primary payment method',
      'en': '',
    },
    '011ugumt': {
      'it': 'Save',
      'en': '',
    },
  },
  // Logout
  {
    '7ablbj3s': {
      'it': 'Logout',
      'en': '',
    },
    '4wtib0oy': {
      'it': 'Are you sure you want to log out?',
      'en': '',
    },
    '3iyq9hpc': {
      'it': 'Cancel',
      'en': '',
    },
    'a8ee1qwt': {
      'it': 'Yes, Logout',
      'en': '',
    },
  },
  // ApplicationSubmittedVerification
  {
    'l1i7kisg': {
      'it': 'Application Submitted for\nVerification',
      'en': '',
    },
    'eu9kal65': {
      'it':
          'We will get in touch in 48 Working\nhours. Be ready to for your ride!',
      'en': '',
    },
    '6h2pyhhi': {
      'it': 'Got it',
      'en': '',
    },
  },
  // ArrivedAtCustomerLocation
  {
    'caen3rak': {
      'it': 'Arrived At Customer Location',
      'en': '',
    },
    'ff132stc': {
      'it': '1901 Thornridge Cir. Shiloh, Ha...',
      'en': '',
    },
    '6dpbefem': {
      'it': 'Collect Cash',
      'en': '',
    },
  },
  // Miscellaneous
  {
    'a4yfu7qj': {
      'it': '',
      'en': '',
    },
    'wggdy3v0': {
      'it': '',
      'en': '',
    },
    'y1kdgcq1': {
      'it':
          'This app requires location access to provide pickup and drop-off services',
      'en': '',
    },
    '84rdn3s7': {
      'it':
          'This app needs microphone access to enable voice communication with your driver',
      'en': '',
    },
    'e56bxkwd': {
      'it':
          'This app needs notification access to keep you updated on ride status and driver arrival',
      'en': '',
    },
    'xkepya3n': {
      'it':
          'This app needs access to your contacts to help you share rides with friends',
      'en': '',
    },
    '7fe90b23': {
      'it': '',
      'en': '',
    },
    'eskhpd20': {
      'it': '',
      'en': '',
    },
    'fkdifieu': {
      'it': '',
      'en': '',
    },
    't0z4j0ty': {
      'it': '',
      'en': '',
    },
    'pz6tiplz': {
      'it': '',
      'en': '',
    },
    'abllemfv': {
      'it': '',
      'en': '',
    },
    'zokywzhd': {
      'it': '',
      'en': '',
    },
    '70cc18h1': {
      'it': '',
      'en': '',
    },
    'btq7zhy1': {
      'it': '',
      'en': '',
    },
    'pl6nra80': {
      'it': '',
      'en': '',
    },
    '0wauv1nd': {
      'it': '',
      'en': '',
    },
    'z3ycszzk': {
      'it': '',
      'en': '',
    },
    '43pbegeg': {
      'it': '',
      'en': '',
    },
    'kut06vwd': {
      'it': '',
      'en': '',
    },
    '0o0xjacf': {
      'it': '',
      'en': '',
    },
    'qht5pjuj': {
      'it': '',
      'en': '',
    },
    'ks787xcf': {
      'it': '',
      'en': '',
    },
    'yodw2b5v': {
      'it': '',
      'en': '',
    },
    'brr7i5rb': {
      'it': '',
      'en': '',
    },
    '62nk3ynr': {
      'it': '',
      'en': '',
    },
    'x1oquoic': {
      'it': '',
      'en': '',
    },
    '52g76ubx': {
      'it': '',
      'en': '',
    },
    'n34wv5v1': {
      'it': '',
      'en': '',
    },
    'maotwlms': {
      'it': '',
      'en': '',
    },
    'uvbqbynl': {
      'it': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
