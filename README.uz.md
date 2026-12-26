<picture><source media="(prefers-color-scheme: dark)" srcset=".github/media/banner-dark.png"><img alt="Zero Hour Reforged" src=".github/media/banner-light.png" width="800"></picture>

[English](README.md) · **O‘zbekcha** · [Boshqa platformalar](docs/overview.md) · [Dasturchilar uchun](docs/macos-uz.md)

# Mac’da Zero Hour o‘ynash

O‘yin Mac’da Metal orqali ishlaydi. Ilovani Finder yordamida o‘rnatasiz. Windows, Wine va Terminal kerak bo‘lmaydi.

**Yuklashdan oldin** · Mac’da macOS 13 yoki yangiroq tizim va Apple M seriyasidagi chip bo‘lishi kerak. Buni **Apple menyusi → About This Mac** orqali tekshiring. Ushbu DMG Intel Mac uchun mos emas.

**DMG ichida faqat o‘yin dvigateli bor.** Sizga o‘zingizdagi **Generals** va **Zero Hour** o‘yinlarining to‘liq o‘rnatilgan papkalari ham kerak.

[**Mac uchun Zero Hour Reforged 5.1.0 R5 ni yuklab olish (.dmg)**](https://github.com/SWE-Software-Engineer/CnCGeneralsZH-Reforged/releases/download/macos-5.1.0-r5-arm64/Zero-Hour-Reforged.dmg) · [Reliz haqida](https://github.com/SWE-Software-Engineer/CnCGeneralsZH-Reforged/releases/tag/macos-5.1.0-r5-arm64)

## O‘rnatish va o‘ynash

1. **Downloads** papkasidan **Zero-Hour-Reforged.dmg** faylini ikki marta bosing.
2. Ochilgan oynada **Zero Hour Reforged** belgisini **Applications** ustiga sudrang. Nusxalash tugagach, Finder’da disk nomi yonidagi ⏏ tugmasini bosing.
3. **Finder → Applications → Zero Hour Reforged** orqali ilovani oching. Ogohlantirish chiqsa, quyidagi izohni o‘qing.
4. Ilova papka so‘rasa, ichida `INIZH.big` bo‘lgan **Zero Hour** papkasini tanlang va **Use This Folder** tugmasini bosing. Yana so‘rasa, ichida `Textures.big` bo‘lgan **Generals** papkasini tanlang.

Ikkala o‘yin papkasini Mac’da saqlang. Keyingi safar **Applications** ichidagi ilovani ochish kifoya.

## Birinchi marta ochganda

**macOS dasturchini tekshira olmadi.** Ilova mahalliy imzolangan, Apple tekshiruvidan o‘tmagan. Yuklagan faylingizga ishonsangiz, [Apple yo‘riqnomasini](https://support.apple.com/en-us/102445) ko‘ring. Birinchi urinishdan keyin **System Settings → Privacy & Security → Open Anyway** tugmasi paydo bo‘lishi mumkin. Tizim zararli dastur yoki buzilgan fayl haqida xabar bersa, davom etmang.

**“No INIZH.big” yoki “No Textures.big” chiqyaptimi?** Finder’da xabarda ko‘rsatilgan faylni qidiring. O‘yin oynasida shu fayl joylashgan papkani tanlang. Faqat ikkita faylni ko‘chirish yetmaydi. RAR, `setup.exe` yoki `data*.bin` turgan papka ham mos kelmaydi. [Papkalarning joylashuv namunasi](docs/macos-uz.md#yangi-macda-ornatish)

## O‘yinni o‘zbekcha qilish

R4 versiyasidan boshlab o‘yin to‘liq o‘zbek tilida: menyular, sozlamalar, tugmalar va ularning izohlari, binolar va birliklar nomi, general kuchlari, topshiriq matnlari va maslahatlar — jami 6 740 ta yozuv. Askarlarning ovozi asl holicha (inglizcha) qoladi.

1. O‘yinni oching va yuqori o‘ng burchakdagi ⚙ (sozlamalar) tugmasini bosing.
2. Sozlamalar ichidan **Language** (Til) ro‘yxatini toping va **O'zbekcha** ni tanlang. U umumiy (**General**) sahifada, **Game** guruhida turadi.
3. **Accept** tugmasini bosing, o‘yindan chiqib, qayta oching. Til keyingi ochilishda almashadi.

Qaytarish uchun xuddi shu ro‘yxatdan **English** ni tanlang. Terminal orqali ham bo‘ladi: `Options.ini` fayliga `TextLanguage = 7` qatori o‘zbekchani yoqadi (fayl `~/Library/Application Support/Command and Conquer Generals Zero Hour Data/` ichida).

O‘zbekcha matnda tugmalar Mac klaviaturasidagi nomi bilan yozilgan: **Control**, **Option**, **Return** (Windows’dagi Ctrl, Alt, Enter o‘rniga). O‘yin Mac’da aynan shu tugmalarni ishlatadi.

![O‘zbekcha menyu](docs/uzbekcha-menyu.jpg)

## O‘yin fayllari va o‘ynash

**O‘yin fayllari.** Generals va Zero Hour ma’lumotlari Electronic Arts mulki, ular bu repoda yo‘q va bo‘lmaydi. Qonuniy manba — Steam’dagi [Command & Conquer The Ultimate Collection](https://store.steampowered.com/bundle/39394) yoki EA app. U yerdagi nusxalar faqat Windows uchun, shuning uchun o‘yinni Windows kompyuterda o‘rnatib, papkalarini Mac’ga ko‘chirasiz. [Qadamma-qadam yo‘riqnoma](docs/oyin-fayllari.md)

**Tekshirish.** Terminal’da loyiha papkasidan `./check-install-macos.sh` ni ishga tushiring. Skript Mac, ilova va ikkala o‘yin papkasini tekshirib, nima yetishmayotganini o‘zbekcha aytadi.

**O‘ynashni o‘rganish.** [O‘ynash qo‘llanmasi](docs/oynash-qollanmasi.md): uch tomon, sichqoncha sozlamasi, pul va quvvat, birinchi 10 daqiqa, tarmoqda o‘ynash.

![Neft minoralari yonidagi jang](.github/media/hero.jpg)

## Loyiha haqida

Bu [Zero Hour Reforged](https://github.com/olcayseygan/CnCGeneralsZH-Reforged) loyihasining mustaqil, o‘zgartirilgan versiyasi. Metal’da ta’sir doirasi va suv ko‘pigi bilan bog‘liq ikkita grafik xato tuzatildi. Loyiha Electronic Arts bilan bog‘liq emas.

[Mac uchun texnik qo‘llanma](docs/macos-uz.md) · [Mualliflar](NOTICE.md) · [Litsenziya](LICENSE.md)
