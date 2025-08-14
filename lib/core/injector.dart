import 'package:flutter/material.dart';
import 'package:instagram_clone/provider/post_provider.dart';
import 'package:instagram_clone/provider/user_provider.dart';
import 'package:instagram_clone/resources/dark_mode.dart';
import 'package:provider/provider.dart';

class Injector {
  static void inject(BuildContext context) async {
    Provider.of<DarkMode>(context);
    Provider.of<UserProvider>(context);
    Provider.of<PostProvider>(context);
  }
}
