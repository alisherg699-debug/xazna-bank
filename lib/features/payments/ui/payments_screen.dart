import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('To\'lovlar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: IconButton(onPressed: () {}, icon: const Icon(LucideIcons.bell, size: 20, color: Colors.black87)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Xizmatlarni qidirish',
                  hintStyle: TextStyle(color: Colors.grey.shade400, fontWeight: FontWeight.normal, fontSize: 14),
                  prefixIcon: Icon(LucideIcons.search, size: 20, color: Colors.grey.shade400),
                  fillColor: Colors.white,
                  filled: true,
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Saved Payments
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Saqlangan to\'lovlar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
                TextButton(
                  onPressed: () {},
                  child: const Text('Hammasi', style: TextStyle(color: Color(0xFFE65100), fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _SavedPaymentItem(icon: LucideIcons.smartphone, label: 'Mening\nraqamim', color: const Color(0xFFFFF3E0), iconColor: Colors.orange.shade800),
                  _SavedPaymentItem(icon: LucideIcons.wifi, label: 'Internet\nuyda', color: const Color(0xFFE3F2FD), iconColor: Colors.blue.shade800),
                  _SavedPaymentItem(icon: LucideIcons.zap, label: 'Elektr\nenergiya', color: const Color(0xFFFFFDE7), iconColor: Colors.amber.shade800),
                  _SavedPaymentItem(icon: LucideIcons.droplets, label: 'Suv\nto\'lovi', color: const Color(0xFFE0F7FA), iconColor: Colors.cyan.shade800),
                  _SavedPaymentItem(icon: LucideIcons.plus, label: 'Qo\'shish', color: Colors.grey.shade100, iconColor: Colors.grey.shade600, isDotted: true),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // All Services
            const Text('Barcha xizmatlar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.5,
              children: const [
                _ServiceCard(icon: LucideIcons.radio, label: 'Mobil aloqa', color: Colors.orange),
                _ServiceCard(icon: LucideIcons.home, label: 'Kommunal to\'lovlar', color: Colors.blue),
                _ServiceCard(icon: LucideIcons.globe, label: 'Internet xizmatlari', color: Colors.green),
                _ServiceCard(icon: LucideIcons.tv, label: 'Televideniye', color: Colors.purple),
                _ServiceCard(icon: LucideIcons.landmark, label: 'Davlat xizmatlari', color: Colors.red),
                _ServiceCard(icon: LucideIcons.heart, label: 'Xayriya', color: Colors.pink),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SavedPaymentItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color iconColor;
  final bool isDotted;

  const _SavedPaymentItem({required this.icon, required this.label, required this.color, required this.iconColor, this.isDotted = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 82,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(18),
              border: isDotted ? Border.all(color: Colors.grey.shade300, style: BorderStyle.solid) : null,
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, height: 1.3, fontWeight: FontWeight.w500, color: Colors.black87),
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _ServiceCard({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 12),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: -0.2)),
        ],
      ),
    );
  }
}
