import 'package:flutter/material.dart';

class TopRatedProvidersWidget extends StatelessWidget {
  final bool isTablet;

  const TopRatedProvidersWidget({Key? key, required this.isTablet})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // بيانات مؤقتة للمزودين
    final List<Map<String, dynamic>> providers = [
      {
        'name': 'John Smith',
        'specialty': 'Plumbing Specialist',
        'rating': 4.9,
        'jobs': 156,
        'reviews': 124,
        'image': 'https://via.placeholder.com/60/3498db/ffffff?text=JS',
      },
      {
        'name': 'Sarah Johnson',
        'specialty': 'Electrical Specialist',
        'rating': 4.8,
        'jobs': 142,
        'reviews': 98,
        'image': 'https://via.placeholder.com/60/e74c3c/ffffff?text=SJ',
      },
      {
        'name': 'Michael Brown',
        'specialty': 'Cleaning Specialist',
        'rating': 4.7,
        'jobs': 128,
        'reviews': 86,
        'image': 'https://via.placeholder.com/60/2ecc71/ffffff?text=MB',
      },
      {
        'name': 'Anna Williams',
        'specialty': 'Painting Specialist',
        'rating': 4.9,
        'jobs': 168,
        'reviews': 112,
        'image': 'https://via.placeholder.com/60/f39c12/ffffff?text=AW',
      },
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isTablet ? 30 : 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Top-Rated Providers',
            style: TextStyle(
              fontSize: isTablet ? 34 : 30,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Meet our highly rated and trusted service professionals',
            style: TextStyle(
              fontSize: isTablet ? 16 : 14,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 20),

          // --- Grid of Providers ---
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isTablet ? 2 : 1,
              crossAxisSpacing: 16,
              mainAxisSpacing: 20,
              childAspectRatio: 1.3,
            ),
            itemCount: providers.length,
            itemBuilder: (context, index) {
              final provider = providers[index];
              return Card(
                color: Colors.white,
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Avatar + Verified Badge
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(provider['image']),
                          ),
                          Spacer(),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.green[100],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Verified',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.green[700],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Text(
                        provider['name'],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        provider['specialty'],
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      SizedBox(height: 12),
                      // Rating & Jobs
                      Row(
                        children: [
                          Icon(Icons.star, size: 16, color: Color(0xFF8B5CF6)),
                          SizedBox(width: 4),
                          Text(
                            '${provider['rating']}',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 12),
                          Icon(Icons.work, size: 16, color: Color(0xFF8B5CF6)),
                          SizedBox(width: 4),
                          Text('${provider['jobs']}'),
                        ],
                      ),
                      SizedBox(height: 8),
                      // Star Rating
                      Row(
                        children: [
                          for (int i = 0; i < 5; i++)
                            Icon(
                              i < 4 ? Icons.star : Icons.star_border,
                              size: 16,
                              color: i < 4 ? Colors.yellow : Colors.grey,
                            ),
                          SizedBox(width: 8),
                          Text('(${provider['reviews']} reviews)'),
                        ],
                      ),
                      SizedBox(height: 16),
                      // Buttons
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Color(0xFF8B5CF6),
                                padding: EdgeInsets.symmetric(vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Text('View Profile'),
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF8B5CF6),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Text('Book Now'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // --- View All Button ---
          SizedBox(height: 20),
          Align(
            alignment: Alignment.center,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF8B5CF6),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text('View All Providers'),
            ),
          ),
        ],
      ),
    );
  }
}