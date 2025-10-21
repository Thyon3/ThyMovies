import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/core/constants/api_constants.dart';
import 'package:http/http.dart' as http;
import 'package:responsive_online_shopping_uil/core/utils/utils.dart';

class ProfileEditServices {
  final utills = locator<Utils>();

  // update profile

  Future<Map<String, dynamic>> updateProfile({
    required BuildContext context,
    required String name,
    required File image,
  }) async {
    final token = ApiConstants.token;
    final baseUrl = ApiConstants.profileBaseUrl;
    final uri = Uri.parse('$baseUrl/updateProfile');

    // prepare multipart request
    var request = http.MultipartRequest('POST', uri);
    // add headers
    request.headers.addAll({
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    });
    request.fields['name'] = name;
    // add image file
    final mimeType = lookupMimeType(image.path) ?? 'image/jpeg';
    final imageStream = http.ByteStream(image.openRead());
    final imageLength = await image.length();

    var multipartFile = http.MultipartFile(
      'image',
      imageStream,
      imageLength,
      filename: basename(image.path),
      contentType: MediaType.parse(mimeType),
    );
    request.files.add(multipartFile);

    final response = await http.Response.fromStream(await request.send());

    dynamic decoded;
    try {
      decoded = jsonDecode(response.body);
    } catch (error) {
      throw Exception('Invalid json $error');
    }
    utills.httpErorHandler(
      context: context,
      httpResponse: response,
      onSuccess: () {
        Fluttertoast.showToast(
          msg: "Profile updated successfully!",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM, // TOP, CENTER
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        context.pop();
      },
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      if (decoded is Map<String, String>) {
        return decoded;
      }
      return {};
    } else {
      // Non-success status - try to extract message
      String message;
      if (decoded is Map && decoded['message'] != null) {
        message = decoded['message'].toString();
      } else {
        message = response.body;
      }
      throw Exception(
        'Failed to Upload post (${response.statusCode}): $message',
      );
    }
  }

  // get Your profile
  Future<Map<String, dynamic>> getYourProfile() async {
    final baseUrl = ApiConstants.profileBaseUrl;
    final token = ApiConstants.token;
    final headers = <String, String>{'Content-Type': 'application/json'};

    if (token != null && token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }
    final uri = Uri.parse('$baseUrl/');
    final response = await http.get(uri, headers: headers);

    dynamic decoded;

    try {
      decoded = jsonDecode(response.body);
    } catch (error) {
      throw Exception('Invalid json from the sever');
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }

      return {};
    } else {
      // Non-success status - try to extract message
      String message;
      if (decoded is Map && decoded['message'] != null) {
        message = decoded['message'].toString();
      } else {
        message = response.body;
      }
      throw Exception('Failed to the book (${response.statusCode}): $message');
    }
  }
}
