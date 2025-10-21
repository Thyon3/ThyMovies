import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';

class Utils {
  void showSanckBar(BuildContext context, String content) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(content),
        behavior:
            SnackBarBehavior
                .floating, // makes it float instead of sticking to bottom
        margin: EdgeInsets.only(
          top: 20.0, // distance from top of screen
          left: 20.0,
          right: 20.0,
        ),
      ),
    );
  }

  void httpErorHandler({
    required BuildContext context,
    required http.Response httpResponse,
    required VoidCallback onSuccess,
  }) {
    switch (httpResponse.statusCode) {
      case 200:
        onSuccess();
        break;
      case 201:
        onSuccess();
        break;
      default:
        Fluttertoast.showToast(
          msg: jsonDecode(httpResponse.body)['message'],
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.TOP, // TOP, CENTER
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0,
        );
    }
  }
}
