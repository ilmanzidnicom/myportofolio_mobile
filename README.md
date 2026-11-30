Nama : Ilman Zidni

NPM : 2506621951

Kelas : PBP B

# Instruksi Setup

1. Clone repository:
   ```bash
   git clone https://github.com/ilmanzidnicom/myportofolio_mobile.git
   cd myportofolio_mobile
   ```

2. Install Flutter SDK sesuai versi proyek:
   ```bash
   fvm install
   ```

3. Install dependencies:
   ```bash
   fvm flutter pub get
   ```

4. Generate JSON serialization code:
   ```bash
   fvm dart run build_runner build --delete-conflicting-outputs
   ```

5. Run the application:
   ```bash
   fvm flutter run -d chrome --dart-define=API_BASE_URL=https://ilman-zidni-myportofolio.pws.cs.ui.ac.id
   ```

## Backend

- **Backend Repository:** https://github.com/ilmanzidnicom/myportofolio
- **Deployed API:** https://ilman-zidni-myportofolio.pws.cs.ui.ac.id/api/v1/

# Tugas

## Tugas 7

1. *Widget Tree* adalah stuktur data hierarkis yang menentukan di mana setiap elemen harus ditempatkan. Elemen di flutter direpresentasikan sebagai widget. Widget dapat memiliki *parent* dan *child*, sehingga membentuk suatu struktur data *Tree*. Konsep struktur data elemen hierarkis ini mirip HTML.

Sebagai Perbandingan:
```HTML
<!-- HTML -->
<div class="container">
    <h1>Sebuah Judul</h1>
    <p>Sebuah paragraf...</p>
</div>
```

```dart
// Dart (using Flutter)
Container(
  child: Column(
    children: [
      Text('Sebuah Judul'),
      Text('Sebuah paragraf...'),
    ],
  ),
)
```
2. Widget yang dipakai dalam proyek ini adalah:
    1. Untuk layout/tata letak:
        1. Scaffold
        2. AppBar
        3. Padding
        4. Column
        5. Row
        6. Center
        7. Container
        8. SizedBox
        9. GridView.count
    2. Untuk teks dan informasi
        1. Text
        2. Icon
        3. Card
        4. Material
        5. InfoCard (Custom)
        6. ItemCard (Custom)
    3. Untuk interaksi user dan notifikasi (semacam toast)
        1. InkWell
        2. SnackBar
        3. ScaffoldMessenger
3. MaterialApp adalah widget yang umumnya dijadikan sebagai konfigurasi/*parent*/*root widget* utama dalam aplikasi Flutter. MaterialApp menggunakan Material Design yang dirancang/didesain oleh Google. Widget ini umumnya digunakan sebagai *root widget* karena memungkinkan *child widgets*-nya untuk mewarisi properti-properti dan konfigurasi dari *root widget* dan menjadikannya sebagai fondasi dari konfigurasi aplikasi. Widget MaterialApp menyediakan beberapa fasilitas dan konfigurasi/properti yang dapat digunakan aplikasi, seperti navigasi, tema, dan home page.
4. Stateless Widget adalah widget yang tidak mempunyai keadaan internal yang dapat berubah. Konfigurasi atau properti Stateless Widget didapatkan dari parameter saat widget dibuat, yang biasanya ditetapkan oleh *parent*-nya. Sedangkan Stateful Widget adalah widget yang mempunyai data keadaan internal yang dapat berubah selama aplikasi berjalan. Data tersebut disimpan di dalam objek `State`.
5. BuildContext adalah referensi/konteks terhadap lokasi suatu widget di dalam *Widget Tree*. BuildContext penting karena Flutter menggunakannya untuk menentukan hubungan antar-widget.
6. Hot Reload adalah fitur untuk menerapkan sebuah perubahan pada kode aplikasi yang sedang berjalan tanpa kehilangan state aplikasi. Hot Restart adalah fitur yang menjalankan ulang kode aplikasi dari awal tanpa menghentikan seluruh *process* aplikasi. Full restart adalah proses menghentikan seluruh kinerja *process* aplikasi dan menjalankannya kembali dari awal secara keseluruhan. Kita tidak bisa hanya mengandalkan hot reload karena saat ada perubahan yang berkaitan dengan inistialisasi aplikasi, state, atau konfigurasi yang berkaitan dengan platform tempat aplikasi berjalan, hot reload tidak cukup untuk menginisialisasi ulang aplikasi.

#### AI Disclosure Pada Tugas 7
*Saya tidak menggunakan AI pada tugas 7.*

## Tugas 8

1. Navigator dipakai untuk mengganti/berpindah halaman pada aplikasi Flutter. Navigator bekerja seperti stack, di mana halaman paling atas stack adalah halaman yang sedang ditampilkan. `Navigator.push()` membuka halaman baru diatas halaman sekarang, user dapat menggunakan tombol *back* untuk balik ke halaman sebelumnya. `Navigator.pushReplacement()` membuka halaman baru dan menggantikan halaman sekarang. User tidak dapat kembali ke halaman sebelumnya menggunakan tombol *back*. `Navigator.pop()` menutup halaman dan kembali ke halaman sebelumnya. Opsi *home* pada drawer menggunakan `Navigator.pushReplacement()` untuk membuka kembali halaman *home* dan menggantikan halaman sekarang.
2. `Scaffold` adalah kerangka utama halaman yang menyediakan field/area untuk `AppBar`, `Drawer`, dan `body`. `AppBar` adalah elemen/widget yang ditampilkan di atas halaman untuk judul aplikasi dan tombol membuka `Drawer`. `Drawer` adalah menu navigasi *pop-up* di samping untuk berpindah halaman. Contoh penggunaan warna tema portofolio di lebih dari satu halaman adalah `backgroundColor: Theme.of(context).colorScheme.primary,`
3. Tata letak formulir menggunakan widget `SingleChildScrollView`. Widget ini memungkinkan user untuk scroll ke atas dan bawah jika ada elemen yang tidak muat di layar. Dan memungkinkan aplikasi untuk menyediakan ruang jika ada keyboard yang *pop-up* saat user mengetik. `Column` menyusun widget secara vertikal. `Padding` memberikan jarak internal di sekitar setiap widget agar terlihat lebih rapih dan widget tidak menempel satu sama lain. `Align` mengatur posisi widget agar bisa di tengah atau di samping halaman.
4. `GlobalKey<FormState>` digunakan untuk mengidentifikasi dan mengakses suatu status Form. Objek ini dapat dimasukkan sebagai key dari `Form` agar dapat digunakan untuk menjalankan validasi form dan tombol simpan. `validator` terletak pada widget *Field* seperti `TextFormField`, yang digunakan untuk memeriksa apakah input user sudah sesuai dengan aturan yang ditentukan. `validate()` dapat dipakai dengan *if statement*. `validate()` mengembalikan *true* jika semua kondisi pada `validator` sudah valid. Jika tidak, maka `validate()` akan mengembalikan *false*.

#### AI Disclosure Pada Tugas 8
Saya menggunakan AI pada tugas 8 untuk membantu saya mempelajari cara me-*refactor* beberapa *widget* yang saya telah *refactor* pada tugas ini. Selain dari itu, saya hanya mengikuti syntax dan alur yang telah diajarkan pada tutorial 9.

## Tugas 9
1. Kita menggunakan `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)` agar serialisasi dan deserialisasi JSON dilakukan secara terstruktur melalui model. `@JsonSerializable(fieldRename: FieldRename.snake)` juga memudahkan kita untuk menyesuaikan penamaan field Flutter dengan yang ada di Django. Django menggunakan format penamaan `snake_case`, sedangkan Flutter menggunakan format penamaan `camelCase`. Bug yang dapat dicegah oleh mendekatan ini adalah jika widget membuat `Map<String, dynamic>` secara manual, dan lupa untuk menghapus/menghilangkan *field* id. Dengan `includeToJson: false`, *field* tersebut secara otomatis tidak disertakan pada JSON.
2. Future harus diinisialisasi di dalam `initState()` karena `build()` dapat dipanggil berkali-kali dalam *life cycle* widget. Akibatnya, aplikasi bisa jadi terus menerus melakukan request ke server dan akan boros bandwidth atau memberikan beban berlebih kepada server. Kita lebih baik melempar ApiException daripada mengembalikan null pada respons HTTP non-2xx agar dapat mengetahui alasan request tersebut gagal dengan lebih jelas.
3. `SessionAuthentication` mengidentifikasi sebuah user melalui session yang dibuat oleh Django. Session tersebut biasanya terikat dengan mekanisme browser menggunakan *cookies*. `SessionAuthentication` kurang cocok dipakai untuk aplikasi mobile karena aplikasi mobile bukan sebuah browser. Lebih cocoknya menggunakan `TokenAuthentication` yang memudahkan identifikasi user melalui token yang diberikan saat user login.
4.  Peran *job* `build` adalah untuk memeriksa kualitas kode dan mendeteksi masalah sebelum aplikasi di-*build* ke APK. Kode diuji secara formatting, static analysis menggunakan `flutter analyze` untuk mendeteksi kesalahan pada kode, dan testing menggunakan `flutter test`. Peran *job* `build_apk` adalah untuk *build* aplikasi menjadi APK, dan membuat APK yang sudah di-*build* menjadi artifact GitHub Actions agar APK dapat diunduh. File `*.g.dart` dimasukkan ke `.gitignore` karena file tersebut bukan kode *source* utama yang ditulis secara manual oleh *developer*. Kode `*.g.dart` di-*generate* secara otomatis berdasarkan *field* pada model Dart.

#### AI Disclosure Pada Tugas 9
Saya menggunakan AI pada tugas 9 untuk membantu saya mengerjakan TODOs pada tutorial 10, dan untuk membuat testing.