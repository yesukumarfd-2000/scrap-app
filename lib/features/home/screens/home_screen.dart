import 'package:flutter/material.dart';
import '../../pickup/screens/schedule_pickup_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      bottomNavigationBar: _bottomNav(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              const SizedBox(height: 20),
              _schedulePickupCard(context),
              const SizedBox(height: 20),
              _quickActions(),
              const SizedBox(height: 24),
              _liveRatesHeader(),
              const SizedBox(height: 12),
              _dummyRates(),
              const SizedBox(height: 24),
              _howItWorks(),
            ],
          ),
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _header() {
    return Row(
      children: [
        const Icon(Icons.location_on, color: Colors.green),
        const SizedBox(width: 6),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Pickup Location.',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '123 Green St, Eco City, Mumbai',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(Icons.keyboard_arrow_down),
                ],
              ),
            ],
          ),
        ),
        Stack(
          children: [
            const Icon(Icons.notifications_none, size: 28),
            Positioned(
              right: 2,
              top: 2,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ================= SCHEDULE CARD =================
  Widget _schedulePickupCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE9F6EF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Schedule a Pickup',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Get rid of your scrap easily.',
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                 onPressed: () {
                        Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const SchedulePickupScreen(),
                        ),
                        );
                    },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Book Now →'),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Image.asset(
            'assets/images/truck.png',
            height: 90,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }

  // ================= QUICK ACTIONS =================
  Widget _quickActions() {
    return Row(
      children: [
        _actionCard(Icons.calculate, 'Price Estimate'),
        const SizedBox(width: 12),
        _actionCard(Icons.local_shipping, 'My Pickups'),
      ],
    );
  }

  Widget _actionCard(IconData icon, String title) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, size: 30, color: Colors.green),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  // ================= LIVE RATES =================
  Widget _liveRatesHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          'Live Scrap Rates',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(
          'View All',
          style: TextStyle(color: Colors.green),
        ),
      ],
    );
  }

  Widget _dummyRates() {
    return Column(
      children: const [
        _RateItem(
          icon: Icons.description,
          title: 'Paper & Cardboard',
          subtitle: 'Newspapers, cartons',
          price: '₹15 / kg',
        ),
        _RateItem(
          icon: Icons.recycling,
          title: 'Plastics',
          subtitle: 'Bottles, containers',
          price: '₹20 / kg',
        ),
        _RateItem(
          icon: Icons.hardware,
          title: 'Metals',
          subtitle: 'Iron, aluminum',
          price: '₹40 / kg',
        ),
      ],
    );
  }

  // ================= HOW IT WORKS =================
  Widget _howItWorks() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'How it Works',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _HowStep(Icons.edit_location, 'Book'),
            _HowStep(Icons.local_shipping, 'Pickup'),
            _HowStep(Icons.currency_rupee, 'Get Paid'),
          ],
        ),
      ],
    );
  }

  // ================= BOTTOM NAV =================
  Widget _bottomNav() {
    return BottomNavigationBar(
      currentIndex: 0,
      selectedItemColor: Colors.green,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history),
          label: 'History',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_balance_wallet),
          label: 'Wallet',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}

// ================= COMPONENTS =================

class _RateItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String price;

  const _RateItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.green, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text(
            price,
            style: const TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _HowStep extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HowStep(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: Colors.green.withOpacity(0.1),
          child: Icon(icon, color: Colors.green),
        ),
        const SizedBox(height: 6),
        Text(label),
      ],
    );
  }
}

// if (-not (Select-Str(Get-Content .\lib\features\home\screens\home_screen.dart -Raw) -replace '(?s)if\s*\(-not\s*\(Select-String.*$','' | Set-Content .\lib\features\home\screens\home_screen.darting -Path .\android\gradle.properties -Pattern '^kotlin.incremental' -Quiet)) { Add-Content -Path .\android\gradle.properties -Value 'kotlin.incremental=false' } else { (Get-Content .\android\gradle.properties) -replace '(^kotlin.incremental\s*=).*','$1false' | Set-Content .\android\gradle.properties }

