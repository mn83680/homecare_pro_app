class CityRegionData {
  // ✅ خريطة بأسماء المدن الإنجليزية والمناطق التابعة لها
  static const Map<String, List<String>> citiesWithRegions = {
    'Damascus': [
      'Old Damascus',
      'Al-Midan',
      'Al-Shaghour',
      'Sarouja',
      'Al-Qanawat'
    ],
    'Aleppo': [
      'Old Aleppo',
      'Al-Jdeydeh',
      'Al-Aziziyah',
      'Al-Sabil',
    ],
    'Homs': [
      'Old Homs',
      'Al-Waer',
      'Al-Hamidiyah',
      'Al-Khaldiyah',
    ],
    'Latakia': [
      'Al-Ziraa',
      'Al-Awqaf',
      'Al-Tabiyat',
      'American Quarter'
    ],
    'Hama': [
      'Old Hama',
      'Al-Hadir',
      'Al-Madina',
      'Al-Souk',
    ],
    'Tartus': [
      'Al-Karnak',
      'Al-Hamidiyah',
      'Al-Mashrou',
      'Al-Bassel',
    ],
    'Deir ez-Zor': [
      'Al-Joura',
      'Al-Qusour',
      'Al-Ummal',
      'Al-Rushdiyah'
    ],
    'Al-Hasakah': [
      'Al-Nashwa',
      'Al-Aziziyah',
      'Al-Salihiyah',
      'Al-Mufti'
    ],
    'Raqqa': [
      'Al-Thawrah',
      'Al-Mansour',
      'Al-Andalus',
      'Al-Tamin'
    ],
    'Daraa': [
      'Daraa Al-Balad',
      'Daraa Al-Mahatta',
      'Al-Sahari',
      'Al-Kashef'
    ],
  };

  static List<String> getRegionsForCity(String city) {
    return citiesWithRegions[city] ?? [];
  }
}