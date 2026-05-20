import 'package:flutter/material.dart';
import 'package:praktikum_android/models/models.dart';
import 'package:praktikum_android/providers/providers.dart';
import 'package:provider/provider.dart';

class ListSurahScreen extends StatelessWidget {
  const ListSurahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Surah'),
        backgroundColor: Colors.green[800],
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Consumer<SurahProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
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
                      provider.fetchSurahList();
                    },
                    child: Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: provider.surahList.length,
            itemBuilder: (context, index) {
              Surah surah = provider.surahList[index];
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  contentPadding: EdgeInsets.all(16),
                  leading: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.green[100],
                      borderRadius: BorderRadius.circular(25),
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

                  title: Text(
                    surah.nama,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${surah.namaLatin} . ${surah.jumlahAyat} ayat . ${surah.tempatTurun} . ${surah.arti}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/surah-detail',
                      arguments: surah.nomor,
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
