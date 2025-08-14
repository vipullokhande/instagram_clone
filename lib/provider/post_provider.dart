import 'package:flutter/cupertino.dart';
import 'package:instagram_clone/models/post_model.dart';
import 'package:instagram_clone/resources/firestore_methods.dart';

class PostProvider with ChangeNotifier {
  Post? _post;
  Post get getPost => _post!;
  final FirestoreMethods _firestoreMethods = FirestoreMethods();
  Future<void> refreshPosts() async {
    Post post = await _firestoreMethods.getPostDetails();
    _post = post;
    notifyListeners();
  }
}
