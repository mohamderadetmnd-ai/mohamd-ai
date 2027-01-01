
import 'package:flutter/material.dart';

class GeneratorPage extends StatefulWidget {
  const GeneratorPage({super.key});

  @override
  State<GeneratorPage> createState() => _GeneratorPageState();
}

class _GeneratorPageState extends State<GeneratorPage> {
  final TextEditingController promptController =
      TextEditingController();

  String selectedMode = 'image';
  bool isLoading = false;

  @override
  void dispose() {
    promptController.dispose();
    super.dispose();
  }

  void generate() {
    if (promptController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('لطفاً توضیحات را وارد کن'),
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;

      setState(() => isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'بخش اتصال هوش مصنوعی در مرحله بعد فعال می‌شود.',
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080E1C),
      appBar: AppBar(
        backgroundColor: const Color(0xFF080E1C),
        title: const Text(
          'MOHAMD AI',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'AI CREATION STUDIO',
              style: TextStyle(
                color: Colors.blueAccent,
                fontSize: 13,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'چی بسازیم؟',
              style: TextStyle(
                color: Colors.white,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: modeButton(
                    'ساخت تصویر',
                    Icons.image,
                    'image',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: modeButton(
                    'ساخت ویدیو',
                    Icons.movie,
                    'video',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            const Text(
              'توضیح چیزی که می‌خواهی بسازی',
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: promptController,
              maxLines: 5,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'مثلاً یک ماشین اسپرت آبی در شهر آینده...',
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: const Color(0xFF12243B),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              height: 55,
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : generate,
                icon: Icon(
                  selectedMode == 'image'
                      ? Icons.auto_awesome
                      : Icons.play_circle,
                ),
                label: Text(
                  isLoading
                      ? 'در حال آماده‌سازی...'
                      : selectedMode == 'image'
                          ? 'ساخت تصویر'
                          : 'ساخت ویدیو',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF238BFF),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'ساخته‌های من',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF12243B),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Text(
                'هنوز چیزی نساخته‌ای.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget modeButton(String title, IconData icon, String mode) {
    final selected = selectedMode == mode;

    return ElevatedButton.icon(
      onPressed: () {
        setState(() => selectedMode = mode);
      },
      icon: Icon(icon),
      label: Text(title),
      style: ElevatedButton.styleFrom(
        backgroundColor: selected
            ? const Color(0xFF238BFF)
            : const Color(0xFF12243B),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
    );
  }
}
