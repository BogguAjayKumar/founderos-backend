import 'dart:convert';

import '../generated/protocol.dart';

/// Utilities for reading and applying dotted-path diffs on site content JSON.
///
/// Supported path patterns:
/// - `contact.email`
/// - `hero.heading`
/// - `promoBannerUrl`
/// - `pricingPlans.professional.price` (matches list item where `id == 'professional'`)
/// - `services.seo.description` (matches list item where `id == 'seo'`)
/// - `announcements.+` (prepends a new announcement JSON object or plain string)
class ContentPatcher {
  static dynamic getAtPath(Map<String, dynamic> root, String path) {
    final segments = path.split('.').where((s) => s.isNotEmpty).toList();
    if (segments.isEmpty) return null;

    dynamic current = root;
    for (final seg in segments) {
      if (seg == '+') return null;
      if (current is Map<String, dynamic>) {
        if (!current.containsKey(seg)) return null;
        current = current[seg];
      } else if (current is List) {
        final item = _findListElement(current, seg);
        if (item == null) return null;
        current = item;
      } else {
        return null;
      }
    }
    return current;
  }

  /// Applies all [diffs] intended for a single site to a deep copy of [content].
  static Map<String, dynamic> applyDiffs(
    Map<String, dynamic> content,
    List<FieldDiff> diffs,
  ) {
    final copy = jsonDecode(jsonEncode(content)) as Map<String, dynamic>;
    for (final diff in diffs) {
      final parsedNewValue = _parseValue(diff.newValue);
      setAtPath(copy, diff.path, parsedNewValue);
    }
    return copy;
  }

  /// Sets [value] at [path] in [root], creating intermediate maps if needed.
  static void setAtPath(Map<String, dynamic> root, String path, dynamic value) {
    final segments = path.split('.').where((s) => s.isNotEmpty).toList();
    if (segments.isEmpty) return;

    dynamic current = root;
    for (var i = 0; i < segments.length - 1; i++) {
      final seg = segments[i];
      if (current is Map<String, dynamic>) {
        current = current.putIfAbsent(seg, () => <String, dynamic>{});
      } else if (current is List) {
        final next = _findListElement(current, seg);
        if (next == null) {
          throw FormatException(
            'Could not find element "$seg" while patching path "$path"',
          );
        }
        current = next;
      } else {
        throw FormatException(
          'Cannot traverse non-container at "$seg" in path "$path"',
        );
      }
    }

    final leaf = segments.last;
    if (current is Map<String, dynamic>) {
      if (leaf == '+') {
        throw FormatException('Cannot append to map at "$path"');
      }
      current[leaf] = value;
    } else if (current is List) {
      if (leaf == '+') {
        current.insert(0, value);
        return;
      }
      final idx = int.tryParse(leaf);
      if (idx != null && idx >= 0 && idx < current.length) {
        current[idx] = value;
        return;
      }
      throw FormatException('Invalid list leaf "$leaf" in path "$path"');
    } else {
      throw FormatException('Target container is not mutable for path "$path"');
    }
  }

  static dynamic _findListElement(List<dynamic> list, String key) {
    final idx = int.tryParse(key);
    if (idx != null && idx >= 0 && idx < list.length) {
      return list[idx];
    }
    for (final item in list) {
      if (item is Map &&
          (item['id']?.toString().toLowerCase() == key.toLowerCase() ||
              item['name']?.toString().toLowerCase() == key.toLowerCase())) {
        return item;
      }
    }
    return null;
  }

  /// Parses JSON literals (`1199`, `true`, `null`, `{...}`, `[...]`) when valid,
  /// otherwise keeps the string as-is.
  static dynamic _parseValue(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return '';
    if (trimmed == 'null') return null;
    if (trimmed == 'true') return true;
    if (trimmed == 'false') return false;
    final asInt = int.tryParse(trimmed);
    if (asInt != null) return asInt;
    final asDouble = double.tryParse(trimmed);
    if (asDouble != null && trimmed.contains('.')) return asDouble;
    if ((trimmed.startsWith('{') && trimmed.endsWith('}')) ||
        (trimmed.startsWith('[') && trimmed.endsWith(']'))) {
      try {
        return jsonDecode(trimmed);
      } catch (_) {
        return raw;
      }
    }
    return raw;
  }

  static String formatValue(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    if (value is num || value is bool) return value.toString();
    return jsonEncode(value);
  }
}
