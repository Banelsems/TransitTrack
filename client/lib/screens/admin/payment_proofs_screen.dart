import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class PaymentProofsScreen extends StatelessWidget {
  const PaymentProofsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1121),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Payments',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.white),
            ),
            Text(
              'Pending Manual Validation',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          ],
        ),
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF1E3A8A),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '12 Pending',
              style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search tenants or amounts...',
                hintStyle: TextStyle(color: Colors.grey[600]),
                prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                filled: true,
                fillColor: const Color(0xFF161E32),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildPaymentCard(
                  company: 'Metro Logistics Ltd.',
                  ref: 'REF: #TRK-99021',
                  amount: '\$12,400.00',
                  plan: 'Enterprise Annual',
                  submittedTime: 'Submitted Today at 09:12 AM',
                  imageColor: const Color(0xFFD1FAE5), // Light green mock image
                  logo: Icons.business,
                  logoColor: const Color(0xFF10B981),
                ),
                _buildPaymentCard(
                  company: 'Swift Transit Co.',
                  ref: 'REF: #TRK-98844',
                  amount: '\$2,150.00',
                  plan: 'Business Monthly',
                  submittedTime: 'Submitted Yesterday at 04:45 PM',
                  isPdf: true,
                  fileName: 'transfer_receipt_sept.pdf',
                  fileSize: '1.2 MB',
                  logo: Icons.layers,
                  logoColor: const Color(0xFF14B8A6),
                ),
                _buildPaymentCard(
                  company: 'Nordic Infra Group',
                  ref: 'REF: #TRK-98711',
                  amount: '\$45,000.00',
                  plan: 'Custom Tier (3yr)',
                  submittedTime: 'Submitted 2 days ago',
                  isHighPriority: true,
                  imageColor: Colors.grey[400]!,
                  logo: Icons.apartment,
                  logoColor: const Color(0xFF84CC16),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentCard({
    required String company,
    required String ref,
    required String amount,
    required String plan,
    required String submittedTime,
    Color? imageColor,
    bool isPdf = false,
    String? fileName,
    String? fileSize,
    bool isHighPriority = false,
    required IconData logo,
    required Color logoColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: logoColor.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(logo, color: logoColor, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        company,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      Text(
                        ref,
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 10),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    amount,
                    style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    plan,
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Proof of Payment', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              if (isHighPriority)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFB45309).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text('HIGH PRIORITY', style: TextStyle(color: Color(0xFFF59E0B), fontSize: 8, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          const SizedBox(height: 8),

          // Image/File Preview Area
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF1F2937),
              borderRadius: BorderRadius.circular(12),
              image: (!isPdf && imageColor != null) ? DecorationImage(
                image: const NetworkImage('https://cdn.dribbble.com/users/1355613/screenshots/15443224/media/4c0c441584c0228723c347712395d36c.jpg?resize=1000x750&vertical=center'), // Placeholder receipt
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(Colors.black.withValues(alpha: 0.2), BlendMode.darken),
              ) : null,
            ),
            child: isPdf
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.picture_as_pdf, size: 40, color: AppColors.primary),
                      const SizedBox(height: 8),
                      Text(fileName!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text(fileSize!, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                )
              : Stack(
                  children: [
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.open_in_full, color: Colors.white, size: 16),
                      ),
                    ),
                  ],
                ),
          ),

          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
              const SizedBox(width: 4),
              Text(submittedTime, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFEF4444),
                    side: const BorderSide(color: Color.fromARGB(75, 239, 68, 68)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Reject'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.check, size: 16),
                  label: const Text('Confirm'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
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
