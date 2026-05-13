

import 'package:flutter/material.dart';
import 'package:flutter_fleather/flutter_fleather.dart';

class Toolbar extends StatefulWidget {
  final Controller controller;

  const Toolbar({super.key, required this.controller});

  @override
  State<Toolbar> createState() => _ToolbarState();
}

class _ToolbarState extends State<Toolbar> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,

      child: Row(
        children: [
          /// BOLD
          ValueListenableBuilder(
            valueListenable: widget.controller.isBold,

            builder: (_, value, __) {
              return IconButton(
                onPressed: () {
                  widget.controller.isBold.value = !value;
                },

                icon: Icon(
                  Icons.format_bold,

                  color: value ? Colors.blue : Colors.black,
                ),
              );
            },
          ),

          /// ITALIC
          ValueListenableBuilder(
            valueListenable: widget.controller.isItalic,

            builder: (_, value, __) {
              return IconButton(
                onPressed: () {
                  widget.controller.isItalic.value = !value;
                },

                icon: Icon(
                  Icons.format_italic,

                  color: value ? Colors.blue : Colors.black,
                ),
              );
            },
          ),

          /// UNDERLINE
          ValueListenableBuilder(
            valueListenable: widget.controller.isUnderline,

            builder: (_, value, __) {
              return IconButton(
                onPressed: () {
                  widget.controller.isUnderline.value = !value;
                },

                icon: Icon(
                  Icons.format_underline,

                  color: value ? Colors.blue : Colors.black,
                ),
              );
            },
          ),

          /// HEADING
          ValueListenableBuilder(
            valueListenable: widget.controller.isHeading,

            builder: (_, value, __) {
              return IconButton(
                onPressed: () {
                  widget.controller.isHeading.value = !value;
                },

                icon: Icon(
                  Icons.title,

                  color: value ? Colors.blue : Colors.black,
                ),
              );
            },
          ),

          /// FONT SIZE +
          IconButton(
            onPressed: () {
              widget.controller.fontSize.value += 2;
            },

            icon: const Icon(Icons.add),
          ),

          /// FONT SIZE -
          IconButton(
            onPressed: () {
              if (widget.controller.fontSize.value > 10) {
                widget.controller.fontSize.value -= 2;
              }
            },

            icon: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
