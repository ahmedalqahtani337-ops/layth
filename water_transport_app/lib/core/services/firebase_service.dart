import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<void> initializeFirebase() async {
    await Firebase.initializeApp();
  }

  // Auth methods
  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<UserCredential> signInWithEmailAndPassword(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<UserCredential> createUserWithEmailAndPassword(String email, String password) async {
    return await _auth.createUserWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Firestore methods
  CollectionReference get governoratesCollection => _firestore.collection('governorates');

  CollectionReference get directoratesCollection => _firestore.collection('directorates');

  CollectionReference get hospitalsCollection => _firestore.collection('hospitals');

  CollectionReference get driversCollection => _firestore.collection('drivers');

  CollectionReference get deliveriesCollection => _firestore.collection('deliveries');

  // Storage methods
  Reference get storageRoot => _storage.ref();

  Future<String> uploadFile(String path, Uint8List data) async {
    final ref = storageRoot.child(path);
    await ref.putData(data);
    return await ref.getDownloadURL();
  }
}
