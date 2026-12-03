/// Quran reciters streamed from EveryAyah.com (per-ayah MP3 files).
/// The licence for redistribution in a commercial app must be confirmed per
/// reciter before release (see docs/ARCHITECTURE.md, missing integrations).
class Reciter {
  const Reciter(this.id, this.name, this.folder);
  final String id;
  final String name;
  final String folder;
}

const reciters = [
  Reciter('alafasy', 'Mishary Rashid Alafasy', 'Alafasy_128kbps'),
  Reciter('husary', 'Mahmoud Khalil Al-Husary', 'Husary_128kbps'),
  Reciter('abdulbasit', 'Abdul Basit Abdus Samad (Murattal)', 'Abdul_Basit_Murattal_192kbps'),
  Reciter('minshawy', 'Mohamed Siddiq Al-Minshawi (Murattal)', 'Minshawy_Murattal_128kbps'),
  Reciter('sudais', 'Abdurrahman As-Sudais', 'Abdurrahmaan_As-Sudais_192kbps'),
];

const audioHost = 'https://everyayah.com/data';

Reciter reciterById(String id) => reciters.firstWhere((r) => r.id == id, orElse: () => reciters.first);

/// e.g. https://everyayah.com/data/Alafasy_128kbps/002255.mp3
Uri ayahAudioUrl(Reciter r, int surah, int ayah) =>
    Uri.parse('$audioHost/${r.folder}/${surah.toString().padLeft(3, '0')}${ayah.toString().padLeft(3, '0')}.mp3');

/// Playlist of (surah, ayah) entries for [surah] from [fromAyah], with each
/// ayah repeated [repeat] times.
List<(int, int)> buildPlaylist(int surah, int fromAyah, int ayahCount, int repeat) => [
      for (var a = fromAyah.clamp(1, ayahCount); a <= ayahCount; a++)
        for (var r = 0; r < repeat.clamp(1, 10); r++) (surah, a),
    ];
