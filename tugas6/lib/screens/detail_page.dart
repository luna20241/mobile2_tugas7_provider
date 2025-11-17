import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String judul;
  final String gambar;

  const DetailPage({
    super.key,
    required this.judul,
    required this.gambar,
  });

  String getDeskripsi() {
    switch (judul) {

      case 'Harimau':
        return 'Harimau adalah kucing terbesar di dunia. Mereka memiliki garis loreng yang unik pada tubuhnya.';

      case 'Gajah':
        return 'Gajah adalah hewan darat terbesar dengan belalai panjang yang digunakan untuk makan dan minum.';

      case 'Panda':
        return 'Panda adalah hewan asal Tiongkok yang terkenal karena makanannya yaitu bambu.';

      case 'Serigala':
        return 'Serigala adalah hewan karnivora yang hidup berkelompok dan dikenal dengan suara lolongannya.';

      case 'Singa':
        return 'Singa adalah predator kuat yang disebut sebagai raja hutan, meski tidak tinggal di hutan.';

      case 'Koala':
        return 'Koala adalah hewan berkantung dari Australia yang gemar makan daun eucalyptus.';

      case 'Kangguru':
        return 'Kangguru adalah hewan berkantung yang terkenal dengan kemampuan melompat sangat jauh.';

      case 'Rubah':
        return 'Rubah memiliki bulu kemerahan dan terkenal cerdik serta lincah.';

      case 'Zebra':
        return 'Zebra dikenal dengan corak belang hitam-putih yang unik pada tubuhnya.';

      case 'Beruang Coklat':
        return 'Beruang coklat adalah hewan omnivora besar yang hidup di daerah hutan dan pegunungan.';

      default:
        return 'Deskripsi belum tersedia untuk objek ini.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(judul),
        backgroundColor: Color.fromARGB(255, 35, 6, 86),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              gambar,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            Text(
              judul,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                getDeskripsi(),
                textAlign: TextAlign.justify,
                style: const TextStyle(fontSize: 16),
              ),
            )
          ],
        ),
      ),
    );
  }
}