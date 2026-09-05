import 'package:flutter/material.dart';

class GlobalWebhooksScreen extends StatelessWidget {
  const GlobalWebhooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Slate 900 (Dark Blue-ish)
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Global Webhooks', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.white)),
            Text('EXTERNAL INTEGRATIONS', style: TextStyle(fontSize: 12, color: Color(0xFF38BDF8))), // Light Blue
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF38BDF8).withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                const Text('status', style: TextStyle(color: Color(0xFF38BDF8), fontSize: 12)),
                const SizedBox(width: 8),
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFF38BDF8),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B), // Slate 800
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.wifi_tethering, color: Color(0xFF38BDF8)),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Webhook Engine', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        Text('Global outbound traffic', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ),
                  Switch(
                    value: true,
                    onChanged: (_) {},
                    activeThumbColor: Colors.white,
                    activeTrackColor: const Color(0xFF38BDF8),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('REGISTERED ENDPOINTS', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0C4A6E),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text('3 Active', style: TextStyle(color: Color(0xFF38BDF8), fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildEndpointCard(
              url: 'https://api.partner.com/v1/hooks',
              tags: ['PACKAGE.CREATED', 'TRIP.STARTED'],
              status: 'ACTIVE',
              isError: false,
            ),
            const SizedBox(height: 16),
            _buildEndpointCard(
              url: 'https://webhook.site/b92d-94...',
              tags: ['PAYMENT.FAILED'],
              status: 'FAILING',
              isError: true,
              errorMessage: 'Last error: 504 Gateway Timeout',
            ),
            const SizedBox(height: 16),
            _buildEndpointCard(
              url: 'https://analytics-proxy.io/ingest',
              tags: ['SYSTEM.LOG'],
              status: 'ACTIVE',
              isError: false,
            ),
            const SizedBox(height: 32),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0EA5E9), Color(0xFF38BDF8)],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF38BDF8).withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_circle, color: Colors.white, size: 20),
                  SizedBox(width: 8),
                  Text('CREATE NEW WEBHOOK', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('RECENT DELIVERIES', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
                Text('CLEAR LOG', style: TextStyle(color: Color(0xFF38BDF8), fontSize: 10, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
              ),
              child: Column(
                children: [
                  _buildLogItem('200', 'POST /v1/hooks', '2 minutes ago • package.created', true),
                  const Divider(color: Colors.white10, height: 32),
                  _buildLogItem('404', 'POST /b92d-94...', '12 minutes ago • payment.failed', false),
                  const Divider(color: Colors.white10, height: 32),
                  _buildLogItem('200', 'POST /ingest', '1 hour ago • system.log', true),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF0F172A),
        selectedItemColor: const Color(0xFF38BDF8),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        currentIndex: 1, // Hooks
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'FLEET'),
          BottomNavigationBarItem(icon: Icon(Icons.webhook), label: 'HOOKS'),
          BottomNavigationBarItem(icon: Icon(Icons.security), label: 'AUDIT'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'CONFIG'),
        ],
      ),
    );
  }

  Widget _buildEndpointCard({
    required String url,
    required List<String> tags,
    required String status,
    required bool isError,
    String? errorMessage,
  }) {
    final Color borderColor = isError ? const Color(0xFFEF4444).withValues(alpha: 0.3) : const Color(0xFF38BDF8).withValues(alpha: 0.1);
    final Color statusColor = isError ? const Color(0xFFEF4444) : const Color(0xFF22C55E);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(url, style: const TextStyle(color: Colors.white70, fontFamily: 'monospace', fontSize: 12)),
              if (isError)
                const Icon(Icons.warning_amber, color: Color(0xFFEF4444), size: 16)
              else
                const Icon(Icons.check_circle, color: Color(0xFF22C55E), size: 16),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: tags.map((tag) => Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isError ? const Color(0xFFEF4444).withValues(alpha: 0.1) : const Color(0xFF38BDF8).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: isError ? const Color(0xFFEF4444).withValues(alpha: 0.3) : const Color(0xFF38BDF8).withValues(alpha: 0.3),
                    ),
                  ),
                  child: Text(tag, style: TextStyle(color: isError ? const Color(0xFFEF4444) : const Color(0xFF38BDF8), fontSize: 8, fontWeight: FontWeight.bold)),
                ),).toList(),
              ),
              Text(status, style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
          if (errorMessage != null) ...[
            const SizedBox(height: 12),
            const Divider(color: Colors.white10),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(errorMessage, style: const TextStyle(color: Colors.grey, fontSize: 12, fontStyle: FontStyle.italic)),
                const Text('Fix 🔧', style: TextStyle(color: Color(0xFF38BDF8), fontWeight: FontWeight.bold, fontSize: 12)),
              ],
            ),
          ] else ...[
            const SizedBox(height: 12),
            const Divider(color: Colors.white10),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Secret: ••••••••ae32', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                const Text('Edit ›', style: TextStyle(color: Color(0xFF38BDF8), fontWeight: FontWeight.bold, fontSize: 12)),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLogItem(String code, String method, String time, bool isSuccess) {
    final Color codeColor = isSuccess ? const Color(0xFF22C55E) : const Color(0xFFEF4444);
    final Color codeBg = isSuccess ? const Color(0xFF22C55E).withValues(alpha: 0.1) : const Color(0xFFEF4444).withValues(alpha: 0.1);

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: codeBg,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(code, style: TextStyle(color: codeColor, fontWeight: FontWeight.bold, fontSize: 10)),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(method, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
              Text(time, style: const TextStyle(color: Colors.grey, fontSize: 10)),
            ],
          ),
        ),
        Icon(isSuccess ? Icons.refresh : Icons.history, color: Colors.grey, size: 16),
      ],
    );
  }
}
