// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';

class VerifyOtpModel extends Equatable {
  Map<String, dynamic> response;
  VerifyOtpModel({required this.response});

  @override
  // TODO: implement props
  List<Object> get props => [response];

  VerifyOtpModel copyWith({Map<String, dynamic>? response}) {
    return VerifyOtpModel(response: response ?? this.response);
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'response': response};
  }

  factory VerifyOtpModel.fromMap(Map<String, dynamic> map) {
    return VerifyOtpModel(
      response: Map<String, dynamic>.from(
        (map['response'] as Map<String, dynamic>),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory VerifyOtpModel.fromJson(String source) =>
      VerifyOtpModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  bool get stringify => true;
}
