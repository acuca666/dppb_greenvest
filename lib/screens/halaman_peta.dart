import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/layanan_pohon.dart';
import '../models/model_pohon.dart';
import '../widgets/dialog_detail_pohon.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late MapController _mapController;
  late TabController _tabController;
  List<TreeModel> _trees = [];
  List<Marker> _markers = [];
  bool _isLoading = true;
  String _selectedCategory = 'Semua';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _mapController = MapController();
    _tabController = TabController(length: 5, vsync: this);
    _loadTrees();
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _mapController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadTrees() async {
    final trees = await TreeService.getAllTrees();
    setState(() {
      _trees = trees;
      _markers = _createMarkers(trees);
      _isLoading = false;
    });
  }

  List<Marker> _createMarkers(List<TreeModel> trees) {
    return trees.map((tree) {
      return Marker(
        point: LatLng(tree.latitude, tree.longitude),
        width: 60,
        height: 60,
        child: GestureDetector(
          onTap: () => _showTreeDetail(tree),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: CachedNetworkImage(
                    imageUrl: tree.imageUrl,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      width: 50,
                      height: 50,
                      color: Colors.grey[200],
                      child: Center(
                        child: Icon(Icons.park,
                            color: Colors.green[600], size: 24),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      width: 50,
                      height: 50,
                      color: Colors.grey[200],
                      child: Icon(Icons.error, color: Colors.grey[400]),
                    ),
                  ),
                ),
                if (!tree.isAvailable)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: Colors.green[600],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.eco,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }).toList();
  }

  void _filterByCategory(String category) {
    setState(() {
      _selectedCategory = category;
      if (category == 'Semua') {
        _markers = _createMarkers(_trees);
      } else {
        final filteredTrees =
            _trees.where((tree) => tree.category == category).toList();
        _markers = _createMarkers(filteredTrees);
      }
    });
  }

  void _showTreeDetail(TreeModel tree) {
    showDialog(
      context: context,
      builder: (context) => TreeDetailDialog(tree: tree),
    );
  }

  void _centerMap() {
    if (_trees.isNotEmpty) {
      final center = LatLng(
        _trees.map((t) => t.latitude).reduce((a, b) => a + b) / _trees.length,
        _trees.map((t) => t.longitude).reduce((a, b) => a + b) / _trees.length,
      );
      _mapController.move(center, 10);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Peta Lokasi Pohon'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _centerMap,
            icon: const Icon(Icons.center_focus_strong),
            tooltip: 'Tengahkan Peta',
          ),
        ],
      ),
      body: Column(
        children: [
          _buildCategoryFilter(),
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())
                : _buildMap(),
          ),
          _buildLegend(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _centerMap,
        backgroundColor: Colors.green[600],
        child: const Icon(Icons.my_location),
        tooltip: 'Lokasi Saya',
      ),
    );
  }

  Widget _buildCategoryFilter() {
    final categories = [
      'Semua',
      'Pohon Keras',
      'Pohon Cepat Tumbuh',
      'Pohon Pantai',
      'Pohon Rindang'
    ];

    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == _selectedCategory;

          return Container(
            margin: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (_) => _filterByCategory(category),
              backgroundColor: Colors.white,
              selectedColor: Colors.green[200],
              checkmarkColor: Colors.green[600],
              labelStyle: TextStyle(
                color: isSelected ? Colors.green[800] : Colors.grey[700],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMap() {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: LatLng(-6.2088, 106.8456), // Jakarta center
        initialZoom: 10,
        maxZoom: 18,
        minZoom: 3,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.adopsi_pohon',
          maxZoom: 18,
        ),
        MarkerLayer(
          markers: _markers,
        ),
        RichAttributionWidget(
          attributions: [
            TextSourceAttribution(
              'OpenStreetMap contributors',
              textStyle: TextStyle(
                fontSize: 10,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLegend() {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Legenda',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildLegendItem(
                'Tersedia',
                Colors.green[600]!,
                Icons.eco,
              ),
              const SizedBox(width: 24),
              _buildLegendItem(
                'Tidak Tersedia',
                Colors.red,
                Icons.block,
              ),
              const SizedBox(width: 24),
              _buildLegendItem(
                'Lokasi Pohon',
                Colors.blue[600]!,
                Icons.location_on,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Total pohon: ${_trees.length} | Ditampilkan: ${_markers.length}',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color, IconData icon) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white, size: 14),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }
}
