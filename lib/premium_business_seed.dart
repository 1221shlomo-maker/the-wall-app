import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

bool _isValidWhatsappLink(String? url) {
  if (url == null || url.trim().isEmpty) return false;
  final uri = Uri.tryParse(url.trim());
  return uri != null &&
      uri.scheme == 'https' &&
      uri.host == 'wa.me' &&
      uri.pathSegments.isNotEmpty;
}

List<String> _normalizeTags(dynamic rawTags) {
  if (rawTags is String) {
    return rawTags
        .split(',')
        .map((tag) => tag.trim())
        .where((tag) => tag.isNotEmpty)
        .toList();
  }

  if (rawTags is Iterable) {
    return rawTags.map((tag) => tag.toString().trim()).where((tag) => tag.isNotEmpty).toList();
  }

  return const [];
}

void _validateBusinessRecord(Map<String, dynamic> record) {
  final name = (record['business_name'] ?? 'Unknown').toString();
  final tags = _normalizeTags(record['search_tags']);
  final whatsappUrl = record['whatsapp_url']?.toString();

  final issues = <String>[];
  if (tags.length < 3) {
    issues.add('fewer than 3 tags');
  }
  if (!_isValidWhatsappLink(whatsappUrl)) {
    issues.add('invalid WhatsApp link');
  }

  if (issues.isNotEmpty) {
    debugPrint('Content Validator warning: $name has ${issues.join(" and ")}.');
  }
}

Future<void> seedPremiumBusinessData() async {
  final client = Supabase.instance.client;

  final existing = await client.from('sellers').select('id, business_name, search_tags, whatsapp_url');
  final existingRecords = (existing as List).cast<Map<String, dynamic>>();

  if (existingRecords.isNotEmpty) {
    for (final record in existingRecords) {
      _validateBusinessRecord(record);
    }
    debugPrint('Premium business seed skipped: ${existingRecords.length} existing records found.');
    return;
  }

  final seedRecords = <Map<String, dynamic>>[
    {
      'business_name': 'Pizza Hut',
      'search_tags': 'pizza, food, dining, delivery, restaurant, family',
      'city': 'Panama City',
      'country': 'Panama',
      'whatsapp_url': 'https://wa.me/50760000001',
      'instagram_url': 'https://instagram.com/pizzahut_panama',
    },
    {
      'business_name': 'Global Freight',
      'search_tags': 'logistics, freight, shipping, cargo, import, export',
      'city': 'Panama City',
      'country': 'Panama',
      'whatsapp_url': 'https://wa.me/50760000002',
      'instagram_url': 'https://instagram.com/globalfreight_pa',
    },
    {
      'business_name': 'Premium Tech Repair',
      'search_tags': 'tech, repair, electronics, laptops, phones, service',
      'city': 'Panama City',
      'country': 'Panama',
      'whatsapp_url': 'https://wa.me/50760000003',
      'instagram_url': 'https://instagram.com/premiumtechrepair',
    },
    {
      'business_name': 'Royal Realty',
      'search_tags': 'real estate, property, homes, rentals, brokerage, investment',
      'city': 'Panama City',
      'country': 'Panama',
      'whatsapp_url': 'https://wa.me/50760000004',
      'instagram_url': 'https://instagram.com/royalrealtypa',
    },
    {
      'business_name': 'Luxe Beauty Studio',
      'search_tags': 'beauty, salon, makeup, spa, skincare, luxury',
      'city': 'Panama City',
      'country': 'Panama',
      'whatsapp_url': 'https://wa.me/50760000005',
      'instagram_url': 'https://instagram.com/luxebeautystudio',
    },
    {
      'business_name': 'Health Prime Clinic',
      'search_tags': 'health, clinic, wellness, doctor, medical, care',
      'city': 'Panama City',
      'country': 'Panama',
      'whatsapp_url': 'https://wa.me/50760000006',
      'instagram_url': 'https://instagram.com/healthprimeclinic',
    },
    {
      'business_name': 'Apex Construction',
      'search_tags': 'construction, builder, contractor, materials, renovation, tools',
      'city': 'Panama City',
      'country': 'Panama',
      'whatsapp_url': 'https://wa.me/50760000007',
      'instagram_url': 'https://instagram.com/apexconstructionpa',
    },
    {
      'business_name': 'Capital Finance',
      'search_tags': 'finance, bank, loans, accounting, payment, investment',
      'city': 'Panama City',
      'country': 'Panama',
      'whatsapp_url': 'https://wa.me/50760000008',
      'instagram_url': 'https://instagram.com/capitalfinancepa',
    },
    {
      'business_name': 'Fashion Avenue',
      'search_tags': 'fashion, clothing, boutique, apparel, style, luxury',
      'city': 'Panama City',
      'country': 'Panama',
      'whatsapp_url': 'https://wa.me/50760000009',
      'instagram_url': 'https://instagram.com/fashionavenuepa',
    },
    {
      'business_name': 'EduSmart Academy',
      'search_tags': 'education, academy, training, school, tutoring, learning',
      'city': 'Panama City',
      'country': 'Panama',
      'whatsapp_url': 'https://wa.me/50760000010',
      'instagram_url': 'https://instagram.com/edusmartacademy',
    },
    {
      'business_name': 'City Auto Care',
      'search_tags': 'automotive, car, mechanic, service, tires, repair',
      'city': 'Panama City',
      'country': 'Panama',
      'whatsapp_url': 'https://wa.me/50760000011',
      'instagram_url': 'https://instagram.com/cityautocarepa',
    },
    {
      'business_name': 'Ocean Imports',
      'search_tags': 'import, export, shipping, logistics, trade, cargo',
      'city': 'Panama City',
      'country': 'Panama',
      'whatsapp_url': 'https://wa.me/50760000012',
      'instagram_url': 'https://instagram.com/oceanimportspa',
    },
  ];

  for (final record in seedRecords) {
    _validateBusinessRecord(record);
  }

  await client.from('sellers').insert(seedRecords);
  debugPrint('Premium business seed inserted: ${seedRecords.length} records.');
}
