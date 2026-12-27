 class AuthModel {
  final bool status;
  final String message;

  new({required this.status, required this.message});
  factory AuthModel.fromJsone(Map json){
    return AuthModel(status: json["status"], message: json["message"]);
  }
 }