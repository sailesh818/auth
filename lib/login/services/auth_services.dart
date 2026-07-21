import 'package:firebase_auth/firebase_auth.dart';


class AuthService {


static final auth =
FirebaseAuth.instance;



static Future<String?> createAccount(

String email,

String password,

String confirmPassword,

) async {



if(email.isEmpty ||
 password.isEmpty ||
 confirmPassword.isEmpty){

return "Fill all fields";

}



if(password != confirmPassword){

return "Passwords do not match";

}



if(password.length < 6){

return "Password too short";

}



try{


await auth.createUserWithEmailAndPassword(

email: email,

password: password,

);


return null;


}


on FirebaseAuthException catch(e){


if(e.code ==
"email-already-in-use"){

return "Email already exists";

}


if(e.code ==
"invalid-email"){

return "Invalid email";

}


return "Something went wrong";


}


}


}