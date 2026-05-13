// rich_editor.dart

import 'package:flutter/material.dart';
import 'package:flutter_fleather/flutter_fleather.dart';


class Editor extends StatefulWidget {
  final Controller controller;

  const Editor({super.key, required this.controller});

  @override
  State<Editor> createState() => _EditorState();
}

class _EditorState extends State<Editor> {
  @override
  void initState() {
    super.initState();

    widget.controller.textController.addListener(_handleLists);
  }

  void _handleLists() {
    final text = widget.controller.textController.text;

    /// BULLET LIST
    if (widget.controller.isBulletList && text.endsWith('\n')) {
      widget.controller.textController.text += '• ';

      widget.controller.textController.selection = TextSelection.collapsed(
        offset: widget.controller.textController.text.length,
      );
    }

    /// NUMBER LIST
    if (widget.controller.isNumberedList && text.endsWith('\n')) {
      final number = widget.controller.currentNumber;

      widget.controller.textController.text += '$number. ';

      widget.controller.currentNumber++;

      widget.controller.textController.selection = TextSelection.collapsed(
        offset: widget.controller.textController.text.length,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: widget.controller.fontSize,

      builder: (_, __, ___) {
        return Container(
          color: widget.controller.backgroundColor.value,

          child: TextField(
            controller: widget.controller.textController,

            maxLines: null,

            style: TextStyle(
              fontWeight: widget.controller.isBold.value
                  ? FontWeight.bold
                  : FontWeight.normal,

              fontStyle: widget.controller.isItalic.value
                  ? FontStyle.italic
                  : FontStyle.normal,

              decoration: widget.controller.isUnderline.value
                  ? TextDecoration.underline
                  : TextDecoration.none,

              fontSize: widget.controller.isHeading.value
                  ? 32
                  : widget.controller.fontSize.value,

              color: widget.controller.textColor.value,
            ),

            decoration: const InputDecoration(
              hintText: 'Start typing...',

              border: InputBorder.none,

              contentPadding: EdgeInsets.all(20),
            ),
          ),
        );
      },
    );
  }
}
