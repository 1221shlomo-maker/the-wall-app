import 'package:flutter/material.dart';
import 'business_registration.dart';
import 'global_search.dart';
import 'history_and_premium.dart';
import 'ui_components.dart';

class MainDashboard extends StatefulWidget {
  const MainDashboard({super.key});

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  final ScrollController _categoryScrollController = ScrollController();

  @override
  void dispose() {
    _categoryScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GreenAppFrame(
      bottomBarChild: _buildBottomNavigationBar(context),
      body: ListView(
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 18),
        children: [
          _buildHeaderRow(context),
          const SizedBox(height: 14),
          _buildSearchBar(context),
          const SizedBox(height: 14),
          _buildCategoryStrip(context),
          const SizedBox(height: 12),
          _buildActionGrid(context),
        ],
      ),
    );
  }

  Widget _buildHeaderRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildRoundIconButton(
          icon: Icons.person_outline_rounded,
          gradient: const [Color(0xFFD4AF37), Color(0xFFB8860B)],
          onTap: () => _showInfoSheet(
            context,
            'Guest Area',
            'You are browsing THE WALL as a guest. Sign in or register a business to unlock the full experience.',
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 25),
          child: LuxuryBrandLogo(titleSize: 30, subtitleSize: 10),
        ),
        _buildRoundIconButton(
          icon: Icons.account_circle_rounded,
          gradient: const [Color(0xFF2F80ED), Color(0xFF56CCF2)],
          onTap: () => _showInfoSheet(
            context,
            'Personal Area',
            'This is your personal dashboard area for profile, account, and business settings.',
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.04),
          ],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: TextField(
        style: const TextStyle(color: Colors.white, fontSize: 16),
        textInputAction: TextInputAction.search,
        decoration: const InputDecoration(
          hintText: 'Search brands, tags, or services...',
          hintStyle: TextStyle(color: Colors.white54),
          prefixIcon: Icon(Icons.search_rounded, color: Color(0xFFD4AF37), size: 28),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        ),
        onSubmitted: (value) {
          final query = value.trim();
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GlobalSearch(initialQuery: query),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoryStrip(BuildContext context) {
    return SizedBox(
      height: 112,
      child: Row(
        children: [
          _buildCategoryChevron(
            icon: Icons.chevron_left_rounded,
            onTap: () => _scrollCategories(-220),
          ),
          Expanded(
            child: ListView.builder(
              controller: _categoryScrollController,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
              itemCount: masterCategories.length,
              itemBuilder: (context, index) {
                final category = masterCategories[index];
                return SmartCategoryEngine(
                  name: category['name'] as String,
                  icon: category['icon'] as IconData,
                  gradient: List<Color>.from(category['gradient'] as List),
                  isSelected: false,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GlobalSearch(initialCategory: category['name'] as String),
                    ),
                  ),
                );
              },
            ),
          ),
          _buildCategoryChevron(
            icon: Icons.chevron_right_rounded,
            onTap: () => _scrollCategories(220),
          ),
        ],
      ),
    );
  }

  void _scrollCategories(double delta) {
    if (!_categoryScrollController.hasClients) return;
    final position = _categoryScrollController.position;
    final target = (position.pixels + delta).clamp(position.minScrollExtent, position.maxScrollExtent);
    _categoryScrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  Widget _buildCategoryChevron({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: SizedBox(
            width: 28,
            height: 28,
            child: Center(
              child: Icon(icon, color: const Color(0xFFD4AF37), size: 22),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionGrid(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      childAspectRatio: 1.55,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _buildActionCard(
          context,
          title: 'REGISTER',
          subtitle: 'Add your business',
          icon: Icons.storefront_rounded,
          gradient: const [Color(0xFFD4AF37), Color(0xFFB8860B)],
          screen: const SellerForm(),
        ),
        _buildActionCard(
          context,
          title: 'SEARCH',
          subtitle: 'Explore directory',
          icon: Icons.explore_rounded,
          gradient: const [Color(0xFF2F80ED), Color(0xFF56CCF2)],
          screen: const GlobalSearch(),
        ),
        _buildActionCard(
          context,
          title: 'HISTORY',
          subtitle: 'Recent activity',
          icon: Icons.receipt_long_rounded,
          gradient: const [Color(0xFF845EC2), Color(0xFF4D96FF)],
          screen: const ChatHistory(),
        ),
        _buildActionCard(
          context,
          title: 'UPGRADE',
          subtitle: 'Premium access',
          icon: Icons.workspace_premium_rounded,
          gradient: const [Color(0xFFFFA62B), Color(0xFFFF6B35)],
          screen: const PremiumPackages(),
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Color> gradient,
    required Widget screen,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => screen)),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              colors: [
                Colors.white.withOpacity(0.08),
                Colors.white.withOpacity(0.04),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
            boxShadow: [
              BoxShadow(
                color: gradient.first.withOpacity(0.18),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: gradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Icon(icon, color: Colors.white, size: 22),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 9.5,
                        height: 1.15,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildBottomNavItem(
            icon: Icons.settings_rounded,
            title: 'Settings',
            subtitle: 'הגדרות',
            gradient: const [Color(0xFF845EC2), Color(0xFFB5179E)],
            onTap: () => _showInfoSheet(
              context,
              'Settings',
              'Settings controls can be connected here later without changing the current backend flow.',
            ),
          ),
          _buildBottomNavItem(
            icon: Icons.timeline_rounded,
            title: 'My Activity',
            subtitle: 'הפעילות שלי',
            gradient: const [Color(0xFF2F80ED), Color(0xFF56CCF2)],
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ChatHistory())),
          ),
          _buildBottomNavItem(
            icon: Icons.info_outline_rounded,
            title: 'About',
            subtitle: 'אודות',
            gradient: const [Color(0xFFD4AF37), Color(0xFFB8860B)],
            onTap: () => _showInfoSheet(
              context,
              'About THE WALL',
              'THE WALL is a premium global business directory designed to connect buyers and sellers in a polished, fast, and intuitive experience.',
            ),
          ),
          _buildBottomNavItem(
            icon: Icons.headset_mic_rounded,
            title: 'Support',
            subtitle: 'תמיכה',
            gradient: const [Color(0xFF25D366), Color(0xFF1FA855)],
            onTap: () => _showInfoSheet(
              context,
              'Support',
              'Customer service can be routed here for live help, onboarding, and account assistance.',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Color> gradient,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: gradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
                boxShadow: [
                  BoxShadow(
                    color: gradient.first.withOpacity(0.25),
                    blurRadius: 14,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 26),
            ),
            const SizedBox(height: 3),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white, fontSize: 8.5, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 1),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white70, fontSize: 7.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoundIconButton({
    required IconData icon,
    required List<Color> gradient,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(colors: gradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
          boxShadow: [
            BoxShadow(
              color: gradient.first.withOpacity(0.24),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 26),
      ),
    );
  }

  void _showInfoSheet(BuildContext context, String title, String message) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF00162B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFFD4AF37),
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                message,
                style: const TextStyle(color: Colors.white70, height: 1.5),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}