import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../services/layanan_pohon.dart';
import '../models/model_emisi.dart';
import '../widgets/dialog_hasil_emisi.dart';

class EmissionCalculatorScreen extends StatefulWidget {
  const EmissionCalculatorScreen({super.key});

  @override
  State<EmissionCalculatorScreen> createState() =>
      _EmissionCalculatorScreenState();
}

class _EmissionCalculatorScreenState extends State<EmissionCalculatorScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late TabController _tabController;
  final Map<String, TextEditingController> _controllers = {};
  final Map<String, double> _emissions = {};
  double _totalEmission = 0.0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _tabController = TabController(length: 3, vsync: this);

    // Initialize controllers for each emission factor
    for (final factor in TreeService.getEmissionFactors()) {
      _controllers[factor.id] = TextEditingController();
      _emissions[factor.id] = 0.0;
    }

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _tabController.dispose();
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _calculateEmission(String factorId, double value) {
    final emissionFactors = TreeService.getEmissionFactors();
    final factor = emissionFactors.firstWhere((f) => f.id == factorId);
    final emission = value * factor.emissionFactor;

    setState(() {
      _emissions[factorId] = emission;
      _totalEmission = _emissions.values.fold(0.0, (sum, val) => sum + val);
    });
  }

  void _showResults() {
    if (_totalEmission == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
              'Masukkan setidaknya satu aktivitas untuk menghitung emisi'),
          backgroundColor: Colors.orange[600],
        ),
      );
      return;
    }

    final recommendations = TreeService.getTreeRecommendations(_totalEmission);
    final advice = TreeService.getEmissionAdvice(_totalEmission);
    final treesNeeded = TreeService.calculateTreesNeeded(_totalEmission);

    showDialog(
      context: context,
      builder: (context) => EmissionResultDialog(
        totalEmission: _totalEmission,
        recommendations: recommendations,
        advice: advice,
        treesNeeded: treesNeeded,
      ),
    );
  }

  void _resetCalculator() {
    for (final controller in _controllers.values) {
      controller.clear();
    }
    setState(() {
      _emissions.forEach((key, value) => _emissions[key] = 0.0);
      _totalEmission = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final emissionFactors = TreeService.getEmissionFactors();
    final transportFactors =
        emissionFactors.where((f) => f.category == 'transportasi').toList();
    final householdFactors =
        emissionFactors.where((f) => f.category == 'rumah_tangga').toList();
    final consumptionFactors =
        emissionFactors.where((f) => f.category == 'konsumsi').toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator Emisi'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'Transportasi', icon: Icon(Icons.directions_car)),
            Tab(text: 'Rumah Tangga', icon: Icon(Icons.home)),
            Tab(text: 'Konsumsi', icon: Icon(Icons.shopping_cart)),
          ],
        ),
      ),
      body: Column(
        children: [
          _buildTotalEmissionCard(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildEmissionCategory(transportFactors, Colors.blue),
                _buildEmissionCategory(householdFactors, Colors.orange),
                _buildEmissionCategory(consumptionFactors, Colors.purple),
              ],
            ),
          ),
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildTotalEmissionCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.green[400]!, Colors.green[600]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Total Emisi CO2',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${_totalEmission.toStringAsFixed(2)} kg',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            'per bulan',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmissionCategory(List<EmissionModel> factors, Color color) {
    return AnimationLimiter(
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: factors.length,
        itemBuilder: (context, index) {
          final factor = factors[index];
          return AnimationConfiguration.staggeredList(
            position: index,
            duration: const Duration(milliseconds: 375),
            child: SlideAnimation(
              verticalOffset: 50.0,
              child: FadeInAnimation(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: color.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                factor.icon,
                                style: const TextStyle(fontSize: 24),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    factor.activity,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey[800],
                                    ),
                                  ),
                                  Text(
                                    factor.description,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _controllers[factor.id],
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: 'Jumlah (${factor.unit})',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[50],
                                ),
                                onChanged: (value) {
                                  final doubleValue =
                                      double.tryParse(value) ?? 0.0;
                                  _calculateEmission(factor.id, doubleValue);
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: color.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'Emisi',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  Text(
                                    '${_emissions[factor.id]?.toStringAsFixed(2) ?? '0.00'} kg',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: color,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: _resetCalculator,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: Colors.grey[400]!),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.refresh, color: Colors.grey[600]),
                  const SizedBox(width: 8),
                  Text(
                    'Reset',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: _showResults,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.eco),
                  const SizedBox(width: 8),
                  const Text(
                    'Lihat Rekomendasi',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
