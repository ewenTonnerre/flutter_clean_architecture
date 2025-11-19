import 'dart:convert';

import 'package:flutter_clean_architecture/core/utils/typedef.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    required super.firstName,
    required super.lastName,
  });

  const UserModel.empty()
      : super(
          id: 0,
          email: '_empty.email',
          firstName: '_empty.firstName',
          lastName: '_empty.lastName',
        );

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(jsonDecode(source) as DataMap);

  UserModel copyWith({
    int? id,
    String? email,
    String? firstName,
    String? lastName,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
    );
  }

  UserModel.fromMap(DataMap map)
      : super(
          id: map['id'] as int,
          email: map['email'] as String,
          firstName: map['firstName'] as String,
          lastName: map['lastName'] as String,
        );

  DataMap toMap() => {
        'id': id,
        'email': email,
        'firstName': firstName,
        'lastName': lastName,
      };

  String toJson() => jsonEncode(toMap());
}
