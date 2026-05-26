import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dashboard.dart';
import 'premium_business_seed.dart';
import 'ui_components.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://hxvbmmwhajfawvflqkze.supabase.co',
    anonKey:'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imh4dmJtbXdoYWpmYXd2Zmxxa3plIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzkyOTA0OTUsImV4cCI6MjA5NDg2NjQ5NX0.ECuu1hzM9BPAkOFgF3LnS8svnHXhXria-KO7Tdn1-mw',
  );

  await seedPremiumBusinessData();

  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MainDashboard(),
    scrollBehavior: AppScrollBehavior(),
  ));
}