import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final List<Map<String, dynamic>> _customers = [
    {
      'initials': 'JD',
      'name': 'Julianne Devis',
      'email': 'julianne.d@corporate.com',
      'avatarColor': const Color(0xFFE9D5FF),
      'avatarText': const Color(0xFF6B21A8),
      'status': 'VERIFIED',
      'statusColor': const Color(0xFF10B981),
      'statusBg': const Color(0xFFD1FAE5),
      'isPremium': true,
      'login': '2 hours\nago',
    },
    {
      'initials': 'MK',
      'name': 'Marcus Kaine',
      'email': 'marcus.k@global.net',
      'avatarColor': const Color(0xFFCCFBF1),
      'avatarText': const Color(0xFF0F766E),
      'status': 'VERIFIED',
      'statusColor': const Color(0xFF10B981),
      'statusBg': const Color(0xFFD1FAE5),
      'isPremium': false,
      'login': '1 day\nago',
    },
    {
      'initials': 'SW',
      'name': 'Sophia Wells',
      'email': 'sophia@agency.co',
      'avatarColor': const Color(0xFFFCE7F3),
      'avatarText': const Color(0xFFBE185D),
      'status': 'FLAGGED',
      'statusColor': const Color(0xFFEF4444),
      'statusBg': const Color(0xFFFEE2E2),
      'isPremium': true,
      'login': '3 mins\nago',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        const SizedBox(height: 32),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 13,
              child: Column(
                children: [
                  _buildDirectory(),
                  const SizedBox(height: 24),
                  _buildFeedback(),
                ],
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 7,
              child: Column(
                children: [
                  _buildSystemHealth(),
                  const SizedBox(height: 24),
                  _buildMarketplaceTrends(),
                  const SizedBox(height: 24),
                  _buildQuickReports(),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'User Management & Insights',
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Centralized control for user profiles, operational feedback, and business intelligence.',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  color: Colors.blueGrey[500],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Row(
          children: [
            ElevatedButton.icon(
              onPressed: () {},
              icon: const SizedBox(
                width: 16,
                child: Icon(LucideIcons.downloadCloud, size: 16),
              ),
              label: Text(
                'Download PDF Report',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0D9488),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 18,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 0,
              ),
            ),
            const SizedBox(width: 16),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const SizedBox(
                width: 16,
                child: Icon(LucideIcons.fileSpreadsheet, size: 16),
              ),
              label: Text(
                'Export CSV',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4C1D95),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 18,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 0,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDirectory() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(32),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Active Customer Directory',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                Text(
                  'View All',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF4C1D95),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Text('USER DETAILS', style: _headerStyle()),
                ),
                Expanded(
                  flex: 2,
                  child: Text('ACCOUNT STATUS', style: _headerStyle()),
                ),
                Expanded(
                  flex: 2,
                  child: Text('SERVICE LEVEL', style: _headerStyle()),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'LAST LOGIN',
                    textAlign: TextAlign.right,
                    style: _headerStyle(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _customers.length,
            itemBuilder: (context, index) {
              final c = _customers[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 20,
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: c['avatarColor'],
                            child: Text(
                              c['initials'],
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                color: c['avatarText'],
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                c['name'],
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF1E293B),
                                ),
                              ),
                              Text(
                                c['email'],
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.blueGrey[400],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: c['statusBg'],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            c['status'],
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: c['statusColor'],
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Row(
                        children: [
                          if (c['isPremium'])
                            const Icon(
                              Icons.star,
                              color: Color(0xFF6D28D9),
                              size: 14,
                            ),
                          if (c['isPremium']) const SizedBox(width: 4),
                          Text(
                            c['isPremium'] ? 'Premium' : 'Standard',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: c['isPremium']
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                              color: c['isPremium']
                                  ? const Color(0xFF6D28D9)
                                  : Colors.blueGrey[400],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        c['login'],
                        textAlign: TextAlign.right,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  TextStyle _headerStyle() => GoogleFonts.poppins(
    fontSize: 10,
    fontWeight: FontWeight.bold,
    color: Colors.blueGrey[300],
    letterSpacing: 1.0,
  );

  Widget _buildFeedback() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10),
        ],
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recent Feedback & Complaints',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Prioritize responses based on service level.',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.blueGrey[500],
                    ),
                  ),
                ],
              ),
              Icon(LucideIcons.messageSquare, color: Colors.blueGrey[300]),
            ],
          ),
          const SizedBox(height: 32),
          _buildFeedbackCard(
            const Color(0xFFDC2626),
            const Color(0xFFFECACA),
            LucideIcons.alertCircle,
            'Booking Cancellation Issue',
            'URGENT',
            '"The vendor cancelled my service last minute and the refund hasn\'t reflected in my account yet. This is unacceptable for a premium member."',
            'FROM: SOPHIA WELLS  •  24M AGO',
          ),
          const SizedBox(height: 20),
          _buildFeedbackCard(
            const Color(0xFF0D9488),
            const Color(0xFF99F6E4),
            LucideIcons.smile,
            'Excellent Concierge Support',
            'COMPLIMENT',
            '"Huge shoutout to the support team for helping me reschedule my vendor application. The UI is fantastic and so intuitive."',
            'FROM: JULIANNE DEVIS  •  2H AGO',
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackCard(
    Color accent,
    Color avatarBg,
    IconData icon,
    String title,
    String badge,
    String quote,
    String footer,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 4, color: accent),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Stack(
                  children: [
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: accent.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          badge,
                          style: GoogleFonts.poppins(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: accent,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: avatarBg,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(icon, color: accent, size: 20),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF1E293B),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                quote,
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: const Color(0xFF475569),
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                footer,
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blueGrey[400],
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSystemHealth() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFF4C1D95),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4C1D95).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'System Health',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.indigo[100],
            ),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TOTAL USERS',
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo[200],
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '12.8k',
                    style: GoogleFonts.poppins(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.1,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '+14% MoM',
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF10B981),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildMiniBar(20, 0.2),
                      _buildMiniBar(28, 0.4),
                      _buildMiniBar(16, 0.3),
                      _buildMiniBar(36, 0.6),
                      _buildMiniBar(48, 1.0, color: const Color(0xFF10B981)),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          Divider(color: Colors.white.withOpacity(0.1)),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NEW VENDORS',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo[200],
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '142',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SLA SCORE',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo[200],
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '98.4%',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniBar(double h, double opacity, {Color? color}) {
    return Container(
      width: 12,
      height: h,
      margin: const EdgeInsets.only(left: 4),
      decoration: BoxDecoration(
        color: color ?? Colors.white.withOpacity(opacity),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(3),
          topRight: Radius.circular(3),
        ),
      ),
    );
  }

  Widget _buildMarketplaceTrends() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Marketplace Trends',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'TOP SERVICES',
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey[400],
                  letterSpacing: 1.0,
                ),
              ),
              Text(
                'Volume',
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF4C1D95),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildTrendBar(
            'Concierge Service',
            '64%',
            const Color(0xFF4C1D95),
            0.64,
            LucideIcons.briefcase,
          ),
          const SizedBox(height: 16),
          _buildTrendBar(
            'Premium Cleaning',
            '22%',
            const Color(0xFF0D9488),
            0.22,
            LucideIcons.brush,
          ),
          const SizedBox(height: 32),
          Text(
            'ELITE VENDORS',
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.blueGrey[400],
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 16),
          _buildEliteVendor(
            'Elite Hospitality Ltd.',
            '98% Positive Feedback',
            true,
          ),
          const SizedBox(height: 16),
          _buildEliteVendor(
            'TechFix Solutions',
            '92% Positive Feedback',
            false,
          ),
        ],
      ),
    );
  }

  Widget _buildTrendBar(
    String title,
    String val,
    Color c,
    double pct,
    IconData icon,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(icon, size: 14, color: Colors.blueGrey[700]),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const Spacer(),
            Text(
              val,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            Container(
              height: 6,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            FractionallySizedBox(
              widthFactor: pct,
              child: Container(
                height: 6,
                decoration: BoxDecoration(
                  color: c,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEliteVendor(String name, String sub, bool verified) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            LucideIcons.pocket,
            color: Colors.white54,
            size: 18,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
              Text(
                sub,
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  color: Colors.blueGrey[400],
                ),
              ),
            ],
          ),
        ),
        if (verified)
          const Icon(
            LucideIcons.checkCircle2,
            color: Color(0xFF4C1D95),
            size: 16,
          ),
      ],
    );
  }

  Widget _buildQuickReports() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Reports',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        LucideIcons.fileText,
                        color: Color(0xFF6D28D9),
                        size: 24,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'TAX SUMMARY',
                        style: GoogleFonts.poppins(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        LucideIcons.shieldCheck,
                        color: Color(0xFF0D9488),
                        size: 24,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'VENDOR AUDIT',
                        style: GoogleFonts.poppins(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
