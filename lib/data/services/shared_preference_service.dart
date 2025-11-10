import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/rendering.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:somali_web/core/app_keys.dart';
import 'package:somali_web/data/model/management_model.dart';

import '../model/region_clan_model.dart';

class SharedPreferenceService {
  static SharedPreferenceService? _instance;
  static SharedPreferencesWithCache? _preferences;

  SharedPreferenceService._internal();

  static Future<SharedPreferenceService> getInstance() async {
    _instance ??= SharedPreferenceService._internal();
    _preferences = await SharedPreferencesWithCache.create(
      cacheOptions: SharedPreferencesWithCacheOptions(
        allowList: AppKeys.keyList.toSet(),
      ),
    );
    return _instance!;
  }

  Future setUserData(ManagementModel user) async {
    try {
      await setString(AppKeys.emailKey, user.email);
      await setString(AppKeys.nameKey, user.name);
      await setString(AppKeys.tokenKey, user.token ?? "");
    } on Exception catch (e) {
      debugPrint(
        "Error to set User data on sharedpreference. Exception ${e.toString()}",
      );
    }
  }

  Future<void> saveDataList(int type, List<RegionClanModel> list) async {
    final encodedData = jsonEncode(list.map((e) => e.toJson()).toList());
    if (type == 0) {
      await setString(AppKeys.regionKey, encodedData);
    } else if (type == 1) {
      await setString(AppKeys.clanKey, encodedData);
    }
  }

  Future<List<RegionClanModel>> getDataList(int type) async {
    final data = getString(type == 0 ? AppKeys.regionKey : AppKeys.clanKey);

    if (data != null) {
      final decoded = jsonDecode(data) as List;
      return decoded.map((e) => RegionClanModel.fromJson(e)).toList();
    }

    return [];
  }

  Future<String> getUserToken() async {
    return getString(AppKeys.tokenKey) ?? "";
  }

  // Setters
  Future setString(String key, String value) async {
    return await _preferences!.setString(key, value);
  }

  // Getters
  String? getString(String key) => _preferences!.getString(key);

  // Remove a specific key
  Future remove(String key) async {
    return await _preferences!.remove(key);
  }

  // Clear all preferences
  Future clear() async {
    if (_preferences != null) {
      await _preferences!.clear();
    }
  }

  // Check if key exists
  bool containsKey(String key) {
    return _preferences!.containsKey(key);
  }
}
