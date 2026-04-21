import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

class PinCodeScreen extends StatefulWidget {
  const PinCodeScreen({super.key});

  @override
  State<PinCodeScreen> createState() => _PinCodeScreenState();
}

class _PinCodeScreenState extends State<PinCodeScreen> {
  String _pin = '';
  int _seconds = 54;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        setState(() => _seconds--);
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _onKeyTap(String key) {
    if (_pin.length < 4) {
      setState(() => _pin += key);
      if (_pin.length == 4) {
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) context.go('/home');
        });
      }
    }
  }

  void _onBackspace() {
    if (_pin.isNotEmpty) {
      setState(() => _pin = _pin.substring(0, _pin.length - 1));
    }
  }

  String get _timerText {
    final min = _seconds ~/ 60;
    final sec = _seconds % 60;
    return '(${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')})';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F7FA),
        leading: IconButton(
          icon: const Icon(LucideIcons.chevronLeft, size: 24),
          onPressed: () => context.pop(),
        ),
        title: const Text('Xavfsizlik va Tasdiqlash', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // Fingerprint icon with glow
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2862FF).withValues(alpha: 0.06),
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  width: 75,
                  height: 75,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2862FF).withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  width: 58,
                  height: 58,
                  decoration: const BoxDecoration(
                    color: Color(0xFF2862FF),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(LucideIcons.fingerprint, color: Colors.white, size: 28),
                ),
              ],
            ),
            const SizedBox(height: 28),

            const Text(
              'Biometrik autentifikatsiya',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, letterSpacing: -0.5),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48),
              child: Text(
                'Iltimos, shaxsingizni tasdiqlash uchun barmoq izidan yoki Face ID-dan foydalaning.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 13, height: 1.6),
              ),
            ),

            const Spacer(),

            // Divider
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(),
            ),
            const SizedBox(height: 20),

            const Text('Yoki kodni kiriting', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Colors.black54)),
            const SizedBox(height: 24),

            // PIN dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                final filled = index < _pin.length;
                final isActive = index == _pin.length;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: filled
                          ? const Color(0xFF2862FF)
                          : isActive
                              ? const Color(0xFF2862FF).withValues(alpha: 0.4)
                              : Colors.transparent,
                      width: filled ? 2 : 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Center(
                    child: filled
                        ? Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(color: Color(0xFF2862FF), shape: BoxShape.circle),
                          )
                        : index == 0 && _pin.isEmpty
                            ? Text(
                                index < _pin.length ? '' : (index == 0 ? '5' : ''),
                                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2862FF)),
                              )
                            : null,
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),

            // Resend timer
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Kod kelmadimi?  ', style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
                GestureDetector(
                  onTap: _seconds == 0
                      ? () {
                          setState(() => _seconds = 54);
                          _startTimer();
                        }
                      : null,
                  child: Text(
                    'Qayta yuborish',
                    style: TextStyle(
                      color: _seconds == 0 ? const Color(0xFF2862FF) : const Color(0xFF2862FF),
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
                Text('  $_timerText', style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
              ],
            ),

            const Spacer(),

            // Keypad
            _buildKeypad(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildKeypad() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _KeyButton(label: '1', onTap: () => _onKeyTap('1')),
              _KeyButton(label: '2', onTap: () => _onKeyTap('2')),
              _KeyButton(label: '3', onTap: () => _onKeyTap('3')),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _KeyButton(label: '4', onTap: () => _onKeyTap('4')),
              _KeyButton(label: '5', onTap: () => _onKeyTap('5')),
              _KeyButton(label: '6', onTap: () => _onKeyTap('6')),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _KeyButton(label: '7', onTap: () => _onKeyTap('7')),
              _KeyButton(label: '8', onTap: () => _onKeyTap('8')),
              _KeyButton(label: '9', onTap: () => _onKeyTap('9')),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(width: 72, height: 72),
              _KeyButton(label: '0', onTap: () => _onKeyTap('0')),
              _KeyButton(icon: LucideIcons.delete, onTap: _onBackspace),
            ],
          ),
        ],
      ),
    );
  }
}

class _KeyButton extends StatelessWidget {
  final String? label;
  final IconData? icon;
  final VoidCallback onTap;

  const _KeyButton({this.label, this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: SizedBox(
        width: 72,
        height: 72,
        child: Center(
          child: label != null
              ? Text(label!, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w500, color: Colors.black87))
              : Icon(icon, size: 24, color: Colors.black87),
        ),
      ),
    );
  }
}
