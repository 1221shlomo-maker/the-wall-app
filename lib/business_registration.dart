import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'ui_components.dart';

class SellerForm extends StatefulWidget {
  const SellerForm({super.key});

  @override
  State<SellerForm> createState() => _SellerFormState();
}

class _SellerFormState extends State<SellerForm> {
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _instaCtrl = TextEditingController();
  final _tagsCtrl = TextEditingController();

  final _cityCtrl = TextEditingController(text: 'Panama City');
  final _countryCtrl = TextEditingController(text: 'Panama');

  bool _isLoading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _instaCtrl.dispose();
    _tagsCtrl.dispose();
    _cityCtrl.dispose();
    _countryCtrl.dispose();
    super.dispose();
  }

  Future<void> _submitBusinessData() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      final cleanPhone = _phoneCtrl.text.replaceAll(RegExp(r'[^0-9]'), '');
      final rawInsta = _instaCtrl.text.trim();
      final finalInsta = rawInsta.isNotEmpty ? 'https://instagram.com/${rawInsta.replaceAll('@', '')}' : null;

      await Supabase.instance.client.from('sellers').insert({
        'business_name': _nameCtrl.text.trim(),
        'whatsapp_url': 'https://wa.me/$cleanPhone',
        'instagram_url': finalInsta,
        'search_tags': _tagsCtrl.text.trim().toLowerCase(),
        'city': _cityCtrl.text.trim(),
        'country': _countryCtrl.text.trim(),
        'is_premium': false,
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Welcome to THE WALL!'), backgroundColor: Color(0xFF25D366)),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('System Error: $e'), backgroundColor: Colors.redAccent),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GreenAppFrame(
      body: Scaffold(
        backgroundColor: const Color(0xFF001F3F),
        appBar: AppBar(
          title: const Text('JOIN DIRECTORY', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5, color: Colors.white)),
          backgroundColor: const Color(0xFF001220),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
            children: [
              const Text('Business Details', style: TextStyle(color: Color(0xFFD4AF37), fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
              const SizedBox(height: 16),
              _buildInputField(_nameCtrl, 'Official Business Name', Icons.storefront),
              const SizedBox(height: 30),
              const Text('Omnichannel Contacts', style: TextStyle(color: Color(0xFFD4AF37), fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
              const SizedBox(height: 16),
              _buildInputField(_phoneCtrl, 'WhatsApp Number (+507...)', Icons.chat_bubble_outline),
              _buildInputField(_instaCtrl, 'Instagram Handle (@)', Icons.camera_alt_outlined, isOptional: true),
              const SizedBox(height: 30),
              const Text('Geo-Synchronization', style: TextStyle(color: Color(0xFFD4AF37), fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildInputField(_cityCtrl, 'City', Icons.location_city)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildInputField(_countryCtrl, 'Country', Icons.public)),
                ],
              ),
              const SizedBox(height: 30),
              const Text('AI Categorization', style: TextStyle(color: Color(0xFFD4AF37), fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
              const SizedBox(height: 16),
              _buildInputField(_tagsCtrl, 'Tags (e.g., Pizza, Logistics, Export)', Icons.tag),
              const SizedBox(height: 50),
              _isLoading
                  ? const Center(child: CircularProgressIndicator(color: Color(0xFFD4AF37)))
                  : AnimatedPremiumButton(text: 'REGISTER BUSINESS NOW', onPressed: _submitBusinessData),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(TextEditingController controller, String hint, IconData icon, {bool isOptional = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        style: const TextStyle(color: Colors.white, fontSize: 16),
        decoration: InputDecoration(
          labelText: hint,
          labelStyle: const TextStyle(color: Colors.white54),
          prefixIcon: Icon(icon, color: const Color(0xFFD4AF37)),
          filled: true,
          fillColor: Colors.white.withOpacity(0.04),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.white.withOpacity(0.1))),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFD4AF37), width: 2)),
          errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.redAccent)),
        ),
        validator: (value) {
          if (!isOptional && (value == null || value.isEmpty)) {
            return 'This field is required for verification.';
          }
          return null;
        },
      ),
    );
  }
}
