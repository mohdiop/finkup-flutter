class UpdateUserRequest {
  String? email;
  String? password;
  String? firstName;
  String? lastName;

  UpdateUserRequest({this.email, this.password, this.firstName, this.lastName});

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
    };
  }
}
