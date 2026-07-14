class User {

  int? id;

  String fullName;

  String email;

  String avatar;

  User({

    this.id,

    required this.fullName,

    required this.email,

    required this.avatar,

  });

  factory User.fromMap(Map<String,dynamic> map){

    return User(

      id: map["id"],

      fullName: map["fullName"],

      email: map["email"],

      avatar: map["avatar"],

    );

  }

  Map<String,dynamic> toMap(){

    return{

      "id":id,

      "fullName":fullName,

      "email":email,

      "avatar":avatar,

    };

  }

}