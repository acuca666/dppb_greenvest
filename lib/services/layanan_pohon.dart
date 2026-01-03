import '../models/model_pohon.dart';
import '../models/model_emisi.dart';

class TreeService {
  static const String baseUrl = 'https://api.perhutani.go.id'; // Example URL
  
  // Sample data for demonstration
  static List<TreeModel> getSampleTrees() {
    return [
      TreeModel(
        id: '1',
        name: 'Pohon Jati',
        scientificName: 'Tectona grandis',
        description: 'Pohon jati adalah pohon yang kuat dan tahan lama, sangat baik untuk penyerapan CO2.',
        price: 150000,
        imageUrl: 'assets/images/jati.jpeg',
        co2Absorption: 22.0,
        oxygenProduction: 16.0,
        location: 'Kebun Raya Bogor',
        latitude: -6.5950,
        longitude: 106.8168,
        category: 'Pohon Keras',
        minAge: 5,
        maxAge: 100,
        benefits: ['Penyerap CO2 tinggi', 'Kayu berkualitas', 'Naungan'],
        isAvailable: true,
        perhutaniId: 'JAT001',
      ),
      TreeModel(
        id: '2',
        name: 'Pohon Mahoni',
        scientificName: 'Swietenia mahagoni',
        description: 'Pohon mahoni memiliki daun lebat yang efektif menyerap polusi udara.',
        price: 120000,
        imageUrl: 'assets/images/mahoni.jpeg',
        co2Absorption: 18.5,
        oxygenProduction: 14.0,
        location: 'Taman Nasional Gunung Gede',
        latitude: -6.7846,
        longitude: 107.0037,
        category: 'Pohon Keras',
        minAge: 3,
        maxAge: 80,
        benefits: ['Penyerap polusi', 'Kayu premium', 'Penghijauan'],
        isAvailable: true,
        perhutaniId: 'MAH002',
      ),
      TreeModel(
        id: '3',
        name: 'Pohon Sengon',
        scientificName: 'Albizia chinensis',
        description: 'Pohon sengon cepat tumbuh dan sangat baik untuk reboisasi.',
        price: 75000,
        imageUrl: 'assets/images/sengon.jpeg',
        co2Absorption: 15.0,
        oxygenProduction: 12.0,
        location: 'Hutan Lindung Angke',
        latitude: -6.1234,
        longitude: 106.7890,
        category: 'Pohon Cepat Tumbuh',
        minAge: 2,
        maxAge: 25,
        benefits: ['Cepat tumbuh', 'Tanah subur', 'Pencegah erosi'],
        isAvailable: true,
        perhutaniId: 'SEN003',
      ),
      TreeModel(
        id: '4',
        name: 'Pohon Cemara',
        scientificName: 'Casuarina equisetifolia',
        description: 'Pohon cemara sangat baik untuk pesisir pantai dan penahan angin.',
        price: 100000,
        imageUrl: 'assets/images/cemara.jpeg',
        co2Absorption: 20.0,
        oxygenProduction: 15.0,
        location: 'Pantai Ancol',
        latitude: -6.1256,
        longitude: 106.8334,
        category: 'Pohon Pantai',
        minAge: 3,
        maxAge: 60,
        benefits: ['Tahan garam', 'Penahan angin', 'Penghijauan pantai'],
        isAvailable: true,
        perhutaniId: 'CEM004',
      ),
      TreeModel(
        id: '5',
        name: 'Pohon Trembesi',
        scientificName: 'Samanea saman',
        description: 'Pohon trembesi atau ki hujan memiliki kanopi yang luas untuk penyerapan CO2 maksimal.',
        price: 200000,
        imageUrl: 'assets/images/trembesi.jpeg',
        co2Absorption: 28.5,
        oxygenProduction: 20.0,
        location: 'Monas Jakarta',
        latitude: -6.1751,
        longitude: 106.8650,
        category: 'Pohon Rindang',
        minAge: 5,
        maxAge: 150,
        benefits: ['Kanopi luas', 'Penyerap CO2 tertinggi', 'Naungan maksimal'],
        isAvailable: true,
        perhutaniId: 'TRE005',
      ),
    ];
  }

  static List<EmissionModel> getEmissionFactors() {
    return [
      // Transportasi
      EmissionModel(
        id: 'mobil',
        category: 'transportasi',
        activity: 'Mobil Pribadi',
        emissionFactor: 0.12,
        unit: 'km',
        icon: '🚗',
        description: 'Emisi dari penggunaan mobil pribadi',
      ),
      EmissionModel(
        id: 'motor',
        category: 'transportasi',
        activity: 'Motor',
        emissionFactor: 0.06,
        unit: 'km',
        icon: '🏍️',
        description: 'Emisi dari penggunaan motor',
      ),
      EmissionModel(
        id: 'bus',
        category: 'transportasi',
        activity: 'Bus',
        emissionFactor: 0.08,
        unit: 'km',
        icon: '🚌',
        description: 'Emisi dari penggunaan transportasi umum bus',
      ),
      EmissionModel(
        id: 'pesawat',
        category: 'transportasi',
        activity: 'Pesawat',
        emissionFactor: 0.25,
        unit: 'km',
        icon: '✈️',
        description: 'Emisi dari perjalanan udara',
      ),

      // Energi Rumah Tangga
      EmissionModel(
        id: 'listrik',
        category: 'rumah_tangga',
        activity: 'Listrik',
        emissionFactor: 0.0006,
        unit: 'kWh',
        icon: '💡',
        description: 'Emisi dari penggunaan listrik PLN',
      ),
      EmissionModel(
        id: 'gas',
        category: 'rumah_tangga',
        activity: 'Gas LPG',
        emissionFactor: 2.98,
        unit: 'kg',
        icon: '🔥',
        description: 'Emisi dari penggunaan gas LPG',
      ),
      EmissionModel(
        id: 'air',
        category: 'rumah_tangga',
        activity: 'Air PDAM',
        emissionFactor: 0.0003,
        unit: 'm³',
        icon: '💧',
        description: 'Emisi dari penggunaan air PDAM',
      ),

      // Konsumsi
      EmissionModel(
        id: 'daging',
        category: 'konsumsi',
        activity: 'Daging Merah',
        emissionFactor: 27.0,
        unit: 'kg',
        icon: '🥩',
        description: 'Emisi dari konsumsi daging merah',
      ),
      EmissionModel(
        id: 'sayur',
        category: 'konsumsi',
        activity: 'Sayuran',
        emissionFactor: 2.0,
        unit: 'kg',
        icon: '🥬',
        description: 'Emisi dari konsumsi sayuran',
      ),
      EmissionModel(
        id: 'plastik',
        category: 'konsumsi',
        activity: 'Plastik Sekali Pakai',
        emissionFactor: 6.0,
        unit: 'kg',
        icon: '🛍️',
        description: 'Emisi dari penggunaan plastik sekali pakai',
      ),
    ];
  }

  static Future<List<TreeModel>> getAllTrees() async {
    // In real app, this would fetch from API
    await Future.delayed(const Duration(seconds: 1));
    return getSampleTrees();
  }

  static Future<TreeModel?> getTreeById(String id) async {
    final trees = await getAllTrees();
    try {
      return trees.firstWhere((tree) => tree.id == id);
    } catch (e) {
      return null;
    }
  }

  static Future<List<TreeModel>> getTreesByCategory(String category) async {
    final trees = await getAllTrees();
    return trees.where((tree) => tree.category == category).toList();
  }

  static Future<List<TreeModel>> searchTrees(String query) async {
    final trees = await getAllTrees();
    return trees.where((tree) =>
      tree.name.toLowerCase().contains(query.toLowerCase()) ||
      tree.scientificName.toLowerCase().contains(query.toLowerCase()) ||
      tree.description.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  static List<TreeRecommendation> getTreeRecommendations(double totalEmission) {
    final trees = getSampleTrees();
    final recommendations = <TreeRecommendation>[];
    
    // Sort trees by CO2 absorption (highest first)
    final sortedTrees = List<TreeModel>.from(trees)
      ..sort((a, b) => b.co2Absorption.compareTo(a.co2Absorption));

    double remainingEmission = totalEmission;
    
    for (final tree in sortedTrees) {
      if (remainingEmission <= 0) break;
      
      final treesNeeded = (remainingEmission / tree.co2Absorption).ceil();
      final absorptionCapacity = treesNeeded * tree.co2Absorption;
      
      recommendations.add(TreeRecommendation(
        tree: tree,
        quantity: treesNeeded,
        absorptionCapacity: absorptionCapacity,
        reason: _getRecommendationReason(tree, treesNeeded),
      ));
      
      remainingEmission -= absorptionCapacity;
    }

    return recommendations.take(5).toList(); // Return top 5 recommendations
  }

  static String _getRecommendationReason(TreeModel tree, int quantity) {
    if (tree.co2Absorption >= 25) {
      return 'Pohon ini memiliki kapasitas penyerapan CO2 tertinggi, cocok untuk mengkompensasi emisi Anda.';
    } else if (tree.co2Absorption >= 20) {
      return 'Pohon ini sangat efektif menyerap CO2 dan memberikan manfaat lingkungan maksimal.';
    } else if (tree.price <= 100000) {
      return 'Pilihan ekonomis yang tetap efektif untuk mengurangi jejak karbon Anda.';
    } else {
      return 'Pohon ini memberikan keseimbangan antara efektivitas penyerapan CO2 dan biaya.';
    }
  }

  static String getEmissionAdvice(double totalEmission) {
    if (totalEmission < 100) {
      return 'Emisi Anda relatif rendah! Pertahankan gaya hidup ramah lingkungan dan adopsi beberapa pohon untuk netralisasi.';
    } else if (totalEmission < 500) {
      return 'Emisi Anda sedang. Pertimbangkan untuk mengurangi penggunaan kendaraan pribadi dan adopsi pohon untuk kompensasi.';
    } else if (totalEmission < 1000) {
      return 'Emisi Anda cukup tinggi. Disarankan untuk mengadopsi beberapa pohon dan mengurangi aktivitas yang menghasilkan emisi tinggi.';
    } else {
      return 'Emisi Anda sangat tinggi! Segera adopsi banyak pohon dan ubah gaya hidup untuk mengurangi jejak karbon Anda.';
    }
  }

  static int calculateTreesNeeded(double totalEmission) {
    final trees = getSampleTrees();
    final avgAbsorption = trees.map((t) => t.co2Absorption).reduce((a, b) => a + b) / trees.length;
    return (totalEmission / avgAbsorption).ceil();
  }
}