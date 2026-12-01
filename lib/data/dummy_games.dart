import 'package:flutter/material.dart';

import '../models/game.dart';

const List<Game> dummyGames = [
  Game(
    id: '1',
    name: 'Mobile Legends',
    category: 'MOBA',
    publisher: 'Moonton',
    description:
        'Mobile Legends: Bang Bang adalah game MOBA 5 lawan 5 yang dimainkan '
        'di ponsel. Pilih hero favoritmu, bekerja sama dengan tim, dan '
        'hancurkan base lawan dalam pertandingan yang singkat. Diamond dipakai '
        'untuk membeli skin, hero, dan item spesial.',
    imagePath: 'assets/images/ml.jpg',
    color: Color(0xFF534AB7),
    initials: 'ML',
    packages: [
      TopUpPackage('12 Diamond', 3000),
      TopUpPackage('59 Diamond', 15000),
      TopUpPackage('86 Diamond', 22000),
      TopUpPackage('172 Diamond', 44000),
    ],
  ),
  Game(
    id: '2',
    name: 'Arena of Valor',
    category: 'MOBA',
    publisher: 'Garena',
    description:
        'Arena of Valor adalah game MOBA 5 lawan 5 dengan pertarungan yang '
        'cepat dan banyak pilihan hero. Voucher dipakai untuk membeli hero, '
        'skin, dan item di dalam game.',
    imagePath: 'assets/images/aov.jpg',
    color: Color(0xFF185FA5),
    initials: 'AV',
    packages: [
      TopUpPackage('18 Voucher', 5000),
      TopUpPackage('90 Voucher', 25000),
      TopUpPackage('230 Voucher', 60000),
      TopUpPackage('460 Voucher', 120000),
    ],
  ),
  Game(
    id: '3',
    name: 'Honor of Kings',
    category: 'MOBA',
    publisher: 'Tencent Games',
    description:
        'Honor of Kings adalah game MOBA dengan pertarungan tim yang seru '
        'dan hero yang beragam. Token dipakai untuk membeli skin dan item '
        'eksklusif.',
    imagePath: 'assets/images/hok.jpg',
    color: Color(0xFFBA7517),
    initials: 'HK',
    packages: [
      TopUpPackage('80 Token', 16000),
      TopUpPackage('240 Token', 48000),
      TopUpPackage('400 Token', 80000),
      TopUpPackage('800 Token', 160000),
    ],
  ),
  Game(
    id: '4',
    name: 'Free Fire',
    category: 'Battle Royale',
    publisher: 'Garena',
    description:
        'Free Fire adalah game battle royale di mana puluhan pemain bertahan '
        'di sebuah pulau. Cari senjata, bertahan sampai akhir, dan jadi '
        'pemenang. Diamond dipakai untuk membeli karakter, skin, dan item.',
    imagePath: 'assets/images/ff.jpg',
    color: Color(0xFFD85A30),
    initials: 'FF',
    packages: [
      TopUpPackage('5 Diamond', 1500),
      TopUpPackage('70 Diamond', 10000),
      TopUpPackage('140 Diamond', 20000),
      TopUpPackage('355 Diamond', 50000),
    ],
  ),
  Game(
    id: '5',
    name: 'PUBG Mobile',
    category: 'Battle Royale',
    publisher: 'Tencent Games',
    description:
        'PUBG Mobile adalah game battle royale realistis. Terjun ke peta, '
        'cari perlengkapan, dan jadi yang terakhir bertahan. Unknown Cash (UC) '
        'dipakai untuk Royale Pass, skin senjata, dan outfit.',
    imagePath: 'assets/images/pubg.jpg',
    color: Color(0xFF854F0B),
    initials: 'PM',
    packages: [
      TopUpPackage('60 UC', 15000),
      TopUpPackage('325 UC', 75000),
      TopUpPackage('660 UC', 150000),
      TopUpPackage('1800 UC', 400000),
    ],
  ),
  Game(
    id: '6',
    name: 'Call of Duty Mobile',
    category: 'Battle Royale',
    publisher: 'Activision',
    description:
        'Call of Duty: Mobile menghadirkan mode multiplayer dan battle royale '
        'dalam satu aplikasi. CP (COD Points) dipakai untuk battle pass, skin '
        'senjata, dan operator.',
    imagePath: 'assets/images/codm.jpg',
    color: Color(0xFF3B6D11),
    initials: 'CD',
    packages: [
      TopUpPackage('80 CP', 10000),
      TopUpPackage('420 CP', 50000),
      TopUpPackage('880 CP', 100000),
      TopUpPackage('2200 CP', 250000),
    ],
  ),
  Game(
    id: '7',
    name: 'Genshin Impact',
    category: 'RPG',
    publisher: 'HoYoverse',
    description:
        'Genshin Impact adalah game RPG dunia terbuka. Jelajahi dunia Teyvat, '
        'kumpulkan karakter, dan selesaikan petualangan bersama temanmu. '
        'Genesis Crystal dipakai untuk mendapatkan item dan membuka wish.',
    imagePath: 'assets/images/genshin.jpg',
    color: Color(0xFF0F6E56),
    initials: 'GI',
    packages: [
      TopUpPackage('60 Genesis Crystal', 16000),
      TopUpPackage('330 Genesis Crystal', 79000),
      TopUpPackage('1090 Genesis Crystal', 249000),
      TopUpPackage('2240 Genesis Crystal', 479000),
    ],
  ),
  Game(
    id: '8',
    name: 'Honkai Star Rail',
    category: 'RPG',
    publisher: 'HoYoverse',
    description:
        'Honkai: Star Rail adalah game RPG berbasis giliran dengan petualangan '
        'antar bintang. Susun tim, pelajari kelemahan musuh, dan ikuti cerita '
        'yang panjang. Oneiric Shard dipakai untuk membeli item dan membuka '
        'warp.',
    imagePath: 'assets/images/hsr.jpg',
    color: Color(0xFF993556),
    initials: 'HS',
    packages: [
      TopUpPackage('60 Oneiric Shard', 16000),
      TopUpPackage('300 Oneiric Shard', 79000),
      TopUpPackage('980 Oneiric Shard', 249000),
      TopUpPackage('1980 Oneiric Shard', 479000),
    ],
  ),
];
