import 'dart:io';

class UserModel {
  final int? id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String? password;
  final File? image; // New field for image file
  final String? imagePath;
  final String? isVerified;

  UserModel({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    this.password,
    this.image,
    this.imagePath,
    this.isVerified,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      phone: json['phone'].toString(),
      password: json['password'],
      image: null, // Placeholder, as File objects are not JSON serializable
      imagePath: json['image_path'],
      isVerified: json['is_verified'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone': phone,
      if (password != null) 'password': password,
    };
  }

  Map<String, dynamic> toFormData() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone': phone,
      'password': password,
      'image': image,
    };
  }
}
