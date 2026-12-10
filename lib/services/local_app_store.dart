import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/study_group.dart';

class LocalAppStore {
  LocalAppStore._();

  static const _groupsKey = 'campuslink_groups_v1';
  static const _joinedGroupsKey = 'campuslink_joined_groups_v1';
  static final ValueNotifier<List<StudyGroup>> groups =
      ValueNotifier<List<StudyGroup>>(initialStudyGroups);

  static late SharedPreferences _preferences;

  static Future<void> initialize() async {
    _preferences = await SharedPreferences.getInstance();
    final savedGroups = _preferences.getString(_groupsKey);
    if (savedGroups == null) {
      await _saveGroups(initialStudyGroups);
      return;
    }

    final decoded = jsonDecode(savedGroups) as List<dynamic>;
    groups.value = decoded
        .map((item) => StudyGroup.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
  }

  static Future<void> createGroup(StudyGroup group) async {
    await _saveGroups([group, ...groups.value]);
    final joined = _preferences.getStringList(_joinedGroupsKey) ?? [];
    joined.add(group.id);
    await _preferences.setStringList(_joinedGroupsKey, joined);
  }

  static bool hasJoined(String groupId) {
    return (_preferences.getStringList(_joinedGroupsKey) ?? []).contains(
      groupId,
    );
  }

  static Future<bool> joinGroup(String groupId) async {
    final joined = _preferences.getStringList(_joinedGroupsKey) ?? [];
    if (joined.contains(groupId)) return false;

    joined.add(groupId);
    await _preferences.setStringList(_joinedGroupsKey, joined);
    final updatedGroups = groups.value
        .map(
          (group) => group.id == groupId
              ? StudyGroup(
                  id: group.id,
                  title: group.title,
                  subject: group.subject,
                  memberCount: group.memberCount + 1,
                  mode: group.mode,
                  color: group.color,
                  description: group.description,
                )
              : group,
        )
        .toList(growable: false);
    await _saveGroups(updatedGroups);
    return true;
  }

  static Future<void> _saveGroups(List<StudyGroup> value) async {
    groups.value = List.unmodifiable(value);
    await _preferences.setString(
      _groupsKey,
      jsonEncode(value.map((group) => group.toJson()).toList()),
    );
  }
}
