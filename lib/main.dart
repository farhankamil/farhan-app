import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Farhan app',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Farhan app'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  /// Menggunakan path internal storage
  final List<String> listFoto = [];

  final String nomorPolisi = "";
  final String initialNomorPolisi = '';
  String lokasiKendaraan = 'lokasi tidak ditemukan';

  @override
  void initState() {
    super.initState();
    getMetadata();
  }

  void validasiJumlahFoto() {
    if (listFoto == 5) {
      // menampilkan popup berhasil
    } else {
      // menampilkan popup gagal karena foto kurang dari 5
    }
  }

  // validasi untuk memastikan kilometer tidak samadengan nol
  // Agar data valid, bisa menggunakan package OCR yang nanti akan di generate ke string
  void validasiKilometerKendaran() {}

  //untuk validasi tanda tangan
  void tandaTangan() {}

  // Agar data valid, bisa menggunakan package OCR yang nanti akan di generate ke string
  // fungsi untuk mengecek angka dan huruf untuk form input sesuai format indonesia
  void checkNopolisi() {}

  //untuk melakukan pengecekan konesi internet
  void cekKoneksiInternet() {}

  //fungsi untuk save data ketika terkoneksi internet
  void formDataSyncToApi() {}

  // simpan data ke local storage terlebih dahulu setelah input form selesai si validasi
  // untuk penyimpanan bisa menggunakan hive
  void saveDataToLocal() {}

  // latitude, longitude bisa menggunakan package geolocation (laptop harus terkoneksi internet untuk mendowdload package)
  // untuk mendapatkan metadata dari device latitude, longitude, timestamp
  void getMetadata() {
    // jika lokasi sudah di dapatkan dari package geolocation maka update variable yang sudah di inisialisasikan
    setState(() {
      lokasiKendaraan = 'ouput dari geolocation';
    });
  }

  // untuk auto save ketika user sedah menyelesaikan beberapa step /
  void autoSave() {}

  // kompresi foto agar tidak terlalu besar filenya karena
  void kompressFoto() {}

  // fungsi ini akan mentrigger saveDataToLocal atau jika sedang terkoneksi internet, bisa langsung kirim ke API
  void submitData() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            TextFormField(
              decoration: InputDecoration(labelText: 'Nomor Polisi'),
            ),
            const SizedBox(height: 10),

            TextFormField(decoration: InputDecoration(labelText: 'Kilometer')),
            const SizedBox(height: 10),

            //Widget untuk membuka kamera
            //untuk memfoto motor

            //Widget untuk membuka kamera
            //untuk memfoto speedometer
            //
            Text('foto yang anda kirim:'),
            Expanded(
              child: SizedBox(
                height: 50,

                child: Column(
                  children: [
                    Row(children: [
                        
                      ],
                    ),
                    Row(children: [
                        
                      ],
                    ),
                  ],
                ),
              ),
            ),

            TextFormField(
              decoration: InputDecoration(labelText: 'Kondisi Eksterior'),
            ),
            const SizedBox(height: 10),

            TextFormField(
              decoration: InputDecoration(labelText: 'Kondisi Mesin'),
            ),
            const SizedBox(height: 10),

            TextFormField(
              decoration: InputDecoration(labelText: 'Kilometer Saat Ini '),
            ),

            // lokasi kendaraan
            //
            const SizedBox(height: 10),
            Text(lokasiKendaraan),
            const SizedBox(height: 10),
            TextFormField(
              decoration: InputDecoration(labelText: 'Kilometer Saat Ini '),
            ),
            const SizedBox(height: 10),

            TextFormField(
              decoration: InputDecoration(labelText: 'Kilometer Saat Ini '),
            ),
            const SizedBox(height: 10),

            TextFormField(
              decoration: InputDecoration(labelText: 'Kilometer Saat Ini '),
            ),
          ],
        ),
      ),
    );
  }
}
