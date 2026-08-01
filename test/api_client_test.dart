import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:harvest/app/data/provider/api_client.dart';

void main() {
  test('uses Android emulator host for Android platforms', () {
    expect(
      ApiClient.resolveBaseUrlForPlatform(TargetPlatform.android),
      'http://10.0.2.2:8000',
    );
  });

  test('uses localhost for non-Android platforms', () {
    expect(
      ApiClient.resolveBaseUrlForPlatform(TargetPlatform.iOS),
      'http://127.0.0.1:8000',
    );
    expect(
      ApiClient.resolveBaseUrlForPlatform(TargetPlatform.linux),
      'http://127.0.0.1:8000',
    );
  });

  test('offers emulator-first fallback URLs for Android', () {
    expect(
      ApiClient.resolveCandidateBaseUrls(isWeb: false, isAndroid: true),
      ['http://10.0.2.2:8000', 'http://127.0.0.1:8000'],
    );
  });
  test('uses Android emulator host for Android builds', () {
    expect(
      ApiClient.resolveBaseUrl(isWeb: false, isAndroid: true),
      'http://10.0.2.2:8000',
    );
  });

  test('uses localhost for web and desktop builds', () {
    expect(
      ApiClient.resolveBaseUrl(isWeb: true, isAndroid: false),
      'http://127.0.0.1:8000',
    );

    expect(
      ApiClient.resolveBaseUrl(isWeb: false, isAndroid: false),
      'http://127.0.0.1:8000',
    );
  });
}
