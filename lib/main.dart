
import 'package:flutter/material.dart';

void main() {
  runApp(const MohamdAI());
}

class MohamdAI extends StatelessWidget {
  const MohamdAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MOHAMD AI',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF080E1C),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF238BFF),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF080E1C),
        title: const Text(
          'MOHAMD AI',
          style: TextStyle(
            color: Color(0xFF238BFF),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 30),
            const Icon(
              Icons.auto_awesome,
              size: 75,
              color: Color(0xFF238BFF),
            ),
            const SizedBox(height: 15),
            const Text(
              'دنیای خلاقیت با هوش مصنوعی',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 35),
            _buildButton(
              context,
              'ساخت تصویر با هوش مصنوعی',
              Icons.image,
              'image',
            ),
            const SizedBox(height: 18),
            _buildButton(
              context,
              'ساخت ویدیو با هوش مصنوعی',
              Icons.video_library,
              'video',
            ),
            const Spacer(),
            const Text(
              'Powered by MOHAMD AI',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white54),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(
    BuildContext context,
    String title,
    IconData icon,
    String type,
  ) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF12243B),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.all(22),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => GeneratorPage(type: type),
          ),
        );
      },
      icon: Icon(icon, color: const Color(0xFF238BFF)),
      label: Text(title),
    );
  }
}

class GeneratorPage extends StatelessWidget {
  final String type;

  const GeneratorPage({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final isImage = type == 'image';

    return Scaffold(
      appBar: AppBar(
        title: Text(isImage ? 'ساخت تصویر' : 'ساخت ویدیو'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),
            Icon(
              isImage ? Icons.image : Icons.movie,
              size: 65,
              color: const Color(0xFF238BFF),
            ),
            const SizedBox(height: 20),
            Text(
              isImage
                  ? 'توضیح تصویر مورد نظرت را بنویس'
                  : 'توضیح ویدیوی مورد نظرت را بنویس',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 19),
            ),
            const SizedBox(height: 25),
            TextField(
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'اینجا بنویس...',
                filled: true,
                fillColor: const Color(0xFF12243B),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'اتصال به موتور هوش مصنوعی در مرحله بعد فعال می‌شود.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }
}
