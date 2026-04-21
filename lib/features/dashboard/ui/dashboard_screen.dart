import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8EAF6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(LucideIcons.layoutGrid, color: Color(0xFF2862FF), size: 20),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Xush kelibsiz, Alisher', style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                        const Text('Mening Hisobim', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: -0.3)),
                      ],
                    ),
                    const Spacer(),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, 4)),
                            ],
                          ),
                          child: const Icon(LucideIcons.bell, color: Colors.black, size: 20),
                        ),
                        Positioned(
                          top: -2,
                          right: -2,
                          child: Container(
                            width: 16,
                            height: 16,
                            decoration: const BoxDecoration(color: Color(0xFFE65100), shape: BoxShape.circle),
                            child: const Center(
                              child: Text('3', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Scrolling announcement ticker
              Container(
                color: const Color(0xFF2862FF).withValues(alpha: 0.08),
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(color: Color(0xFF2862FF), shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(
                          'Real-time tranzaksiyalar  •  Valyuta konvertatsiyasi  •  Investitsiya imkoniyatlari',
                          style: const TextStyle(fontSize: 12, color: Color(0xFF2862FF), fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              
              // Bank Cards Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Bank kartalari', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: -0.3)),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(LucideIcons.plus, size: 14, color: Color(0xFF2862FF)),
                      label: const Text("Qo'shish", style: TextStyle(color: Color(0xFF2862FF), fontWeight: FontWeight.w600, fontSize: 13)),
                      style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 175,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    _BankCard(
                      label: 'Joriy balans',
                      balance: '12,450,000 UZS',
                      cardNumber: '**** **** **** 4582',
                      owner: 'AZIZBEK TOHIROV',
                      gradient: const [Color(0xFF1565C0), Color(0xFF1E88E5)],
                    ),
                    const SizedBox(width: 16),
                    _BankCard(
                      label: 'Joriy balans',
                      balance: '850.00 USD',
                      cardNumber: '**** **** **** 1122',
                      owner: 'AZIZBEK',
                      gradient: const [Color(0xFF2E7D32), Color(0xFF43A047)],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Quick Actions
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _QuickAction(
                      icon: LucideIcons.arrowLeftRight,
                      label: "O'tkazmalar",
                      bgColor: const Color(0xFFF0F4FF),
                      iconColor: const Color(0xFF2862FF),
                      onTap: () {},
                    ),
                    _QuickAction(
                      icon: LucideIcons.creditCard,
                      label: "To'lov",
                      bgColor: const Color(0xFFF0FDF4),
                      iconColor: const Color(0xFF16A34A),
                      onTap: () => context.go('/payments'),
                    ),
                    _QuickAction(
                      icon: LucideIcons.history,
                      label: "Tarix",
                      bgColor: const Color(0xFFFFF7ED),
                      iconColor: const Color(0xFFE65100),
                      onTap: () {},
                    ),
                    _QuickAction(
                      icon: LucideIcons.moreHorizontal,
                      label: "Ko'proq",
                      bgColor: const Color(0xFFF5F5F5),
                      iconColor: Colors.grey.shade600,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Investment Portfolio
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Investitsiya portfeli', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: -0.3)),
                    TextButton(
                      onPressed: () => context.go('/portfolio'),
                      child: const Text('Tahlil', style: TextStyle(color: Color(0xFF2862FF), fontWeight: FontWeight.w600, fontSize: 13)),
                      style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 15, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Umumiy aktivlar', style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                                  const SizedBox(height: 4),
                                  const Text(r'$4,250.80', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      const Icon(LucideIcons.trendingUp, size: 14, color: Colors.green),
                                      const SizedBox(width: 4),
                                      const Text("+12.5% o'tgan oyga nisbatan", style: TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.w600)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            // Mini bar chart
                            SizedBox(
                              height: 60,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  _MiniBar(height: 0.4, color: Colors.grey.shade300),
                                  const SizedBox(width: 4),
                                  _MiniBar(height: 0.6, color: Colors.grey.shade300),
                                  const SizedBox(width: 4),
                                  _MiniBar(height: 0.5, color: Colors.grey.shade300),
                                  const SizedBox(width: 4),
                                  _MiniBar(height: 0.8, color: const Color(0xFF2862FF)),
                                  const SizedBox(width: 4),
                                  _MiniBar(height: 1.0, color: const Color(0xFF2862FF)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1, color: Color(0xFFF5F5F5)),
                      _InvestItem(
                        icon: LucideIcons.bitcoin,
                        iconColor: Colors.orange,
                        title: 'Kriptovalyuta',
                        subtitle: 'BTC, ETH',
                        amount: r'$1,240.00',
                        change: '+5.2%',
                        isPositive: true,
                      ),
                      const Divider(height: 1, indent: 60, color: Color(0xFFF5F5F5)),
                      _InvestItem(
                        icon: LucideIcons.trendingUp,
                        iconColor: const Color(0xFF2862FF),
                        title: 'Aksiyalar',
                        subtitle: 'Apple, Tesla',
                        amount: r'$2,450.50',
                        change: '+8.4%',
                        isPositive: true,
                      ),
                      const Divider(height: 1, indent: 60, color: Color(0xFFF5F5F5)),
                      _InvestItem(
                        icon: LucideIcons.gem,
                        iconColor: Colors.amber.shade700,
                        title: 'Oltin',
                        subtitle: 'MyGold xizmati',
                        amount: r'$560.30',
                        change: '-1.2%',
                        isPositive: false,
                      ),
                      const SizedBox(height: 4),
                      const Divider(height: 1, color: Color(0xFFF5F5F5)),
                      TextButton(
                        onPressed: () => context.go('/portfolio'),
                        child: const Text("To'liq portfelni ko'rish", style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600, fontSize: 14)),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // Credit and Loans
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const Text('Kredit va qarzlar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: -0.3)),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: _CreditCard(
                        tag: 'AKTIV',
                        tagColor: const Color(0xFF16A34A),
                        icon: LucideIcons.landmark,
                        iconColor: const Color(0xFFE65100),
                        type: 'Mikroqarz',
                        amount: '2.5 mln UZS',
                        detail: "To'lov muddati: 15-Okt",
                        progress: 0.6,
                        progressColor: const Color(0xFFE65100),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _CreditCard(
                        tag: null,
                        tagColor: Colors.transparent,
                        icon: LucideIcons.creditCard,
                        iconColor: const Color(0xFF2862FF),
                        type: 'Kredit limiti',
                        amount: '10 mln UZS',
                        detail: 'Mavjud limit',
                        progress: 0.3,
                        progressColor: const Color(0xFF2862FF),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class _BankCard extends StatelessWidget {
  final String label;
  final String balance;
  final String cardNumber;
  final String owner;
  final List<Color> gradient;

  const _BankCard({
    required this.label,
    required this.balance,
    required this.cardNumber,
    required this.owner,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.72,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: gradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: gradient.first.withValues(alpha: 0.4), blurRadius: 16, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 12)),
              Icon(LucideIcons.eye, color: Colors.white.withValues(alpha: 0.75), size: 16),
            ],
          ),
          const SizedBox(height: 6),
          Text(balance, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
          const Spacer(),
          Text(cardNumber, style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 12, letterSpacing: 1)),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('EGASI: $owner', style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.credit_card, color: Colors.white, size: 16),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color bgColor;
  final Color iconColor;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.bgColor,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(18)),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.black87)),
        ],
      ),
    );
  }
}

class _MiniBar extends StatelessWidget {
  final double height;
  final Color color;

  const _MiniBar({required this.height, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 60 * height,
      decoration: BoxDecoration(color: color, borderRadius: const BorderRadius.vertical(top: Radius.circular(4))),
    );
  }
}

class _InvestItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String amount;
  final String change;
  final bool isPositive;

  const _InvestItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.change,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: iconColor.withValues(alpha: 0.12), shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                Text(subtitle, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              Text(
                change,
                style: TextStyle(
                  color: isPositive ? Colors.green : Colors.red,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CreditCard extends StatelessWidget {
  final String? tag;
  final Color tagColor;
  final IconData icon;
  final Color iconColor;
  final String type;
  final String amount;
  final String detail;
  final double progress;
  final Color progressColor;

  const _CreditCard({
    required this.tag,
    required this.tagColor,
    required this.icon,
    required this.iconColor,
    required this.type,
    required this.amount,
    required this.detail,
    required this.progress,
    required this.progressColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 15, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: iconColor.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, color: iconColor, size: 18),
              ),
              const Spacer(),
              if (tag != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: tagColor.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
                  child: Text(tag!, style: TextStyle(color: tagColor, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(type, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
          const SizedBox(height: 4),
          Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: -0.3)),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey.shade100,
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
              minHeight: 5,
            ),
          ),
          const SizedBox(height: 8),
          Text(detail, style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
        ],
      ),
    );
  }
}
