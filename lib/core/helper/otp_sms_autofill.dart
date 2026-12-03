import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:sms_autofill/sms_autofill.dart';

class OtpSmsAutofill {
  OtpSmsAutofill._();

  static final OtpSmsAutofill instance = OtpSmsAutofill._();

  final SmsAutoFill _smsAutoFill = SmsAutoFill();
  final StreamController<String> _codes = StreamController<String>.broadcast();

  StreamSubscription<String>? _smsSubscription;
  String? _latestCode;
  String? _appSignature;

  Stream<String> get codes => _codes.stream;
  String? get latestCode => _latestCode;

  Future<void> startListening() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;

    _latestCode = null;
    _smsSubscription ??= _smsAutoFill.code.listen((code) {
      _latestCode = code;
      _codes.add(code);
      developer.log('OTP received from SMS Retriever.', name: 'OTP_AUTOFILL');
    });

    try {
      if (kDebugMode && _appSignature == null) {
        _appSignature = await _smsAutoFill.getAppSignature;
        if (_appSignature!.isNotEmpty) {
          debugPrint('[OTP_AUTOFILL] Android SMS app hash: $_appSignature');
        }
      }
    } on PlatformException catch (error) {
      developer.log(
        'Android SMS app hash could not be retrieved.',
        name: 'OTP_AUTOFILL',
        error: error.code,
      );
    } on MissingPluginException catch (error) {
      developer.log(
        'Android SMS autofill plugin is unavailable while retrieving the app hash.',
        name: 'OTP_AUTOFILL',
        error: error.message,
      );
    }

    try {
      await _smsAutoFill.listenForCode(smsCodeRegexPattern: r'\d{5}');
      developer.log(
        'Android SMS Retriever listener started.',
        name: 'OTP_AUTOFILL',
      );
    } on PlatformException catch (error) {
      developer.log(
        'Android SMS autofill could not start; manual OTP entry remains available.',
        name: 'OTP_AUTOFILL',
        error: error.code,
      );
    } on MissingPluginException catch (error) {
      developer.log(
        'Android SMS autofill plugin is unavailable; manual OTP entry remains available.',
        name: 'OTP_AUTOFILL',
        error: error.message,
      );
    }
  }

  Future<void> stopListening() async {
    await _smsSubscription?.cancel();
    _smsSubscription = null;
    _latestCode = null;

    try {
      await _smsAutoFill.unregisterListener();
    } on PlatformException catch (error) {
      developer.log(
        'Android SMS autofill listener could not stop.',
        name: 'OTP_AUTOFILL',
        error: error.code,
      );
    } on MissingPluginException catch (error) {
      developer.log(
        'Android SMS autofill plugin is unavailable during cleanup.',
        name: 'OTP_AUTOFILL',
        error: error.message,
      );
    }
  }
}
