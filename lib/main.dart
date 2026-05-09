import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: SplashScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginPage())),
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFE3F2FD), Color(0xFFFCE4EC)],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                'https://cdn-icons-png.flaticon.com/512/3504/3504313.png',
                height: 150,
              ),
              const SizedBox(height: 20),
              const Text(
                "Daily Expense\nTracker",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7986CB),
                  fontFamily: 'Serif',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE3F2FD), Color(0xFFFCE4EC)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Align(alignment: Alignment.centerLeft, child: Text("Hello!", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold))),
              const Align(alignment: Alignment.centerLeft, child: Text("Welcome to Daily Expense Tracker", style: TextStyle(color: Colors.grey))),
              const SizedBox(height: 40),
              _buildInputLabel("Email"),
              _buildTextField(false),
              const SizedBox(height: 20),
              _buildInputLabel("Password"),
              _buildTextField(true),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainNavigationScreen())),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A237E),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text("Log in", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have account? "),
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpPage())),
                    child: const Text("Sign Up", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, leading: BackButton(color: Colors.black, onPressed: () => Navigator.pop(context))),
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE3F2FD), Color(0xFFFCE4EC)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Create Account", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              _buildInputLabel("Full Name"), _buildTextField(false),
              const SizedBox(height: 15),
              _buildInputLabel("Email"), _buildTextField(false),
              const SizedBox(height: 15),
              _buildInputLabel("Password"), _buildTextField(true),
              const SizedBox(height: 15),
              _buildInputLabel("Confirm Password"), _buildTextField(true),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1A237E), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                  child: const Text("Sign Up", style: TextStyle(color: Colors.white, fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});
  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [const HomeContent(), const WalletContent(), const TransactionContent(), const ProfileContent()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFE0F7FA), Color(0xFFFCE4EC)]),
        ),
        child: SafeArea(child: _pages[_selectedIndex]),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1A237E),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: 'Account'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: 'Transaction'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Setting'),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(children: [
        const SizedBox(height: 20),
        const Text("< This Month >", style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        const Text("Expense", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          children: [
            _cat("Food & Drink", Icons.fastfood, Colors.yellow[700]!),
            _cat("Transport", Icons.directions_car, Colors.blue),
            _cat("Bills", Icons.receipt, Colors.orange),
            _cat("Self-Care", Icons.face_retouching_natural, Colors.purple[300]!),
            _cat("Shopping", Icons.shopping_cart, Colors.red[300]!),
            _cat("Health", Icons.medical_services, Colors.green[300]!),
          ],
        ),
        const Text("Income", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          _cat("Salary", Icons.account_balance_wallet, Colors.teal),
          _cat("Freelance", Icons.diamond, Colors.pink),
          _cat("Investment", Icons.show_chart, Colors.indigo),
        ])
      ]),
    );
  }
  Widget _cat(String t, IconData i, Color c) => Column(children: [
    CircleAvatar(radius: 25, backgroundColor: c, child: Icon(i, color: Colors.white)),
    const SizedBox(height: 5),
    Text(t, style: const TextStyle(fontSize: 12)),
    const Text("RM 0.00", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold))
  ]);
}

class WalletContent extends StatelessWidget {
  const WalletContent({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(child: Text("5 May 2026", style: TextStyle(color: Colors.grey))),
            const SizedBox(height: 20),
            const Text("My Account", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                  color: const Color(0xFF1A237E),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: const Offset(0, 4))]
              ),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("FATEN AINA", style: TextStyle(color: Colors.white, letterSpacing: 1.1)),
                          Text("VISA", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 18))
                        ]
                    ),
                    const SizedBox(height: 30),
                    const Text("Total Balance", style: TextStyle(color: Colors.white70, fontSize: 13)),
                    const Text("25,867.40 MYR", style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 15),

                    Row(
                      children: [
                        const Icon(Icons.add_circle_outline, color: Colors.white, size: 18),
                        const SizedBox(width: 8),
                        const Text("Add Balance", style: TextStyle(color: Colors.white, fontSize: 13)),
                        const Spacer(),
                        Icon(Icons.qr_code_scanner, color: Colors.white.withOpacity(0.5), size: 20),
                        const SizedBox(width: 15),
                        Icon(Icons.visibility, color: Colors.white.withOpacity(0.5), size: 20),
                      ],
                    )
                  ]
              ),
            ),

            const SizedBox(height: 30),
            const Text("Options", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(35),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blue.shade100),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Image.asset(
                      'images/tnglogo.jpeg',
                      height: 25,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.account_balance_wallet, color: Colors.blue),
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Text("Touch n go eWallet", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                  const Spacer(),
                  const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                ],
              ),
            ),
          ]
      ),
    );
  }
}

class TransactionContent extends StatelessWidget {
  const TransactionContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(child: Text("5 May 2026", style: TextStyle(color: Colors.grey))),
          const SizedBox(height: 20),
          const Text("Recent Transactions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),

          _tile("Spotify Premium", "- RM 15.90", "images/spotifylogo.jpeg"),
          _tile("Netflix Subscription", "- RM 47.00", "images/netflixlogo.jpeg"),
          _tile("Canva Pro", "- RM 39.99", "images/canvalogo.jpeg"),
          _tile("Disney+ Hotstar", "- RM 49.90", "images/disneylogo.jpeg"),
        ],
      ),
    );
  }

  Widget _tile(String n, String a, String assetPath) => Card(
    margin: const EdgeInsets.only(bottom: 12),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    child: ListTile(
      leading: Container(
        width: 40,
        height: 40,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          shape: BoxShape.circle,
        ),
        child: Image.asset(
          assetPath,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
        ),
      ),
      title: Text(n, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: Text(a, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
    ),
  );
}

class ProfileContent extends StatelessWidget {
  const ProfileContent({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const SizedBox(height: 40),
      const Text("Profile", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 20),
      const CircleAvatar(radius: 50, backgroundColor: Colors.white, child: Icon(Icons.person, size: 60, color: Colors.grey)),
      const SizedBox(height: 10),
      const Text("Faten Aina", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 30),
      _btn(Icons.notifications_none, "Reminder"),
      _btn(Icons.grid_view, "Category Manager"),
      _btn(Icons.share_outlined, "Share Manager"),

      GestureDetector(
        onTap: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
          );
        },
        child: _btn(Icons.logout, "Log Out", isLogout: true),
      ),
    ]);
  }
  Widget _btn(IconData i, String t, {bool isLogout = false}) => Container(
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)]
      ),
      child: Row(children: [
        Icon(i, color: isLogout ? Colors.red : Colors.indigo),
        const SizedBox(width: 15),
        Text(t, style: TextStyle(fontSize: 16, color: isLogout ? Colors.red : Colors.black87))
      ])
  );
}

Widget _buildInputLabel(String l) => Padding(
  padding: const EdgeInsets.only(left: 10, bottom: 5),
  child: Align(alignment: Alignment.centerLeft, child: Text(l, style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.black87))),
);

Widget _buildTextField(bool p) => TextField(
    obscureText: p,
    decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16)
    )
);