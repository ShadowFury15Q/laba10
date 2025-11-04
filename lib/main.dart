import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

const _robot =
    'https://img.icons8.com/emoji/256/robot-emoji.png'; // іконка-робот

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const TextInputScreen(),
    );
  }
}

class TextInputScreen extends StatefulWidget {
  const TextInputScreen({super.key});
  @override
  State<TextInputScreen> createState() => _TextInputScreenState();
}

class _TextInputScreenState extends State<TextInputScreen> {
  final controller = TextEditingController();
  double fontSize = 16;

  Future<void> _openPreview() async {
    final result = await Navigator.push<String?>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            PreviewScreen(text: controller.text.trim(), fontSize: fontSize),
      ),
    );
    if (!mounted) return;

    // Повідомлення для не-OK сценаріїв
    final fallback = switch (result) {
      'cancel' => "Let's try something else.",
      _ => "Don't know what to say."
    };

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Message'),
        // Якщо OK — показуємо іконку робота + підпис "Cool!"
        content: (result == 'ok')
            ? Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            CircleAvatar(
              radius: 36,
              backgroundImage: NetworkImage(_robot),
              backgroundColor: Colors.transparent,
            ),
            SizedBox(height: 12),
            Text('Cool!'),
          ],
        )
            : Text(fallback),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Text previewer'),
        leading: const Padding(
          padding: EdgeInsets.all(8),
          child: CircleAvatar(
            backgroundImage: NetworkImage(_robot),
            backgroundColor: Colors.transparent,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    labelText: 'Text',
                    hintText: 'Enter some text',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                Text('Font size: ${fontSize.toStringAsFixed(0)}'),
                Slider(
                  min: 12,
                  max: 72,
                  divisions: 60,
                  value: fontSize,
                  onChanged: (v) => setState(() => fontSize = v),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.center,
                  child: FilledButton(
                    onPressed: _openPreview,
                    child: const Text('Preview'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PreviewScreen extends StatelessWidget {
  final String text;
  final double fontSize;
  const PreviewScreen({super.key, required this.text, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    final shown = text.isEmpty ? 'Demo' : text;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preview'),
        leading: const Padding(
          padding: EdgeInsets.all(8),
          child: CircleAvatar(
            backgroundImage: NetworkImage(_robot),
            backgroundColor: Colors.transparent,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                shown,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: fontSize),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 12,
                children: [
                  FilledButton(
                    onPressed: () => Navigator.pop(context, 'ok'),
                    child: const Text('OK'),
                  ),
                  OutlinedButton(
                    onPressed: () => Navigator.pop(context, 'cancel'),
                    child: const Text('Cancel'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
