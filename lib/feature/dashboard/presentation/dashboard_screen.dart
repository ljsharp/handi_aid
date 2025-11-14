import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handi_ai/core/config/app_router.gr.dart';
import 'package:handi_ai/feature/auth/application/auth_notifier.dart';

@RoutePage()
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  late final PageController _pageController;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNavItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final authState = ref.watch(authNotifierProvider);

    ref.listen(authNotifierProvider, (previous, next) {
      if (next.failure != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: ${next.failure}')));
      }

      if (next.user == null) {
        context.router.replace(LoginPage());
      }
    });

    final backgroundColor = isDark
        ? const Color(0xFF221F10)
        : const Color(0xFFF8F8F5);
    final textColor = isDark
        ? const Color(0xFFF5F5F5)
        : const Color(0xFF333333);
    final subTextColor = isDark
        ? const Color(0xFF999999)
        : const Color(0xFF666666);
    final cardColor = isDark ? const Color(0xFF1F1F1F) : Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _buildHomePage(cardColor, textColor, subTextColor, authState),
            _buildHistoryPage(cardColor, textColor, subTextColor),
            _buildProfilePage(cardColor, textColor, subTextColor, authState),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: backgroundColor.withOpacity(0.9),
          border: Border(
            top: BorderSide(
              color: isDark
                  ? Colors.grey.shade700.withOpacity(0.5)
                  : Colors.grey.shade300.withOpacity(0.5),
            ),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _bottomNavItem(
              Icons.home,
              "Home",
              active: _selectedIndex == 0,
              color: _selectedIndex == 0
                  ? const Color(0xFFD4AF37)
                  : subTextColor,
              onTap: () => _onNavItemTapped(0),
            ),
            _bottomNavItem(
              Icons.history,
              "History",
              active: _selectedIndex == 1,
              color: _selectedIndex == 1
                  ? const Color(0xFFD4AF37)
                  : subTextColor,
              onTap: () => _onNavItemTapped(1),
            ),
            _bottomNavItem(
              Icons.person,
              "Profile",
              active: _selectedIndex == 2,
              color: _selectedIndex == 2
                  ? const Color(0xFFD4AF37)
                  : subTextColor,
              onTap: () => _onNavItemTapped(2),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomePage(
    Color cardColor,
    Color textColor,
    Color subTextColor,
    dynamic authState,
  ) {
    return Column(
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome, ${authState.user?.name ?? 'User'}!",
                    style: TextStyle(
                      color: textColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Let's start learning",
                    style: TextStyle(color: subTextColor, fontSize: 14),
                  ),
                ],
              ),
              const CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage(
                  "https://lh3.googleusercontent.com/aida-public/AB6AXuANcmrp6wfu9UWT02J9JLvh0wAKKr4Kkv6Wy496m1QPc_EZkYxAzW5bNfOYtvn--nCxfkS3ee2_6ykvr0eSrUHNLah2uRBgQ-EqC7aFK3Bohn_PRBOoQGfaFg8mEPnk29-4GK6b9ylyw_Ia3IfwrEVICNW3W37DCoahRZ92p9xcTyymeA4VLm9fqzwdh2cIQXb-s-m6tenQUXLStS8Jge23Zx2UuVh2O-mKq9-liprYq4PaI_HoPIeLQrOB5JrXKRZCxSRrswL3RToM",
                ),
              ),
            ],
          ),
        ),

        // Main Grid
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildCard(
                  context,
                  icon: Icons.pan_tool_alt,
                  iconColor: const Color(0xFF009688),
                  title: "Sign → Text",
                  subtitle: "Translate sign language",
                  cardColor: cardColor,
                  textColor: textColor,
                  subTextColor: subTextColor,
                  onTap: () => context.router.push(const SignToTextPage()),
                ),
                _buildCard(
                  context,
                  icon: Icons.vibration,
                  iconColor: const Color(0xFF8A2BE2), // purple
                  title: "Deafblind Mode",
                  subtitle: "Speech to vibration alerts",
                  cardColor: cardColor,
                  textColor: textColor,
                  subTextColor: subTextColor,
                  onTap: () => context.router.push(const DeafblindPage()),
                ),
                _buildCard(
                  context,
                  icon: Icons.closed_caption, // speech -> sign
                  iconColor: const Color(0xFF0A84FF),
                  title: "Speech → GSL",
                  subtitle:
                      "Translate spoken words into Ghanaian Sign Language",
                  cardColor: cardColor,
                  textColor: textColor,
                  subTextColor: subTextColor,
                  onTap: () => context.router.push(const SpeechToSignPage()),
                ),

                _buildCard(
                  context,
                  icon: Icons.school,
                  iconColor: const Color(0xFFCF142B),
                  title: "Learn GSL",
                  subtitle: "Interactive lessons to learn",
                  cardColor: cardColor,
                  textColor: textColor,
                  subTextColor: subTextColor,
                  onTap: () => context.router.push(const LessonListPage()),
                ),
                _buildCard(
                  context,
                  icon: Icons.settings,
                  iconColor: subTextColor,
                  title: "Settings",
                  subtitle: "Customize your experience",
                  cardColor: cardColor,
                  textColor: textColor,
                  subTextColor: subTextColor,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryPage(
    Color cardColor,
    Color textColor,
    Color subTextColor,
  ) {
    // Sample dummy data for history
    final historyItems = [
      {
        "icon": Icons.sign_language,
        "title": "Sign to Text",
        "subtitle": "Translated 'Hello' from GSL",
        "time": "2 hours ago",
      },
      {
        "icon": Icons.mic,
        "title": "Speech to Sign",
        "subtitle": "Translated 'Good morning'",
        "time": "Yesterday",
      },
      {
        "icon": Icons.school,
        "title": "Learn GSL",
        "subtitle": "Completed lesson 3",
        "time": "2 days ago",
      },
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "History",
            style: TextStyle(
              color: textColor,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              itemCount: historyItems.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final item = historyItems[index];
                return Card(
                  color: cardColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: (item["icon"] as IconData)
                          .toColor()
                          .withOpacity(0.1),
                      child: Icon(
                        item["icon"] as IconData,
                        color: (item["icon"] as IconData).toColor(),
                      ),
                    ),
                    title: Text(
                      item["title"] as String,
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      item["subtitle"] as String,
                      style: TextStyle(color: subTextColor),
                    ),
                    trailing: Text(
                      item["time"] as String,
                      style: TextStyle(color: subTextColor, fontSize: 12),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfilePage(
    Color cardColor,
    Color textColor,
    Color subTextColor,
    dynamic authState,
  ) {
    final user = authState.user;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        children: [
          CircleAvatar(
            radius: 48,
            backgroundImage: NetworkImage(
              "https://cdn-icons-png.flaticon.com/512/149/149071.png",
            ),
          ),
          const SizedBox(height: 16),
          Text(
            user?.name ?? "User Name",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "user@example.com",
            style: TextStyle(fontSize: 16, color: subTextColor),
          ),
          const SizedBox(height: 32),

          // Buttons
          ElevatedButton.icon(
            onPressed: () {
              // TODO: Navigate to Edit Profile page or show dialog
            },
            icon: const Icon(Icons.edit),
            label: const Text("Edit Profile"),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 12),

          ElevatedButton.icon(
            onPressed: () {
              // TODO: Navigate to Settings page or show dialog
            },
            icon: const Icon(Icons.settings),
            label: const Text("Settings"),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              backgroundColor: Colors.grey.shade700,
            ),
          ),

          const SizedBox(height: 12),

          ElevatedButton.icon(
            onPressed: () {
              // Implement logout functionality
              ref.read(authNotifierProvider.notifier).logout();
            },
            icon: const Icon(Icons.logout),
            label: const Text("Logout"),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              backgroundColor: Colors.redAccent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required Color cardColor,
    required Color textColor,
    required Color subTextColor,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: iconColor.withOpacity(0.1),
                child: Icon(icon, color: iconColor, size: 28),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: textColor,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: subTextColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bottomNavItem(
    IconData icon,
    String label, {
    bool active = false,
    required Color color,
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: active ? FontWeight.bold : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension on IconData {
  Color toColor() {
    switch (codePoint) {
      case 0xe3f2: // Icons.sign_language
        return const Color(0xFF006B3F);
      case 0xe029: // Icons.mic
        return const Color(0xFFD4AF37);
      case 0xe80c: // Icons.school
        return const Color(0xFFCF142B);
      default:
        return Colors.grey;
    }
  }
}
