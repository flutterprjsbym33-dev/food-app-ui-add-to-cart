import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

ValueNotifier<AuthService> authServices = ValueNotifier(AuthService());

class AuthService{
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore fireStore = FirebaseFirestore.instance;

  User? get currentUser => firebaseAuth.currentUser;

  Stream<User?> get authStateChange => firebaseAuth.authStateChanges();

  Future<UserCredential> signIn({
    required String email,
    required String password,
    required String Fullname

  }) async
  {
      UserCredential user  = await firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
     String uid = currentUser!.uid;
     await fireStore.collection('users').doc(uid).set({
       'email':email,
       'fullName':Fullname,
       'image':'',


     });

     return user;


  }

  Future<UserCredential> login({
    required String email,
    required String password,

  }) async
  {
    return await firebaseAuth.signInWithEmailAndPassword(email: email, password: password);


  }

  Future<void> signOut() async {
    return await firebaseAuth.signOut();
  }

  Future<void> resetPassword({ required String email}) async {
    return await firebaseAuth.sendPasswordResetEmail(email: email);
  }

  Future<void> updateUserName({required String userName}) async {
    return await currentUser!.updateDisplayName(userName);
  }

  Future<void> deleteAccount({
    required String email,
    required String password
  }) async {
    AuthCredential credential = EmailAuthProvider.credential(email: email, password: password);
    await currentUser!.reauthenticateWithCredential(credential);
    await currentUser!.delete();
    await firebaseAuth.signOut();
  }

  Future<void> resetPasswordWithCurrent({
    required String email,
    required String password,
    required String newPassword
  }) async {
    AuthCredential credential = EmailAuthProvider.credential(email: email, password: password);
    await currentUser!.reauthenticateWithCredential(credential);
    await currentUser!.delete();
    await currentUser!.updatePassword(newPassword);
  }

  //Google Login
Future<User?> signInWithGoogle() async{
    try{
      final GoogleSignInAccount?  googleuser = await GoogleSignIn().signIn();
      if (googleuser == null) return null;
      final GoogleSignInAuthentication googleAuth = await googleuser.authentication;


      final credential =   GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential =  await firebaseAuth.signInWithCredential(credential);
      final user = userCredential.user;
      if(user!=null);
      final userId = userCredential.user!.uid;
      fireStore.collection('users').doc(userId).set({
        'email': user!.email ?? '',
        'fullName': user.displayName ?? googleuser.displayName ?? '',
        'image': user.photoURL ?? '',
        'provider': 'google',
        'lastSeen': Timestamp.now(),


      },SetOptions(merge: true));


    }catch(e){}
}

  Future<User?> signInWithFacebook() async{
    final result = await FacebookAuth.instance.login(permissions: ['email','public_profile']);
    if(result.status==LoginStatus.success){
      final userData = await FacebookAuth.instance.getUserData(
        fields: "name,email,picture.width(200)"
      );
      
     final credential =  FacebookAuthProvider.credential(result.accessToken!.token);
    final userCredential = await firebaseAuth.signInWithCredential(credential);
    final user = userCredential.user;
    final id = user!.uid;


    final imageUrl = userData['picture']['data']['url'] as String;

    FirebaseFirestore.instance.collection('users').doc(id).set({
      'email': user.email ?? userData['email'] ?? '',
      'fullName': user.displayName ?? userData['name'] ?? '',
      'image': user.photoURL ?? imageUrl ?? '',
      'provider': 'facebook',
      'lastSeen': Timestamp.now(),
    },SetOptions(merge: true));
     
    }

  }








}