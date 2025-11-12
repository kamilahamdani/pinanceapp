import 'package:flutter/material.dart';
import 'widgets/atm_card.dart';
import 'widgets/transaction_item.dart';

// Model kartu
class CardData {
  final String bankName;
  final String balance;
  final String cardNumber;
  final String expiryDate;
  final String cardHolder;
  final List<Color> gradientColors;

  CardData({
    required this.bankName,
    required this.balance,
    required this.cardNumber,
    required this.expiryDate,
    required this.cardHolder,
    required this.gradientColors,
  });
}

class HomeScreen extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  HomeScreen({super.key, required this.isDarkMode, required this.onThemeToggle});

  // Data kartu tambahan (Bank BRI, BCA, BNI)
  final List<CardData> cards = [
    CardData(
      bankName: "Bank BRI",
      balance: "Rp 120.500.000",
      cardNumber: "**** **** **** 4321",
      expiryDate: "10/28",
      cardHolder: "Kamila Hamdani Lisnawati",
      gradientColors: [
        Color(0xFF6A11CB),
        Color(0xFF2575FC),
      ],
    ),
    CardData(
      bankName: "Bank BCA",
      balance: "Rp 67.200.000",
      cardNumber: "**** **** **** 8765",
      expiryDate: "12/26",
      cardHolder: "Kamila Hamdani Lisnawati",
      gradientColors: [
        Color(0xFF00C9FF),
        Color(0xFF92FE9D),
      ],
    ),
    CardData(
      bankName: "Bank BNI",
      balance: "Rp 53.400.000",
      cardNumber: "**** **** **** 1234",
      expiryDate: "08/27",
      cardHolder: "Kamila Hamdani Lisnawati",
      gradientColors: [
        Color(0xFFFF5F6D),
        Color(0xFFFFC371),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Finance Dashboard"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple[400],
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: onThemeToggle,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Hello, Kamila 👋",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text("Your balance overview"),
              const SizedBox(height: 20),

              // ===============================
              // Kartu utama (misal BRI)
              // ===============================
              AtmCard(
                bankName: "Bank BRI",
                balance: "Rp 120.500.000",
                cardNumber: "**** **** **** 4321",
                expiryDate: "10/28",
                cardHolder: "Kamila Hamdani Lisnawati",
                gradientColors: const [
                  Color(0xFF6A11CB),
                  Color(0xFF2575FC),
                ],
              ),

              const SizedBox(height: 25),

              // ===============================
              // Menu fitur cepat (Quick Actions)
              // ===============================
              const Text(
                "Quick Actions",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                children: [
                  _buildAction(Icons.add_card, "Top Up", Colors.blueAccent),
                  _buildAction(Icons.receipt_long, "Tagihan", Colors.orange),
                  _buildAction(Icons.swap_horiz, "Transfer", Colors.green),
                  _buildAction(Icons.account_balance, "Setor Tunai", Colors.purple),
                  _buildAction(Icons.trending_up, "Investasi", Colors.pink),
                  _buildAction(Icons.credit_card, "Brizzi", Colors.teal),
                  _buildAction(Icons.savings, "Tabungan", Colors.indigo),
                  _buildAction(Icons.more_horiz, "Lainnya", Colors.grey),
                ],
              ),

              const SizedBox(height: 30),

              // ===============================
              // Kartu tambahan horizontal
              // ===============================
              const Text(
                "Your Cards",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 180,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: cards.length,
                  itemBuilder: (context, index) {
                    final card = cards[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        left: index == 0 ? 8 : 0,
                        right: 16,
                      ),
                      child: SizedBox(
                        width: screenWidth * 0.7,
                        child: AtmCard(
                          bankName: card.bankName,
                          balance: card.balance,
                          cardNumber: card.cardNumber,
                          expiryDate: card.expiryDate,
                          cardHolder: card.cardHolder,
                          gradientColors: card.gradientColors,
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              // ===============================
              // Transaksi terbaru
              // ===============================
              const Text(
                "Recent Transactions",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 10),

              const TransactionItem(
                title: "Online Shopping",
                subtitle: "Shopee Purchase",
                amount: "- Rp 250.000",
                isExpense: true,
                icon: Icons.shopping_bag,
              ),
              const TransactionItem(
                title: "Food Delivery",
                subtitle: "GrabFood",
                amount: "- Rp 80.000",
                isExpense: true,
                icon: Icons.fastfood,
              ),
              const TransactionItem(
                title: "Salary",
                subtitle: "PT. Flutterindo",
                amount: "+ Rp 5.000.000",
                isExpense: false,
                icon: Icons.payments,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget untuk tombol menu cepat
  static Widget _buildAction(IconData icon, String label, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          padding: const EdgeInsets.all(14),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
