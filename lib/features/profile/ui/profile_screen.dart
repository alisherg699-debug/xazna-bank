import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: const Color(0xFF1A1A2E),
            surfaceTintColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF2862FF), Color(0xFF1A1A6E)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      Stack(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                              color: Colors.white24,
                            ),
                            child: const Icon(LucideIcons.user, color: Colors.white, size: 40),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE65100),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 2),
                              ),
                              child: const Icon(LucideIcons.pencil, color: Colors.white, size: 12),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text('Azizbek Tohirov', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('+998 90 123 45 67', style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 13)),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(LucideIcons.settings, color: Colors.white, size: 22),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // Account Info
                  _SectionCard(
                    title: 'Hisob ma\'lumotlari',
                    children: [
                      _ProfileItem(icon: LucideIcons.user, label: 'Ism familiya', value: 'Azizbek Tohirov'),
                      _ProfileItem(icon: LucideIcons.phone, label: 'Telefon raqami', value: '+998 90 123 45 67'),
                      _ProfileItem(icon: LucideIcons.mail, label: 'Email', value: 'azizbek@gmail.com'),
                      _ProfileItem(icon: LucideIcons.mapPin, label: 'Manzil', value: 'Toshkent, O\'zbekiston'),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Security
                  _SectionCard(
                    title: 'Xavfsizlik',
                    children: [
                      _ProfileItem(icon: LucideIcons.lock, label: 'Parolni o\'zgartirish', value: '', hasArrow: true),
                      _ProfileItem(icon: LucideIcons.fingerprint, label: 'Biometrik kirish', value: '', hasArrow: true, hasToggle: true, toggleValue: true),
                      _ProfileItem(icon: LucideIcons.shield, label: 'Ikki bosqichli autentifikatsiya', value: '', hasArrow: true, hasToggle: true, toggleValue: false),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Notifications
                  _SectionCard(
                    title: 'Bildirishnomalar',
                    children: [
                      _ProfileItem(icon: LucideIcons.bell, label: 'Push-bildirishnomalar', value: '', hasToggle: true, toggleValue: true),
                      _ProfileItem(icon: LucideIcons.messageSquare, label: 'SMS-bildirishnomalar', value: '', hasToggle: true, toggleValue: true),
                      _ProfileItem(icon: LucideIcons.mail, label: 'Email-bildirishnomalar', value: '', hasToggle: true, toggleValue: false),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // App Settings
                  _SectionCard(
                    title: 'Ilova sozlamalari',
                    children: [
                      _ProfileItem(icon: LucideIcons.globe, label: 'Til', value: "O'zbekcha", hasArrow: true),
                      _ProfileItem(icon: LucideIcons.moon, label: 'Qorangi rejim', value: '', hasToggle: true, toggleValue: false),
                      _ProfileItem(icon: LucideIcons.helpCircle, label: 'Yordam markazi', value: '', hasArrow: true),
                      _ProfileItem(icon: LucideIcons.info, label: 'Ilova haqida', value: 'v1.0.0', hasArrow: true),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Logout Button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => context.go('/login'),
                      icon: const Icon(LucideIcons.logOut, size: 18, color: Colors.red),
                      label: const Text('Chiqish', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 54),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        side: const BorderSide(color: Colors.red, width: 1.5),
                        backgroundColor: Colors.red.withValues(alpha: 0.05),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SectionCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: -0.3)),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 15, offset: const Offset(0, 4)),
            ],
          ),
          child: Column(
            children: children.asMap().entries.map((e) {
              final isLast = e.key == children.length - 1;
              return Column(
                children: [
                  e.value,
                  if (!isLast)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Divider(height: 1, color: Colors.grey.shade100),
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool hasArrow;
  final bool hasToggle;
  final bool toggleValue;

  const _ProfileItem({
    required this.icon,
    required this.label,
    required this.value,
    this.hasArrow = false,
    this.hasToggle = false,
    this.toggleValue = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F7FA),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: const Color(0xFF2862FF)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
          ),
          if (value.isNotEmpty)
            Text(value, style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
          if (hasToggle)
            Switch(
              value: toggleValue,
              onChanged: (_) {},
              thumbColor: WidgetStateProperty.resolveWith((states) =>
                states.contains(WidgetState.selected) ? const Color(0xFFE65100) : null),
              trackColor: WidgetStateProperty.resolveWith((states) =>
                states.contains(WidgetState.selected) ? const Color(0xFFE65100).withValues(alpha: 0.3) : null),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            )
          else if (hasArrow)
            Icon(LucideIcons.chevronRight, size: 18, color: Colors.grey.shade400),
        ],
      ),
    );
  }
}
