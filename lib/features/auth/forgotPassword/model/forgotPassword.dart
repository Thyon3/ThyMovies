// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';

class ForgotPasswordModel extends Equatable {
  Map<String, dynamic> response;
  ForgotPasswordModel({required this.response});

  @override
  // TODO: implement props
  List<Object> get props => [response];

  ForgotPasswordModel copyWith({Map<String, dynamic>? response}) {
    return ForgotPasswordModel(response: response ?? this.response);
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'response': response};
  }

  factory ForgotPasswordModel.fromMap(Map<String, dynamic> map) {
    return ForgotPasswordModel(
      response: Map<String, dynamic>.from(
        (map['response'] as Map<String, dynamic>),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory ForgotPasswordModel.fromJson(String source) =>
      ForgotPasswordModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  bool get stringify => true;
}
