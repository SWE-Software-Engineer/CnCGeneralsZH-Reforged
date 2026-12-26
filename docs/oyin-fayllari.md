**O‘zbekcha** · [English](game-files.md) · [Mac’da o‘rnatish](../README.uz.md)

# O‘yin fayllarini qonuniy olish

Bu repoda va uning relizlarida faqat o‘yin dvigateli bor. Xaritalar, modellar, teksturalar, ovozlar va musiqa (`.big` fayllar) Electronic Arts mulki. Ular bu repoda yo‘q va bo‘lmaydi. O‘ynash uchun o‘zingiz sotib olgan **Generals** va **Zero Hour** nusxalari kerak.

## Qayerdan olinadi

- **Steam** — [Command & Conquer The Ultimate Collection](https://store.steampowered.com/bundle/39394) to‘plami. Ichida Generals ham, [Zero Hour](https://store.steampowered.com/app/2732960) ham bor.
- **EA app** — Electronic Arts’ning o‘z do‘koni, o‘sha to‘plam u yerda ham sotiladi.

Narx tez-tez o‘zgaradi va chegirmalar bo‘lib turadi, shuning uchun do‘kon sahifasidan qarang.

## Mac egalari bilishi kerak bo‘lgan narsa

Do‘konlardagi bu o‘yinlar faqat Windows uchun. Mac’dagi Steam ularni yuklab bermaydi. Shuning uchun:

1. Windows kompyuterda Steam yoki EA app orqali **Generals** va **Zero Hour** ni o‘rnating.
2. Ikkala o‘yinning o‘rnatilgan papkalarini to‘liq holda fleshka, tashqi disk yoki tarmoq orqali Mac’ga ko‘chiring.
3. Mac’da ularni quyidagicha joylang: Zero Hour papkasi ichidagi hamma narsa `~/Games/Zero Hour/` ga, asosiy Generals fayllari `~/Games/Zero Hour/ZH_Generals/` ga. To‘liq namuna [texnik qo‘llanmada](macos-uz.md#yangi-macda-ornatish) bor.

Windows’dan ko‘chirilgan papkani o‘zi joylab beradigan skript ham mavjud: `./extract-game.sh <papka>`. U asl disk va `.iso` bilan ham ishlaydi; batafsil [sozlamalar hujjatida](configuration.md#extracting-from-discs-or-an-iso).

Sizda asl disklar bo‘lsa, ular ham yaraydi. Lekin disklarda 1.00 versiya, dvigatel esa 1.04 uchun, shuning uchun Steam yoki EA app’dan olingan fayllar ishonchliroq.

## Tekshirish

Hammasi joyidaligini loyiha ildizidan tekshiring:

```bash
./check-install-macos.sh
```

Skript Mac, ilova va ikkala o‘yin papkasini tekshiradi va nima yetishmayotganini aytadi. Papkalar boshqa joyda bo‘lsa, yo‘lini bering:

```bash
./check-install-macos.sh "/yo‘l/Zero Hour" "/yo‘l/Generals"
```

## Nima mumkin emas

O‘yin fayllarini, o‘rnatuvchilarni, `.iso` va arxivlarni bu repoga, relizlarga yoki muhokamalarga yuklamang va boshqalarga tarqatmang. Internetdagi «bepul» yig‘ilmalar noqonuniy, ular ichida zararli dastur ham bo‘lishi mumkin.
