/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A single before-and-after field modification inside a proposal.
abstract class FieldDiff
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FieldDiff._({
    required this.siteKey,
    required this.path,
    required this.label,
    required this.oldValue,
    required this.newValue,
  });

  factory FieldDiff({
    required String siteKey,
    required String path,
    required String label,
    required String oldValue,
    required String newValue,
  }) = _FieldDiffImpl;

  factory FieldDiff.fromJson(Map<String, dynamic> jsonSerialization) {
    return FieldDiff(
      siteKey: jsonSerialization['siteKey'] as String,
      path: jsonSerialization['path'] as String,
      label: jsonSerialization['label'] as String,
      oldValue: jsonSerialization['oldValue'] as String,
      newValue: jsonSerialization['newValue'] as String,
    );
  }

  String siteKey;

  String path;

  String label;

  String oldValue;

  String newValue;

  /// Returns a shallow copy of this [FieldDiff]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FieldDiff copyWith({
    String? siteKey,
    String? path,
    String? label,
    String? oldValue,
    String? newValue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FieldDiff',
      'siteKey': siteKey,
      'path': path,
      'label': label,
      'oldValue': oldValue,
      'newValue': newValue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FieldDiff',
      'siteKey': siteKey,
      'path': path,
      'label': label,
      'oldValue': oldValue,
      'newValue': newValue,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _FieldDiffImpl extends FieldDiff {
  _FieldDiffImpl({
    required String siteKey,
    required String path,
    required String label,
    required String oldValue,
    required String newValue,
  }) : super._(
         siteKey: siteKey,
         path: path,
         label: label,
         oldValue: oldValue,
         newValue: newValue,
       );

  /// Returns a shallow copy of this [FieldDiff]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FieldDiff copyWith({
    String? siteKey,
    String? path,
    String? label,
    String? oldValue,
    String? newValue,
  }) {
    return FieldDiff(
      siteKey: siteKey ?? this.siteKey,
      path: path ?? this.path,
      label: label ?? this.label,
      oldValue: oldValue ?? this.oldValue,
      newValue: newValue ?? this.newValue,
    );
  }
}
