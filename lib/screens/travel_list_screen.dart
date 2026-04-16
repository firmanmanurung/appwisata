import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/travel_destination.dart';
import '../widgets/travel_card.dart';
import 'travel_detail_screen.dart';

class TravelListScreen extends StatelessWidget {
  const TravelListScreen({super.key});

  // 1. Perbaikan: Pastikan ID setiap destinasi unik 
  static List<TravelDestination> destinations = [
    TravelDestination(
      id: 1,
      name: 'Pantai Selat Baru',
      location: 'Bantan, Bengkalis, Riau',
      description: 'Pantai Selat Baru di Kecamatan Bantan, Bengkalis, Riau, adalah destinasi wisata bahari unggulan yang berjarak sekitar 17 km atau 30-45 menit dari pusat Kota Bengkalis. Pantai ini populer dengan pemandangan Selat Malaka, pasir kuning, rimbunnya pohon kelapa, serta menjadi lokasi pesta pantai tahunan.',
      price: 5000,
      imagePath: 'assets/images/pantai_selat_baru.jpg',
      rating: 4.5,
    ),
    TravelDestination(
      id: 2, // Perbaikan: ID harus unik agar animasi Hero tidak error 
      name: 'Pantai Beting Aceh',
      location: 'Rupat, Bengkalis, Riau',
      description: 'Pulau Beting Aceh merupakan pulau kecil dengan luas sekitar dua hektar di Rupat Utara, Kabupaten Bengkalis, Riau. Pulau Beting Aceh memiliki panorama indah dan unik, saat air laut surut pengunjung dapat melihat hamparan pasir putih yang dikelilingi lautan biru.',
      price: 10000,
      imagePath: 'assets/images/pantai_beting_aceh.jpg',
      rating: 4.5,
    ),
    TravelDestination(
      id: 3, 
      name: 'Pantai Lapin',
      location: 'Rupat Utara, Bengkalis, Riau',
      description: 'Pantai Lapin merupakan salah satu pantai favorit di Pulau Rupat yang menyuguhkan garis pantai yang panjang dan landai dengan pasir putih yang bersih. Pantai ini menjadi pusat kegiatan wisata di Rupat Utara, di mana pengunjung dapat menikmati kuliner khas laut, bermain air, atau sekadar menikmati matahari terbenam yang memukau di tepi Selat Malaka.',
      price: 10000,
      imagePath: 'assets/images/pantai_lapin.jpeg',
      rating: 4.6,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // [cite: 159]
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20.w), // [cite: 163]
          children: [
            SizedBox(height: 20.h),
            
            // --- CUSTOM HEADER SECTION --- [cite: 166]
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Jelajahi Wisata",
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2D3436),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  "Temukan keindahan alam di sekitar Anda",
                  style: TextStyle(
                    fontSize: 14.sp, 
                    color: Colors.grey[600],
                  ),
                ),
                // Pembatas Dekoratif [cite: 184]
                Container(
                  margin: EdgeInsets.symmetric(vertical: 20.h),
                  height: 4.h,
                  width: 40.w,
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ],
            ),

            // --- SECTION DESTINASI POPULER --- [cite: 193, 194]
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Destinasi Populer",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton(
                  onPressed: () {}, 
                  child: const Text("Lihat Semua"), // Perbaikan spasi teks 
                ),
              ],
            ),
            SizedBox(height: 10.h),

            // --- LIST DATA WISATA --- [cite: 212]
            // Menggunakan spread operator (...) untuk merender list widget [cite: 214]
            ...destinations.map((destination) {
              return TravelCard(
                destination: destination,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TravelDetailScreen(destination: destination),
                  ),
                ),
              );
            }).toList(),
            
            SizedBox(height: 20.h), // Padding bawah [cite: 226]
          ],
        ),
      ),
    );
  }
}