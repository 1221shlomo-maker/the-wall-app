import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'ui_components.dart';

class GlobalSearch extends StatefulWidget {
  final String initialCategory;
  final String initialQuery;

  const GlobalSearch({super.key, this.initialCategory = '', this.initialQuery = ''});

  @override
  State<GlobalSearch> createState() => _GlobalSearchState();
}

class _GlobalSearchState extends State<GlobalSearch> {
  final ScrollController _categoryScrollController = ScrollController();
  List<dynamic> _results = [];
  String _selectedCat = '';
  String _searchQuery = '';
  bool _isSearching = false;

  final String _searchCountry = 'Panama';
  final String _searchCity = 'Panama City';

  bool get _isDesktopWeb =>
      kIsWeb ||
      defaultTargetPlatform == TargetPlatform.windows ||
      defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.linux;

  final List<Map<String, dynamic>> _categories = masterCategories;

  @override
  void initState() {
    super.initState();
    _selectedCat = widget.initialCategory;
    _searchQuery = widget.initialQuery;
    _performSearch(_searchQuery);
  }

  @override
  void dispose() {
    _categoryScrollController.dispose();
    super.dispose();
  }

  Future<void> _performSearch(String queryText) async {
    setState(() => _isSearching = true);
    try {
      var query = Supabase.instance.client
          .from('sellers')
          .select()
          .eq('country', _searchCountry)
          .eq('city', _searchCity);

      final normalizedQuery = queryText.trim();
      _searchQuery = normalizedQuery;
      final List<String> orFilters = [];

      if (normalizedQuery.isNotEmpty) {
        orFilters.add('business_name.ilike.%$normalizedQuery%');
        orFilters.add('search_tags.ilike.%$normalizedQuery%');
      }

      if (_selectedCat.isNotEmpty) {
        final catData = _categories.firstWhere((c) => c['name'] == _selectedCat);
        final List<String> tags = List<String>.from(catData['tags'] as List);
        orFilters.addAll(tags.map((t) => 'search_tags.ilike.%$t%'));
      }

      if (orFilters.isNotEmpty) {
        query = query.or(orFilters.join(','));
      }

      final response = await query.order('is_premium', ascending: false);
      if (mounted) {
        setState(() => _results = response);
      }
    } catch (e) {
      debugPrint('Core Search Error: $e');
    } finally {
      if (mounted) {
        setState(() => _isSearching = false);
      }
    }
  }

  Future<void> _handleOmnichannelLaunch(Map<String, dynamic> seller) async {
    try {
      final Uri waUri = Uri.parse(seller['whatsapp_url']);
      await launchUrl(waUri, mode: LaunchMode.externalApplication);

      if (seller['instagram_url'] != null && seller['instagram_url'].toString().isNotEmpty) {
        final Uri igUri = Uri.parse(seller['instagram_url']);
        await launchUrl(igUri, mode: LaunchMode.externalApplication);
      }

      final prefs = await SharedPreferences.getInstance();
      List<String> hist = prefs.getStringList('chat_history') ?? [];
      hist.insert(0, jsonEncode(seller));
      await prefs.setStringList('chat_history', hist.take(50).toList());
    } catch (e) {
      debugPrint('Launch Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return GreenAppFrame(
      body: Scaffold(
        backgroundColor: const Color(0xFF001F3F),
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('EXPLORE DIRECTORY', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5, fontSize: 18, color: Colors.white)),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.location_on, color: Color(0xFFD4AF37), size: 14),
                  const SizedBox(width: 4),
                  Text('$_searchCity, $_searchCountry', style: const TextStyle(fontSize: 12, color: Color(0xFFD4AF37), fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          backgroundColor: const Color(0xFF001220),
          elevation: 10,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: TextField(
                onChanged: (value) {
                  _searchQuery = value;
                  _performSearch(value);
                },
                style: const TextStyle(color: Colors.white, fontSize: 16),
                decoration: InputDecoration(
                  hintText: 'Search brands, services, or tags...',
                  hintStyle: const TextStyle(color: Colors.white38),
                  prefixIcon: const Icon(Icons.search, color: Color(0xFFD4AF37), size: 28),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.05),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFD4AF37), width: 2),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: _buildCategoryRail(context),
            ),
            Expanded(
              child: _isSearching
                  ? const Center(child: CircularProgressIndicator(color: Color(0xFFD4AF37)))
                  : _results.isEmpty
                      ? const Center(child: Text('No results found for this location.', style: TextStyle(color: Colors.white54)))
                      : ListView.builder(
                          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          itemCount: _results.length,
                          itemBuilder: (context, i) {
                            final data = _results[i];
                            final isPremium = data['is_premium'] ?? false;

                            return Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.03),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: isPremium ? const Color(0xFFD4AF37) : Colors.white.withOpacity(0.05),
                                  width: isPremium ? 2 : 1,
                                ),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(20),
                                title: Text(
                                  data['business_name'],
                                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                                ),
                                subtitle: Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    data['search_tags'] ?? 'General Business',
                                    style: const TextStyle(color: Colors.white54, fontSize: 13),
                                  ),
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (data['instagram_url'] != null)
                                      const Padding(padding: EdgeInsets.only(right: 12), child: Icon(Icons.camera_alt, color: Colors.purpleAccent, size: 24)),
                                    const Icon(Icons.chat, color: Color(0xFF25D366), size: 32),
                                  ],
                                ),
                                onTap: () => _handleOmnichannelLaunch(data),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryRail(BuildContext context) {
    final list = SizedBox(
      height: 140,
      child: ListView.builder(
        controller: _categoryScrollController,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        itemCount: _categories.length,
        itemBuilder: (context, i) => SmartCategoryEngine(
          name: _categories[i]['name'],
          icon: _categories[i]['icon'],
          isSelected: _selectedCat == _categories[i]['name'],
          gradient: List<Color>.from(_categories[i]['gradient'] as List),
          onTap: () {
            setState(() => _selectedCat = _selectedCat == _categories[i]['name'] ? '' : _categories[i]['name']);
            _performSearch(_searchQuery);
          },
        ),
      ),
    );

    if (!_isDesktopWeb) return list;

    return Row(
      children: [
        _buildCategoryArrow(
          icon: Icons.chevron_left_rounded,
          onTap: () => _scrollCategoryStrip(-220),
        ),
        Expanded(child: list),
        _buildCategoryArrow(
          icon: Icons.chevron_right_rounded,
          onTap: () => _scrollCategoryStrip(220),
        ),
      ],
    );
  }

  void _scrollCategoryStrip(double delta) {
    if (!_categoryScrollController.hasClients) return;
    final position = _categoryScrollController.position;
    final target = (position.pixels + delta).clamp(position.minScrollExtent, position.maxScrollExtent);
    _categoryScrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  Widget _buildCategoryArrow({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999),
          child: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.08),
              border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.45)),
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
        ),
      ),
    );
  }
}
