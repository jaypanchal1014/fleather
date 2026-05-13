# Flutter Rich Editor

A lightweight and customizable Flutter rich text editor package with formatting toolbar, text styling, lists, headings, colors, and more.

---

# ✨ Features

- 🔠 Bold Text
- ✍️ Italic Text
- 📏 Underline Text
- 📰 Heading Support
- 🔍 Dynamic Font Size
- ⚡ Optimized with `ValueNotifier`
- 📱 Responsive Editor UI
- 🧠 Reusable Controller Architecture

---
### demo


https://github.com/user-attachments/assets/0b88fc85-4b7e-4420-8c35-e31fa75f8d4b



# 📦 Installation

Add dependency in your `pubspec.yaml`:

```yaml
dependencies:
  flutter_fleather:
      path: ../
     
```

Then run:

```bash
flutter pub get
```

---

# 🚀 Import

```dart
import 'package:flutter_fleather/flutter_fleather.dart';

```

---

# 🛠 Basic Usage

```dart
final controller =
    Controller();
```

```dart
Column(
  children: [

    Toolbar(
      controller: controller,
    ),

    Expanded(
      child: Editor(
        controller: controller,
      ),
    ),
  ],
)
```

---

# 📱 Full Example

```dart
import 'package:flutter/material.dart';
import 'package:flutter_fleather/flutter_fleather.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: const DemoPage(),
    );
  }
}

class DemoPage extends StatefulWidget {
  const DemoPage({super.key});

  @override
  State<DemoPage> createState() =>
      _DemoPageState();
}

class _DemoPageState
    extends State<DemoPage> {

  final controller =
      Controller();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Flutter Rich Editor',
        ),
      ),

      body: Column(
        children: [

          /// TOOLBAR
          Toolbar(
            controller: controller,
          ),

          const Divider(height: 1),

          /// EDITOR
          Expanded(
            child: Editor(
              controller: controller,
            ),
          ),
        ],
      ),
    );
  }
}
```

---

# 🎨 Toolbar Features

| Feature | Description |
|---|---|
| Bold | Toggle bold text |
| Italic | Toggle italic text |
| Underline | Toggle underline |
| Heading | Large heading style |
| Font Size | Increase / decrease font size |
| Text Color | Change text color |
| Background Color | Highlight editor background |
| Bullet List | Auto bullet list support |
| Numbered List | Auto numbered list support |

---

# ⚡ Performance Optimized

Uses:
- `ValueNotifier`
- `ValueListenableBuilder`

to reduce unnecessary rebuilds and improve editor responsiveness.

---



# 📂 Package Structure

```text
lib/
 ├── flutter_fleather.dart
 └── src/
      ├── controller.dart
      ├── toolbar.dart
      └── editor.dart
```



# 📄 License

MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
