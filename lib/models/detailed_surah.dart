import 'package:praktikum_android/models/ayah.dart';
import 'package:praktikum_android/models/surah.dart';

class DetailedSurah extends Surah {
  final List<Ayah> ayah;

  DetailedSurah({
    required super.nomor,
    required super.nama,
    required super.namaLatin,
    required super.jumlahAyat,
    required super.tempatTurun,
    required super.arti,
    required super.deskripsi,
    required super.audioFull,
    required this.ayah,
  });

  factory DetailedSurah.fromJson(Map<String, dynamic> json) {
    return DetailedSurah(
      nomor: json['nomor'] as int? ?? 0,
      nama: json['nama'] as String? ?? '',
      namaLatin: json['nama_latin'] as String? ?? '',
      jumlahAyat: json['jumlahAyat'] as int? ?? 0,
      tempatTurun: json['tempatTurun'] as String? ?? '',
      arti: json['arti'] as String? ?? '',
      deskripsi: json['deskripsi'] as String? ?? '',
      audioFull:
          (json['audio_full'] as Map<String, dynamic>?)
              ?.map((key, value) => MapEntry(key, value.toString()))
              ?.cast<String, String>() ??
          {},
      ayah:
          (json['ayah'] as List<dynamic>?)
              ?.map((ayah) => Ayah.fromJson(ayah as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'nomor': nomor,
      'nama': nama,
      'nama_latin': namaLatin,
      'jumlahAyat': jumlahAyat,
      'tempatTurun': tempatTurun,
      'arti': arti,
      'deskripsi': deskripsi,
      'audio_full': audioFull,
      'ayah': ayah.map((ayah) => ayah.toJson()).toList(),
    };
  }
}
