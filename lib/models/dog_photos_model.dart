import 'dart:convert';
import 'package:flutter/material.dart';

@immutable
class DogPhotosModel {
  final String? message;
  final String? status;

  const DogPhotosModel({this.message, this.status});

  @override
  String toString() => 'DogPhotosModel(message: $message, status: $status)';

  factory DogPhotosModel.fromMap(Map<String, dynamic> data) {
    return DogPhotosModel(
      message: data['message'] as String?,
      status: data['status'] as String?,
    );
  }

  Map<String, dynamic> toMap() => {'message': message, 'status': status};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [DogPhotosModel].
  factory DogPhotosModel.fromJson(String data) {
    return DogPhotosModel.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [DogPhotosModel] to a JSON string.
  String toJson() => json.encode(toMap());

  DogPhotosModel copyWith({String? message, String? status}) {
    return DogPhotosModel(
      message: message ?? this.message,
      status: status ?? this.status,
    );
  }
}
