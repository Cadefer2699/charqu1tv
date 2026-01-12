// ignore_for_file: constant_identifier_names

import 'package:country_picker/country_picker.dart';
import 'package:streamit_laravel/generated/assets.dart';

const APP_NAME = 'Charqui TV';
const APP_MINI_LOGO_URL = Assets.assetsAppMiniLogo;
const APP_LOGO_URL = Assets.assetsAppLogo;
const APP_FONT_FAMILY = 'Roboto';
const DEFAULT_LANGUAGE = 'en';
const AUTO_SLIDER_SECOND = 6000;
const CUSTOM_AD_AUTO_SLIDER_SECOND_VIDEO = 30000;
const CUSTOM_AD_AUTO_SLIDER_SECOND_IMAGE = 30000;
const LIVE_AUTO_SLIDER_SECOND = 5;

const API_VERSION = 3;

///DO NOT ADD SLASH HERE
const DOMAIN_URL = "https://charquitv.com";

const BASE_URL = '$DOMAIN_URL/api/';

const APP_APPSTORE_URL = '';
const APP_PLAY_STORE_URL = 'https://play.google.com/store/apps/details?id=com.charquitv.charquitv';

///LOCAL VIDEO TYPE URL
const LOCAL_VIDEO_DOMAIN_URL = '$DOMAIN_URL/storage/streamit-laravel/';

//Note: For FIREBASE_SERVER_CLIENT_ID ---> Go to android/app/google-services.json
// - Find press ctrl+F and look for "client_type": 3
// "client_id" in same object has be pasted here

const FIREBASE_SERVER_CLIENT_ID = '193933707768-jee8e3deh2kg82nfn55377v49rqr6kqo.apps.googleusercontent.com';

//region STRIPE
const STRIPE_URL = 'https://api.stripe.com/v1/payment_intents';
const STRIPE_merchantIdentifier = "merchant.flutter.stripe.test";
const STRIPE_MERCHANT_COUNTRY_CODE = 'IN';
const STRIPE_CURRENCY_CODE = 'INR';
//endregion

//region RazorPay
const String commonSupportedCurrency = 'INR';
//endregion

//region  PAYSTACK
const String payStackCurrency = "NGN";
//endregion

// PAYPAl
const String payPalSupportedCurrency = 'USD';
//endregion

//ADs
// // //Android
const INTERSTITIAL_AD_ID = "Please add your ad id here";
const BANNER_AD_ID = "Please add your ad id here";
// //IOS
const IOS_INTERSTITIAL_AD_ID = "Please add your ad id here";
const IOS_BANNER_AD_ID = "Please add your ad id here";

//region defaultCountry
Country get defaultCountry => Country(
      phoneCode: '51',
      countryCode: 'PE',
      e164Sc: 51,
      geographic: true,
      level: 1,
      name: 'Peru',
      example: '970885131',
      displayName: 'Peru (PE) [+51]',
      displayNameNoCountryCode: 'Peru (PE)',
      e164Key: '51-PE-0',
      fullExampleWithPlusSign: '+51970885131',
    );
//endregion