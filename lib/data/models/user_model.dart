// Model untuk data User

class UserStatusModel {
  final int id;

  UserStatusModel({
    required this.id,
  });

  factory UserStatusModel.fromJson(Map<String, dynamic> json) {
    return UserStatusModel(
      id: json["id"] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
    };
  }
}

class UserModel {
  final int id;
  final String email;

  UserModel({
    required this.id,
    required this.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"] as int,
      email: json["email"] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "email": email,
    };
  }
}

