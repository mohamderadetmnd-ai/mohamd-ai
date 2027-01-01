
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
        primaryColor: const Color(0xFF238BFF),
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final phoneController = TextEditingController();
  String countryCode = '+98';

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [
                const Icon(
                  Icons.auto_awesome,
                  size: 85,
                  color: Color(0xFF238BFF),
                ),
                const SizedBox(height: 20),
                const Text(
                  'MOHAMD AI',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'هوش مصنوعی برای همه جهان',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 45),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'ورود با شماره موبایل',
                    style: TextStyle(fontSize: 19),
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF12243B),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: DropdownButton<String>(
                        value: countryCode,
                        dropdownColor: const Color(0xFF12243B),
                        underline: const SizedBox(),
                        items: const [
                          DropdownMenuItem(
                            value: '+98',
                            child: Text('+98 ایران'),
                          ),
                          DropdownMenuItem(
                            value: '+994',
                            child: Text('+994 آذربایجان'),
                          ),
                          DropdownMenuItem(
                            value: '+90',
                            child: Text('+90 ترکیه'),
                          ),
                          DropdownMenuItem(
                            value: '+1',
                            child: Text('+1 آمریکا'),
                          ),
                          DropdownMenuItem(
                            value: '+44',
                            child: Text('+44 انگلیس'),
                          ),
                          DropdownMenuItem(
                            value: '+49',
                            child: Text('+49 آلمان'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => countryCode = value);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          hintText: 'شماره موبایل',
                          filled: true,
                          fillColor: const Color(0xFF12243B),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF238BFF),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      if (phoneController.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('شماره موبایل را وارد کنید'),
                          ),
                        );
                        return;
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'اتصال پیامک در مرحله بعد فعال می‌شود',
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'دریافت کد تأیید',
                      style: TextStyle(fontSize: 17),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  'MOHAMD AI • نسخه جهانی',
                  style: TextStyle(color: Colors.white38),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
