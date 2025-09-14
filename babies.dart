import 'package:flutter/material.dart';
import 'outfits_screen.dart';

class BabiesScreen extends StatelessWidget {
  const BabiesScreen({super.key});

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
          "Baby Collection",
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
                    colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFF59E0B).withOpacity(0.3),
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
                            'Baby Fashion',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Adorable & comfy for little ones',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.child_care,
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
                'Soft & safe outfits for your precious one',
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
                  "https://tse3.mm.bing.net/th/id/OIP.hQLOxNlWVmtrFoDc33AwewHaHa?pid=Api&P=0&h=180",
                  "https://tse3.mm.bing.net/th/id/OIP.jcCMSetGbiNebwy1lmesSwHaHa?pid=Api&P=0&h=180",
                  "https://tse2.mm.bing.net/th/id/OIP.wRqNTNz7_LmHZqowN_pt7wHaHa?pid=Api&P=0&h=180"
                ],
                Icons.wb_sunny,
                const Color(0xFFFB923C),
                const Color(0xFFFED7AA),
                'Light & Breathable',
              ),
              
              _buildWeatherCard(
                context, 
                "Rainy", 
                [
                  "https://tse3.mm.bing.net/th/id/OIP.X1FqkncB-cgGp8RrjuEEfAHaFc?pid=Api&P=0&h=180",
                  "https://tse3.mm.bing.net/th/id/OIP.N8ANh2JNw7thaaq48IrJgQHaLH?pid=Api&P=0&h=180",
                  "https://tse3.mm.bing.net/th/id/OIP.3Zipjl0d8h6w14P4jnmkOwHaJ3?pid=Api&P=0&h=180",
                ],
                Icons.umbrella,
                const Color(0xFF06B6D4),
                const Color(0xFFCFFAFE),
                'Dry & Cozy',
              ),
              
              _buildWeatherCard(
                context, 
                "Winter", 
                [
                  "https://tse1.mm.bing.net/th/id/OIP.JmXQgI7JLj_0OfwnOR6KvgHaLH?pid=Api&P=0&h=180",
                  "https://tse2.mm.bing.net/th/id/OIP.drRZ55iBBXBvSJP1KFTW_gHaHW?pid=Api&P=0&h=180",
                  "https://tse3.mm.bing.net/th/id/OIP.0VgmENT1XGoRihksU-4FCQHaFj?pid=Api&P=0&h=180"
                ],
                Icons.ac_unit,
                const Color(0xFF8B5CF6),
                const Color(0xFFE9D5FF),
                'Snug & Warm',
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
                categoryName: "Baby",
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