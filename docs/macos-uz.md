# Zero Hour Reforged’ni Mac’da Wine’siz ishga tushirish

**Sinovdan o‘tgan tizim** — Apple M1 Pro, 16 GB xotira, macOS 27.2.1, Reforged 5.1.0.

Agar o‘yin allaqachon o‘rnatilgan bo‘lsa, Finder’da **Shift + Command + G** ni bosing,
`~/Applications` manzilini kiriting va **Zero Hour Reforged** ilovasini oching.
Har safar kodni qayta yig‘ish shart emas. `~` belgisi foydalanuvchining uy papkasini bildiradi.

## O‘yin qanday ishlaydi?

Loyihada macOS uchun dvigatel avvaldan mavjud. CMake va Ninja C++ kodidan Apple Silicon
uchun `arm64` ilova yig‘adi. SDL3 oynani va boshqaruvni tashkil qiladi, Metal grafikani
chizadi. Mac shu ilovani to‘g‘ridan to‘g‘ri ishga tushiradi. Windows va Wine talab qilinmaydi.

| Joy | Vazifasi |
| --- | --- |
| `GeneralsMD/Code/` | Dvigatel, interfeys, grafik kod va testlar |
| `build-mac/` | Yig‘ish natijalari va ilovaning dastlabki nusxasi |
| `~/Applications/Zero Hour Reforged.app` | Finder orqali ochiladigan mustaqil ilova |
| `~/Games/Zero Hour/` | Zero Hour xaritalari, modellari, ovozlari va boshqa ma’lumotlari |
| `~/Games/Zero Hour/ZH_Generals/` | Asosiy Generals o‘yinining ma’lumotlari |
| `~/Library/Application Support/Command and Conquer Generals Zero Hour Data/` | Sozlamalar, saqlangan janglar va takroriy yozuvlar |

## Yangi Mac’da o‘rnatish

### 1. O‘yin ma’lumotlarini tayyorlang

GitHub’dan kodni yuklash bilan original o‘yin fayllari kelmaydi. O‘zingizdagi
Generals va Zero Hour o‘yinlarining to‘liq o‘rnatilgan papkalari kerak.
Quyida ishlagan joylashuv ko‘rsatilgan. Ro‘yxat qisqartirilgan.

```text
~/Games/Zero Hour/
├── INIZH.big
├── MapsZH.big
├── TexturesZH.big
├── Data/
└── ZH_Generals/
    ├── INI.big
    ├── Textures.big
    └── Data/
```

Zero Hour papkasining **ichidagi** fayl va papkalarni yuqori qavatga, asosiy
Generals fayllarini esa `ZH_Generals` ichiga nusxalang. Ikkala o‘yinning
`Data` papkalarini alohida saqlang. Dvigatel papkalarni `INIZH.big` va
`Textures.big` orqali taniydi. Faqat shu ikki fayl bilan o‘yin to‘liq ishlamaydi.

Fayllar boshqa joyda bo‘lsa, birinchi ochilishda Zero Hour papkasini tanlang.
Ilova so‘rasa, keyin Generals papkasini ko‘rsating. Tanlov saqlanadi.
Asl diskdan nusxalash uchun [disk va ISO bo‘yicha qo‘llanma](configuration.md#extracting-from-discs-or-an-iso) mavjud.
RAR ichidan faqat `setup.exe` va `data*.bin` chiqqan bo‘lsa, u papka hali tayyor emas.

### 2. Apple Silicon uchun ilovani yig‘ing

Xcode Command Line Tools, Git va Homebrew kerak. Terminalda loyiha ildizidan
(`README.md` turgan papkadan) quyidagi buyruqlarni bajaring.
Birinchi yig‘ishda kutubxonalar internetdan olinadi.

```bash
brew install cmake ninja
./GeneralsMD/Code/Tools/vendor.sh --no-art
cmake -S GeneralsMD/Code -B build-mac -G Ninja \
  -DCMAKE_BUILD_TYPE=Release -DCMAKE_OSX_ARCHITECTURES=arm64
cmake --build build-mac --parallel 7 --target macos_app
codesign --verify --deep --strict "build-mac/Zero Hour Reforged.app"
```

`--no-art` qo‘shimcha yuqori aniqlikdagi teksturalarni yuklamaydi.
Bu yig‘ishda original o‘yin teksturalaridan foydalanilgan.
Loyihaning odatiy `./build-macos.sh Release` buyrug‘i ham mavjud.
Batafsil ma’lumot [yig‘ish qo‘llanmasida](building.md).

### 3. Ilovani o‘rnating

Finder’da `build-mac` ichidagi **Zero Hour Reforged.app** faylini
`~/Applications` papkasiga **nusxalang**. Papka bo‘lmasa, yarating.
Ilovani o‘sha yerdan oching. Menyu va jang ochilganini tekshirgach,
diskda joy kerak bo‘lsa `build-mac`ni o‘chirish mumkin.
Keyingi yig‘ish ko‘proq vaqt oladi.

Kirish videosini o‘tkazib yuborish uchun **Options → Interface → Skip Intro**
sozlamasini yoqing. Bu tanlov `Options.ini` ichida `SkipIntro = yes` sifatida saqlanadi.

## Muammolarni aniqlash

- **“It has no INIZH.big”** — tanlangan papkani ochganda `INIZH.big` darhol ko‘rinishi kerak.
  `/Users` yoki uning ichidagi foydalanuvchi papkasini tanlasangiz, ilova faylni topmaydi.
- **“No Textures.big”** — `ZH_Generals` ichida asosiy o‘yin ma’lumotlari borligini tekshiring.
  `TexturesZH.big` va `Textures.big` ikki xil fayl.
- **Boshqa Mac’ga ko‘chish** — ilova, o‘yin ma’lumotlari va shaxsiy sozlamalar uchta alohida joyda.
  Saqlangan janglar uchun yuqoridagi `Application Support` papkasini ham zaxiralang.

## Ushbu nusxada nimalar tuzatildi?

- [Maydonlarni chizish](../GeneralsMD/Code/GameEngineDevice/Source/PosixDevice/Render/SdlReachOverlay.cpp).
  Turli kenglikdagi maydonlar bitta teksturaga yuklanganda Metal kichik maydonning
  ayrim qatorlarini siljitib o‘qirdi. Har bir maydon qatorlari endi o‘z kengligiga mos yoziladi.
- [Suv ko‘pigi](../GeneralsMD/Code/Libraries/Source/shadercross-metal-bindings.patch).
  Metal uchun grafik dastur tuzilganda sahna chuqurligi va rang teksturasi bir xil
  joyga biriktirilardi. Tuzatish chuqurlik uchun 7-raqamli joyni saqlaydi.
  `vendor.sh` tuzatishni avtomatik qo‘llaydi. Ko‘pik sinovi endi Metal’da ham ishlaydi.

### Tekshirish

Yig‘ishdan keyin loyiha ildizidan ishga tushiring. Grafik sinovlar uchun Metal qurilmasi kerak.

```bash
cmake --build build-mac --parallel 7 --target test_install_root test_sdl_reach test_sdl_classic_foam
ctest --test-dir build-mac --output-on-failure \
  -R '^(test_install_root|test_sdl_reach(_gpu)?|test_sdl_classic_foam(_gpu)?|build_fingerprint_manifest)$'
```

M1 Pro’da shu oltita sinov o‘tdi. O‘rnatilgan ilovada `-root` bermasdan,
oynasiz rejimda ikki kompyuter o‘yinchisi bilan jang ham sinaldi.
Dvigatel o‘yin papkalarini o‘zi topdi va 30-kadrga yetdi.

## GitHub’da nimalar saqlanadi?

Kod, kutubxonaga tuzatish, testlar, `BuildFingerprint.manifest` va qo‘llanmalar
birga saqlanadi. Original o‘yin ma’lumotlari, o‘rnatuvchilar, tayyor ilova,
`build-mac`, shaxsiy sozlamalar va jang yozuvlarini mahalliy saqlang.
GitHub’ga yuborishdan oldin `git status --short` va `git diff --cached --stat`
orqali tanlangan fayllarni tekshiring.
