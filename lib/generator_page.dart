
import 'package:flutter/material.dart';

class GeneratorPage extends StatefulWidget {
  const GeneratorPage({super.key});

  @override
  State<GeneratorPage> createState() => _GeneratorPageState();
}

class _GeneratorPageState extends State<GeneratorPage> {
  final promptController = TextEditingController();

  String mode = 'image';
  bool loading = false;
  String result = '';

  @override
  void dispose() {
    promptController.dispose();
    super.dispose();
  }

  Future<void> generate() async {
    if (promptController.text.trim().isEmpty) {
      setState(() => result = 'ابتدا توضیحات را بنویس');
      return;
    }

    setState(() {
      loading = true;
      result = '';
    });

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      loading = false;
      result = mode == 'image'
          ? 'درخواست ساخت تصویر آماده است.'
          : 'درخواست ساخت ویدیو آماده است.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080E1C),
      appBar: AppBar(
        backgroundColor: const Color(0xFF080E1C),
        title: const Text('MOHAMD AI'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'AI CREATION STUDIO',
            style: TextStyle(
              color: Color(0xFF238BFF),
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'خلق کن، متفاوت باش!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 25),
          Row(
            children: [
              Expanded(
                child: modeButton('تصویر', Icons.image, 'image'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: modeButton('ویدیو', Icons.movie, 'video'),
              ),
            ],
          ),
          const SizedBox(height: 25),
          TextField(
            controller: promptController,
            maxLines: 5,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'ایده خود را اینجا بنویس...',
              hintStyle: const TextStyle(color: Colors.white54),
              filled: true,
              fillColor: const Color(0xFF12243B),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 55,
            child: ElevatedButton.icon(
              onPressed: loading ? null : generate,
              icon: const Icon(Icons.auto_awesome),
              label: Text(
                loading ? 'در حال آماده‌سازی...' : 'شروع ساخت',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF238BFF),
                foregroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 25),
          if (loading)
            const Center(child: CircularProgressIndicator()),
          if (result.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF12243B),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                result,
                style: const TextStyle(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }

  Widget modeButton(String title, IconData icon, String value) {
    final selected = mode == value;

    return ElevatedButton.icon(
      onPressed: () {
        setState(() {
          mode = value;
          result = '';
        });
      },
      icon: Icon(icon),
      label: Text(title),
      style: ElevatedButton.styleFrom(
        backgroundColor: selected
            ? const Color(0xFF238BFF)
            : const Color(0xFF12243B),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.all(16),
      ),
    );
  }
}
