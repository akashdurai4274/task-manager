// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/material.dart';

@immutable
class User2 {
  final String name;
  final String email;
  const User2({required this.name, required this.email});

  User2 copyWith({String? name, String? email}) {
    return User2(name: name ?? this.name, email: email ?? this.email);
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'email': email};
  }

  factory User2.fromMap(Map<String, dynamic> map) {
    return User2(name: map['name'] as String, email: map['email'] as String);
  }

  String toJson() => json.encode(toMap());

  factory User2.fromJson(String source) =>
      User2.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'User2(name: $name, email: $email)';

  @override
  bool operator ==(covariant User2 other) {
    if (identical(this, other)) return true;

    return other.name == name && other.email == email;
  }

  @override
  int get hashCode => name.hashCode ^ email.hashCode;
}


