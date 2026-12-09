import 'package:causeascene/nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FullscreenImagePage extends StatefulWidget {
  final String image;

  const FullscreenImagePage(this.image, {Key? key}) : super(key: key);

  @override
  State<FullscreenImagePage> createState() => _FullscreenImagePageState();
}

class _FullscreenImagePageState extends State<FullscreenImagePage> {
  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_handleKeyEvent);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_handleKeyEvent);
    super.dispose();
  }

  bool _handleKeyEvent(KeyEvent event) {
    if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.escape) {
      Nav.finish(context);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    String image = widget.image;
    return Scaffold(
        appBar: AppBar(
          leading: const CloseButton(),
        ),
        body: Image.asset(
          image,
          width: double.infinity,
          height: double.infinity,
        ));
  }
}
