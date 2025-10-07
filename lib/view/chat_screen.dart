import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatScreen extends ConsumerWidget {
  Widget build(BuildContext conext, WidgetRef ref) {
    return Scaffold(appBar: AppBar(title: Text('Messages')));
  }
}
