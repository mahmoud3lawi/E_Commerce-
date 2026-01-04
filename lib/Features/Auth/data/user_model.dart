// e_commerce/Features/Auth/data/user_model.dart

class UserModel {
  final String accessToken;
  final String refreshToken;
  final int id;       
  final String email;
  final String userName;
  final String image;
  final String gender;

  UserModel({
    required this.accessToken,
    required this.refreshToken,
    required this.id,
    required this.email,
    required this.userName,
    required this.image,
    required this.gender,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      // AccessToken و RefreshToken
      accessToken: json['token'] ?? json['accessToken'] ?? '',
      refreshToken: json['refreshToken'] ?? '',
      
      // ID يجب أن يكون Int
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? '0') ?? 0, 
      
      // بيانات المستخدم الأخرى 
      email: json['email'] ?? '',
      userName: json['username'] ?? '',
      image: json['image'] ?? '',
      gender: json['gender'] ?? '',
    );
  }
}