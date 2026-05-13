import 'package:flutter/material.dart';
import 'package:praktikum_android/providers/providers.dart';
import 'package:provider/provider.dart';

class DetailSurahScreen extends StatelessWidget {
  final int surahNumber;
  const DetailSurahScreen({super.key, required this.surahNumber});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SurahProvider>(
        context,
        listen: false,
      ).fetchSurahDetail(surahNumber);
    });

    return Scaffold(
      appBar: AppBar(
        title: Consumer<SurahProvider>(
          builder: (context, provider, child) {
            if (provider.selectedSurah != null) {
              return Text(
                '${provider.selectedSurah!.nomor} (${provider.selectedSurah!.nama ?? 'Tidak Diketahui'})',
              );
            }
            return Text('Detail Surah');
          },
        ),
        backgroundColor: Colors.green[800],
        foregroundColor: Colors.white,
      ),
      body: Consumer<SurahProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.selectedSurah == null) {
            return Center(child: CircularProgressIndicator());
          }
          if (provider.errorMessage.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red),
                  SizedBox(height: 16),
                  Text(
                    provider.errorMessage,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.red),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      provider.fetchSurahDetail(surahNumber);
                    },
                    child: Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }
          if (provider.selectedSurah == null) {
            return Center(child: Text('Tidak ada data surah'));
          }
          final surah = provider.selectedSurah!;

          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: Colors.green[100],
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Center(
                                  child: Text(
                                    surah.nomor.toString(),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green[800],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      surah.nama ?? 'Tidak Diketahui',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    Text(
                                      surah.namaLatin ?? 'Tidak Diketahui',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          Row(
                            children: [
                              _buildInfoChip(
                                surah.jumlahAyat.toString(),
                                'Ayat',
                              ),
                              SizedBox(width: 8),
                              _buildInfoChip(
                                surah.tempatTurun ?? 'Tidak Diketahui',
                                'Tempat Turun',
                              ),
                              SizedBox(width: 8),
                              _buildInfoChip(
                                surah.arti ?? 'Tidak Diketahui',
                                'Arti',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ini widget
  Widget _buildInfoChip(String label, String description) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green[200]!),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
          ),
          Text(description, style: TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }
}
