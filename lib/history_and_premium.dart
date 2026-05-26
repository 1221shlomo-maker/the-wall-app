import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import 'ui_components.dart';

class ChatHistory extends StatefulWidget {
  const ChatHistory({super.key});

  @override
  State<ChatHistory> createState() => _ChatHistoryState();
}

class _ChatHistoryState extends State<ChatHistory> {
  List<dynamic> _historyRecords = [];

  @override
  void initState() {
    super.initState();
    _fetchHistoryData();
  }

  Future<void> _fetchHistoryData() async {
    final prefs = await SharedPreferences.getInstance();
    final rawData = prefs.getStringList('chat_history') ?? [];
    if (!mounted) return;
    setState(() {
      _historyRecords = rawData.map((e) => jsonDecode(e)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GreenAppFrame(
      body: Scaffold(
        backgroundColor: const Color(0xFF001F3F),
        appBar: AppBar(
          title: const Text('TRANSACTION HISTORY', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5, color: Colors.white)),
          backgroundColor: const Color(0xFF001220),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: _historyRecords.isEmpty
            ? const Center(child: Text('No communication history recorded yet.', style: TextStyle(color: Colors.white54)))
            : ListView.builder(
                physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                padding: const EdgeInsets.all(16),
                itemCount: _historyRecords.length,
                itemBuilder: (context, i) {
                  final record = _historyRecords[i];
                  return Card(
                    color: Colors.white.withOpacity(0.05),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      leading: const CircleAvatar(backgroundColor: Color(0xFF25D366), child: Icon(Icons.history, color: Colors.white)),
                      title: Text(record['business_name'] ?? 'Unknown', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      subtitle: const Text('Tap to resume conversation', style: TextStyle(color: Colors.white54, fontSize: 12)),
                      onTap: () => launchUrl(Uri.parse(record['whatsapp_url']), mode: LaunchMode.externalApplication),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class PremiumPackages extends StatelessWidget {
  const PremiumPackages({super.key});

  @override
  Widget build(BuildContext context) {
    return GreenAppFrame(
      body: Scaffold(
        backgroundColor: const Color(0xFF001F3F),
        appBar: AppBar(
          title: const Text('UPGRADE BUSINESS', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5, color: Colors.white)),
          backgroundColor: const Color(0xFF001220),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              'Scale your business with automated enterprise tools tailored for the Panamanian market.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 30),
            _buildSaaSCard(
              title: 'GOLD VERIFICATION',
              price: '\$9.99 / mo',
              description: 'Stand out from competitors. Get the verified gold badge and guarantee top-3 search placement in your local city.',
              features: ['Top Search Ranking', 'Gold Verification Badge', 'Unlimited Profile Views'],
              cardColor: const Color(0xFFD4AF37),
            ),
            _buildSaaSCard(
              title: 'SMART AI CHATBOT + YAPPY',
              price: '\$26.00 / mo',
              description: 'Put your business on autopilot. Our system answers clients 24/7, shows your visual catalog, and automatically collects Yappy payments while you sleep.',
              features: ['Automated Lead Qualification', 'Digital Catalog Integration', 'Direct Yappy Payment Routing', 'Waze/Location Auto-Responder'],
              cardColor: const Color(0xFF25D366),
              isPopular: true,
            ),
            _buildSaaSCard(
              title: 'GLOBAL CORRIDOR',
              price: 'Custom Pricing',
              description: 'Designed exclusively for heavy importers and exporters operating between the Colon Free Zone and mainland China.',
              features: ['Bilingual Auto-Translation', '+86 Gateway Optimization', 'Logistics API Integration'],
              cardColor: const Color(0xFFB8860B),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSaaSCard({
    required String title,
    required String price,
    required String description,
    required List<String> features,
    required Color cardColor,
    bool isPopular = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: isPopular ? cardColor : cardColor.withOpacity(0.3), width: isPopular ? 2 : 1),
        boxShadow: isPopular ? [BoxShadow(color: cardColor.withOpacity(0.15), blurRadius: 20, offset: const Offset(0, 10))] : [],
      ),
      child: Stack(
        children: [
          if (isPopular)
            Positioned(
              top: 0,
              right: 24,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(8), bottomRight: Radius.circular(8)),
                ),
                child: const Text('MOST POPULAR', style: TextStyle(color: Color(0xFF001F3F), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: cardColor, fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                const SizedBox(height: 10),
                Text(price, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Text(description, style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.5)),
                const SizedBox(height: 24),
                const Divider(color: Colors.white10),
                const SizedBox(height: 16),
                ...features.map(
                  (f) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, color: cardColor, size: 20),
                        const SizedBox(width: 12),
                        Expanded(child: Text(f, style: const TextStyle(color: Colors.white, fontSize: 14))),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                AnimatedPremiumButton(
                  text: 'UPGRADE NOW',
            onPressed: () => launchUrl(Uri.parse('https://wa.me/50760338116?text=Hello,%20I%20would%20like%20to%20upgrade%20my%20business%20profile')),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
