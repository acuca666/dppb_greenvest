import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late TabController _tabController;

  // User data
  String _userName = 'Pecinta Alam';
  int _adoptedTrees = 0;
  double _totalCO2Absorbed = 0.0;
  double _totalO2Produced = 0.0;
  int _adoptionDays = 0;
  List<AdoptionRecord> _adoptionHistory = [];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _tabController = TabController(length: 3, vsync: this);
    _loadUserData();
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('user_name') ?? 'Pecinta Alam';
      _adoptedTrees = prefs.getInt('adopted_trees') ?? 0;
      _totalCO2Absorbed = prefs.getDouble('total_co2_absorbed') ?? 0.0;
      _totalO2Produced = prefs.getDouble('total_o2_produced') ?? 0.0;
      _adoptionDays = prefs.getInt('adoption_days') ?? 0;
    });
    _loadAdoptionHistory();
  }

  void _loadAdoptionHistory() {
    // Sample adoption history
    setState(() {
      _adoptionHistory = [
        AdoptionRecord(
          treeName: 'Pohon Jati',
          adoptionDate: DateTime.now().subtract(const Duration(days: 30)),
          quantity: 2,
          status: 'Aktif',
          co2Absorbed: 44.0,
        ),
        AdoptionRecord(
          treeName: 'Pohon Mahoni',
          adoptionDate: DateTime.now().subtract(const Duration(days: 60)),
          quantity: 1,
          status: 'Aktif',
          co2Absorbed: 18.5,
        ),
        AdoptionRecord(
          treeName: 'Pohon Sengon',
          adoptionDate: DateTime.now().subtract(const Duration(days: 90)),
          quantity: 3,
          status: 'Aktif',
          co2Absorbed: 45.0,
        ),
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _editProfile,
            icon: const Icon(Icons.edit),
            tooltip: 'Edit Profil',
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            _buildProfileHeader(),
            _buildStatsRow(),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildImpactTab(),
                  _buildHistoryTab(),
                  _buildAchievementsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const SizedBox(height: 0),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.green[400]!, Colors.green[600]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.white, width: 4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(Icons.person, size: 50, color: Colors.green[600]),
          ),
          const SizedBox(height: 16),
          Text(
            _userName,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Pahlawan Lingkungan',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Bergabung sejak $_adoptionDays hari yang lalu',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            _adoptedTrees.toString(),
            'Pohon Diadopsi',
            Icons.park,
            Colors.green[600]!,
          ),
          _buildStatItem(
            '${_totalCO2Absorbed.toStringAsFixed(1)} ton',
            'CO2 Diserap',
            Icons.cloud_done,
            Colors.blue[600]!,
          ),
          _buildStatItem(
            '${_totalO2Produced.toStringAsFixed(1)} ton',
            'O2 Dihasilkan',
            Icons.air,
            Colors.cyan[600]!,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
      String value, String label, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        border: Border(
          bottom: BorderSide(color: Colors.grey[200]!),
        ),
      ),
      child: TabBar(
        controller: _tabController,
        indicatorColor: Colors.green[600],
        labelColor: Colors.green[600],
        unselectedLabelColor: Colors.grey[600],
        tabs: const [
          Tab(text: 'Dampak', icon: Icon(Icons.eco)),
          Tab(text: 'Riwayat', icon: Icon(Icons.history)),
          Tab(text: 'Pencapaian', icon: Icon(Icons.emoji_events)),
        ],
      ),
    );
  }

  Widget _buildImpactTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: AnimationLimiter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Dampak Positif Anda',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 20),
            AnimationConfiguration.staggeredList(
              position: 0,
              duration: const Duration(milliseconds: 375),
              child: SlideAnimation(
                verticalOffset: 50.0,
                child: FadeInAnimation(
                  child: _buildImpactCard(
                    'Setara dengan mobil',
                    '${(_totalCO2Absorbed * 4.6).toStringAsFixed(0)} km',
                    'Emisi yang dinetralisir',
                    Icons.directions_car,
                    Colors.blue[600]!,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            AnimationConfiguration.staggeredList(
              position: 1,
              duration: const Duration(milliseconds: 375),
              child: SlideAnimation(
                verticalOffset: 50.0,
                child: FadeInAnimation(
                  child: _buildImpactCard(
                    'Oksigen untuk',
                    '${(_totalO2Produced * 2.2).toStringAsFixed(0)} orang',
                    'Pernapasan per tahun',
                    Icons.people,
                    Colors.green[600]!,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            AnimationConfiguration.staggeredList(
              position: 2,
              duration: const Duration(milliseconds: 375),
              child: SlideAnimation(
                verticalOffset: 50.0,
                child: FadeInAnimation(
                  child: _buildImpactCard(
                    'Luas area',
                    '${(_adoptedTrees * 25).toStringAsFixed(0)} m²',
                    'Hijau yang diciptakan',
                    Icons.landscape,
                    Colors.orange[600]!,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImpactCard(String title, String value, String description,
      IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryTab() {
    return AnimationLimiter(
      child: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: _adoptionHistory.length,
        itemBuilder: (context, index) {
          final record = _adoptionHistory[index];
          return AnimationConfiguration.staggeredList(
            position: index,
            duration: const Duration(milliseconds: 375),
            child: SlideAnimation(
              verticalOffset: 50.0,
              child: FadeInAnimation(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey[200]!),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            record.treeName,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[800],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.green[100],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              record.status,
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.green[700],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.calendar_today,
                              size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            'Diadopsi: ${_formatDate(record.adoptionDate)}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.eco, size: 16, color: Colors.green[600]),
                          const SizedBox(width: 4),
                          Text(
                            'Jumlah: ${record.quantity} pohon',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Icon(Icons.cloud_done,
                              size: 16, color: Colors.blue[600]),
                          const SizedBox(width: 4),
                          Text(
                            'CO2: ${record.co2Absorbed.toStringAsFixed(1)} kg/tahun',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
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
        },
      ),
    );
  }

  Widget _buildAchievementsTab() {
    final achievements = [
      Achievement(
        title: 'Pemula Hijau',
        description: 'Adopsi pohon pertama',
        icon: Icons.emoji_nature,
        isUnlocked: _adoptedTrees >= 1,
        color: Colors.green[600]!,
      ),
      Achievement(
        title: 'Pecinta Alam',
        description: 'Adopsi 5 pohon',
        icon: Icons.forest,
        isUnlocked: _adoptedTrees >= 5,
        color: Colors.blue[600]!,
      ),
      Achievement(
        title: 'Pahlawan Lingkungan',
        description: 'Adopsi 10 pohon',
        icon: Icons.emoji_events,
        isUnlocked: _adoptedTrees >= 10,
        color: Colors.orange[600]!,
      ),
      Achievement(
        title: 'Penyelamat Bumi',
        description: 'Serap 100 kg CO2',
        icon: Icons.public,
        isUnlocked: _totalCO2Absorbed >= 100,
        color: Colors.purple[600]!,
      ),
    ];

    return AnimationLimiter(
      child: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: achievements.length,
        itemBuilder: (context, index) {
          final achievement = achievements[index];
          return AnimationConfiguration.staggeredGrid(
            position: index,
            duration: const Duration(milliseconds: 375),
            columnCount: 2,
            child: ScaleAnimation(
              child: FadeInAnimation(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: achievement.isUnlocked
                        ? achievement.color.withValues(alpha: 0.1)
                        : Colors.grey[100],
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: achievement.isUnlocked
                          ? achievement.color.withValues(alpha: 0.3)
                          : Colors.grey[300]!,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: achievement.isUnlocked
                              ? achievement.color
                              : Colors.grey[400],
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Icon(
                          achievement.icon,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        achievement.title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: achievement.isUnlocked
                              ? achievement.color
                              : Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        achievement.description,
                        style: TextStyle(
                          fontSize: 10,
                          color: achievement.isUnlocked
                              ? Colors.grey[700]
                              : Colors.grey[500],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _editProfile() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profil'),
        content: TextField(
          decoration: const InputDecoration(
            labelText: 'Nama',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            setState(() {
              _userName = value;
            });
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.setString('user_name', _userName);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Profil berhasil diperbarui!')),
              );
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}

class AdoptionRecord {
  final String treeName;
  final DateTime adoptionDate;
  final int quantity;
  final String status;
  final double co2Absorbed;

  AdoptionRecord({
    required this.treeName,
    required this.adoptionDate,
    required this.quantity,
    required this.status,
    required this.co2Absorbed,
  });
}

class Achievement {
  final String title;
  final String description;
  final IconData icon;
  final bool isUnlocked;
  final Color color;

  Achievement({
    required this.title,
    required this.description,
    required this.icon,
    required this.isUnlocked,
    required this.color,
  });
}
