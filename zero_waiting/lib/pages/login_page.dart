import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final idController = TextEditingController(text: 'hyundai.user@company.com');
  final pwController = TextEditingController(text: 'zerowaiting1234');
  bool autoLogin = true;
  bool obscure = true;

  OutlineInputBorder _inputBorder({bool focused = false, ColorScheme? cs}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color: focused ? (cs?.primary ?? Colors.black) : Colors.transparent,
        width: focused ? 1.2 : 0.8,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final hintBg = Colors.grey.shade100;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              // A. 타이틀(현대 앱 톤: 굵은 타이포 + 넓은 여백)
              const Text(
                'ZERO\nWAITING',
                style: TextStyle(
                  fontSize: 48,
                  height: .95,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 36),

              // B. 아이디
              DecoratedBox(
                decoration: BoxDecoration(
                  color: hintBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TextField(
                  controller: idController,
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(fontSize: 16),
                  decoration: InputDecoration(
                    hintText: '아이디',
                    prefixIcon: const Icon(Icons.mail_outlined),
                    border: _inputBorder(),
                    enabledBorder: _inputBorder(),
                    focusedBorder: _inputBorder(focused: true, cs: cs),
                    filled: true,
                    fillColor: hintBg,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // C. 비밀번호
              DecoratedBox(
                decoration: BoxDecoration(
                  color: hintBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TextField(
                  controller: pwController,
                  obscureText: obscure,
                  style: const TextStyle(fontSize: 16),
                  decoration: InputDecoration(
                    hintText: '비밀번호',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      onPressed: () => setState(() => obscure = !obscure),
                      icon: Icon(
                        obscure ? Icons.visibility_off : Icons.visibility,
                      ),
                    ),
                    border: _inputBorder(),
                    enabledBorder: _inputBorder(),
                    focusedBorder: _inputBorder(focused: true, cs: cs),
                    filled: true,
                    fillColor: hintBg,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // D/E/F. 옵션 + 보조 링크 (동작은 더미)
              Row(
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: autoLogin,
                      onChanged: (v) => setState(() => autoLogin = v ?? false),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      side: const BorderSide(width: 1.5),
                      checkColor: Colors.white,
                      activeColor: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text('자동 로그인', style: TextStyle(fontSize: 15)),
                  const Spacer(),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.black87,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      textStyle: const TextStyle(fontSize: 14),
                    ),
                    child: const Text('아이디 찾기'),
                  ),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.black87,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      textStyle: const TextStyle(fontSize: 14),
                    ),
                    child: const Text('비밀번호 찾기'),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // G. 로그인 버튼 → 홈으로 전환
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed:
                      () => Navigator.pushReplacementNamed(context, '/home'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    elevation: 0,
                  ),
                  child: const Text('로그인', style: TextStyle(fontSize: 18)),
                ),
              ),
              const SizedBox(height: 16),

              // H. 회원가입 링크 → /signup (더미)
              InkWell(
                onTap: () => Navigator.pushNamed(context, '/signup'),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '비회원이신가요? 회원가입하러 가기',
                        style: TextStyle(fontSize: 14, color: Colors.black87),
                      ),
                      SizedBox(width: 6),
                      Icon(
                        Icons.chevron_right,
                        size: 20,
                        color: Colors.black87,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
