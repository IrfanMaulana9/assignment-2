import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String selectedCity = 'MEDAN';
  // Inisialisasi awal dengan pesan "Getting location..."
  String? userLocation = 'Getting location...'; 
  final List<String> cities = [
    'MEDAN',
    'JAKARTA',
    'BANDUNG',
    'SURABAYA',
    'YOGYAKARTA'
  ];

  final Map<String, List<String>> theatersByCity = {
    'MEDAN': ['XI CINEMA', 'PONDOK KELAPA 21', 'CGV', 'CINEPOLIS', 'CP MALL', 'HERMES'],
    'JAKARTA': ['CGV GRAND INDONESIA', 'CINEPOLIS SENAYAN', 'XXI SENAYAN', 'IMAX JAKARTA'],
    'BANDUNG': ['CGV BANDUNG', 'CINEPOLIS BANDUNG', 'XXI BANDUNG'],
    'SURABAYA': ['CGV SURABAYA', 'CINEPOLIS SURABAYA', 'XXI SURABAYA'],
    'YOGYAKARTA': ['CGV YOGYAKARTA', 'CINEPOLIS YOGYAKARTA'],
  };

  @override
  void initState() {
    super.initState();
    _getLocation();
  }

  // --- Fungsionalitas Lokasi (Geolocator) ---
  Future<void> _getLocation() async {
    try {
      final permission = await Geolocator.checkPermission();
      
      // 1. Meminta Izin
      if (permission == LocationPermission.denied) {
        final result = await Geolocator.requestPermission();
        if (result == LocationPermission.denied || result == LocationPermission.deniedForever) {
          setState(() {
            // Pesan error agar lebih menyerupai tampilan gambar
            userLocation = 'Error: No location permissions are defined in the ...'; 
          });
          return;
        }
      }

      // 2. Cek Layanan Lokasi Aktif
      final isServiceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!isServiceEnabled) {
        setState(() {
          userLocation = 'Error: Location services are disabled.';
        });
        return;
      }

      // 3. Dapatkan Posisi
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        userLocation =
            'Lat: ${position.latitude.toStringAsFixed(4)}, Lon: ${position.longitude.toStringAsFixed(4)}';
      });
    } catch (e) {
      // Penanganan error umum (misal, tidak ada koneksi)
      setState(() {
        userLocation = 'Error: No location permissions are defined in the ...';
      });
    }
  }
  
  // --- Widget Kustom untuk Setiap Item Teater ---
  Widget _buildTheaterCard(String theaterName) {
    // Mengganti ListTile menjadi Container/Card untuk mendapatkan efek "grid batas gambar"
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10), // Sudut melengkung
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 0,
              blurRadius: 3,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          title: Text(
            theaterName,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: Colors.black87,
            ),
          ),
          trailing: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          onTap: () {
            // Aksi saat Card teater ditekan
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Warna primary Anda adalah 0xFF2C3E50 (Biru tua)
    const primaryColor = Color(0xFF2C3E50);
    const accentColor = Colors.cyan; // Digunakan untuk teks THEATER dan ikon lokasi

    return Scaffold(
      backgroundColor: Colors.grey[50], // Latar belakang body agak putih keabuan
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'THEATER',
          style: TextStyle(
            color: accentColor, // Warna teks 'THEATER' (sama dengan gambar)
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. City Selector (Dropdown) - Dibuat mirip Card
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                   BoxShadow(
                    color: Colors.grey.withOpacity(0.15),
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: const Offset(0, 2), 
                  ),
                ],
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedCity,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down, color: primaryColor),
                  items: cities.map((String city) {
                    return DropdownMenuItem<String>(
                      value: city,
                      child: Row(
                        children: [
                          const Icon(Icons.location_on, color: primaryColor, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            city,
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedCity = newValue!;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),

            // 2. Current Location Display (Kotak Error/Status)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white, // Latar belakang putih
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                   BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 0,
                    blurRadius: 3,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Ikon Lokasi (Sesuai dengan Gambar)
                  Icon(Icons.my_location, color: accentColor, size: 20), 
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      userLocation ?? 'Location not available',
                      style: const TextStyle(fontSize: 14, color: Colors.black87),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 3. Theater List (Menggunakan _buildTheaterCard)
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: theatersByCity[selectedCity]?.length ?? 0,
              itemBuilder: (context, index) {
                final theater = theatersByCity[selectedCity]![index];
                return _buildTheaterCard(theater); 
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Tidak ada controller yang perlu di-dispose di sini
    super.dispose();
  }
}