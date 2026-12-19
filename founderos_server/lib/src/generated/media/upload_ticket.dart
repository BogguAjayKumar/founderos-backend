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
import 'package:serverpod/serverpod.dart' as _is;

/// Direct upload ticket returned for Serverpod public file storage.
abstract class UploadTicket
    implements _is.SerializableModel, _is.ProtocolSerialization {
  UploadTicket._({
    required this.storagePath,
    required this.uploadDescription,
  });

  factory UploadTicket({
    required String storagePath,
    required String uploadDescription,
  }) = _UploadTicketImpl;

  factory UploadTicket.fromJson(Map<String, dynamic> jsonSerialization) {
    return UploadTicket(
      storagePath: jsonSerialization['storagePath'] as String,
      uploadDescription: jsonSerialization['uploadDescription'] as String,
    );
  }

  String storagePath;

  String uploadDescription;

  /// Returns a shallow copy of this [UploadTicket]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UploadTicket copyWith({
    String? storagePath,
    String? uploadDescription,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UploadTicket',
      'storagePath': storagePath,
      'uploadDescription': uploadDescription,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UploadTicket',
      'storagePath': storagePath,
      'uploadDescription': uploadDescription,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UploadTicketImpl extends UploadTicket {
  _UploadTicketImpl({
    required String storagePath,
    required String uploadDescription,
  }) : super._(
         storagePath: storagePath,
         uploadDescription: uploadDescription,
       );

  /// Returns a shallow copy of this [UploadTicket]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UploadTicket copyWith({
    String? storagePath,
    String? uploadDescription,
  }) {
    return UploadTicket(
      storagePath: storagePath ?? this.storagePath,
      uploadDescription: uploadDescription ?? this.uploadDescription,
    );
  }
}
