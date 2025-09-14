import 'package:flutter/material.dart';
import 'outfits_screen.dart';

class WomenScreen extends StatelessWidget {
  const WomenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.arrow_back_ios, size: 18),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Women's Collection",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFEC4899), Color(0xFFBE185D)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFEC4899).withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Women\'s Fashion',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Elegant styles for every season',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.woman,
                      color: Colors.white,
                      size: 48,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              const Text(
                'Choose Weather Type',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Select weather condition to see matching outfits',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Weather Cards
              _buildWeatherCard(
                context, 
                "Sunny", 
                [
                  "https://tse2.mm.bing.net/th/id/OIP.3tsC0IQTQNGkHdKgiPmYyAHaHa?pid=Api&P=0&h=180",
                  "https://tse2.mm.bing.net/th/id/OIP.AyBDxXundse57uUqE_0_ugHaHa?pid=Api&P=0&h=180",
                  "https://tse3.mm.bing.net/th/id/OIP.eVXDjps8qEIj23ZGqFj2VQHaK9?pid=Api&P=0&h=180"
                ],
                Icons.wb_sunny,
                const Color(0xFFFB923C),
                const Color(0xFFFED7AA),
                'Breezy & Chic',
              ),
              
              _buildWeatherCard(
                context, 
                "Rainy", 
                [
                  "https://tse2.mm.bing.net/th/id/OIP.NEnXaK06gPKg6vZdO7-opwHaJ3?pid=Api&P=0&h=180",
                  "https://tse3.mm.bing.net/th/id/OIP.VCMCjDnbxJjLcM29rOn_4wHaLT?pid=Api&P=0&h=180",
                  "https://tse1.mm.bing.net/th/id/OIP.ldb1X0HWDloPK7DboEnhggHaLH?pid=Api&P=0&h=180"
                ],
                Icons.umbrella,
                const Color(0xFF06B6D4),
                const Color(0xFFCFFAFE),
                'Stylish & Protected',
              ),
              
              _buildWeatherCard(
                context, 
                "Winter", 
                [
                  "https://tse3.mm.bing.net/th/id/OIP.r3XQKKoEVvl6vLc_4gL1CQAAAA?pid=Api&P=0&h=180",
                  "https://tse3.mm.bing.net/th/id/OIP.jxV08-CkcaYHou6E38pmygHaP4?pid=Api&P=0&h=180",
                  "https://tse2.mm.bing.net/th/id/OIP.DMJYA2-EFxL6D3X9BKpfaQHaJn?pid=Api&P=0&h=180"
                ],
                Icons.ac_unit,
                const Color(0xFF8B5CF6),
                const Color(0xFFE9D5FF),
                'Cozy & Fashionable',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherCard(
    BuildContext context,
    String weather,
    List<String> outfitImages,
    IconData icon,
    Color primaryColor,
    Color backgroundColor,
    String description,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => OutfitsScreen(
                weather: weather,
                outfitImages: outfitImages,
                categoryName: "Women's",
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: primaryColor.withOpacity(0.3),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.1),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  color: primaryColor,
                  size: 32,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$weather Weather',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${outfitImages.length} outfits available',
                      style: TextStyle(
                        fontSize: 12,
                        color: primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}