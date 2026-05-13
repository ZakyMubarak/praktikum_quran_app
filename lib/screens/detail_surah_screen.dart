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
          return Text('Detail Surah');
        },
      ),
    );
  }
}
