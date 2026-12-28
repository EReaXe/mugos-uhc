# mugo's uhc

24 oyuncu, 12 × 2 takım ve 90 dakika için hazırlanmış Vanilla UHC datapack'i. Oyuncu sayısı farklıysa süreleri ve harita boyutunu kendisi ayarlar.

| | |
|---|---|
| **Datapack sürümü** | 1.0.0 |
| **Gerekli oyun** | Minecraft Java Edition **26.4.1** (datapack biçimi 129) |
| **Sunucu için Java** | Java 25 |
| **Oyuncu sayısı** | 2–96 oyuncu, 2–12 takım |
| **Mod veya eklenti** | Gerekmez. Oyuncuların da bir şey kurması gerekmez. |

Bedrock Edition'da çalışmaz. Başka Java sürümlerinde denenmedi.

**İçindekiler:** [Kurulum](#kurulum) · [Hızlı başlangıç](#hızlı-başlangıç) · [Menüyü açma](#menüyü-açma) · [Yönetici rehberi](#yönetici-rehberi) · [Oyuncu rehberi](#oyuncu-rehberi) · [Maçın akışı](#maçın-akışı) · [Sorun giderme](#sorun-giderme) · [Bilinen sınırlar](#bilinen-sınırlar) · [Geliştiriciler için](#geliştiriciler-için)

---

## Kurulum

### Tek oyunculu veya yerel ağ

1. Minecraft 26.4.1 ile **yeni bir dünya** oluşturun. Komutlara izin verin, seed alanını boş bırakın. Her maç için yeni dünya açın, çünkü datapack seed'i değiştiremez.
2. Dünyadan çıkın. Dünya listesinde dünyayı seçip **Düzenle → Dünya Klasörünü Aç** yolunu izleyin.
3. `mugosuhc-vanilla-26.4.1.zip` dosyasını `datapacks` klasörüne koyun. ZIP'i açmanız gerekmez.
4. Dünyayı açın.

### Sunucu

1. Sunucuyu durdurun.
2. ZIP dosyasını sunucudaki dünya klasörünün içindeki `datapacks` klasörüne koyun. Dünya klasörünün adı genellikle `world` olur.
3. Sunucuyu başlatın.

### Yüklendiğini kontrol etme

Operatör olarak `/datapack list` yazın. Listede `mugosuhc` görünmelidir.

### Yönetici yetkisi verme

Paneli kullanacak kişi, operatörken veya komutlar açıkken bir kez şunu yazar:

```mcfunction
/tag @s add mu_admin
```

Başka birine yetki vermek için `/tag OyuncuAdı add mu_admin`, geri almak için `/tag OyuncuAdı remove mu_admin` yazın. Bu yetki operatörlük kalksa da silinmez. Yalnızca güvendiğiniz kişilere verin.

### Güncelleme

Eski ZIP'i silip yenisini koyun. Aynı dünyada iki kopya bulunmasın. Sonra dünyayı kapatıp açın veya sunucuyu yeniden başlatın. `/reload` yeni menüleri yüklemez.

---

## Hızlı başlangıç

Yönetici için en kısa yol:

1. **G** tuşuna basın, **Yönetici paneli**'ni açın.
2. **1. Lobi → Herkesi topla** düğmesine basın.
3. **2. Oyuncular ve takımlar → Herkesi ekle** ile oyuncuları seçin.
4. Aynı ekranda **Takımları karıştır → Kura çek** ile takımları dağıtın.
5. **3. Haritayı hazırla → Yüklemeyi başlat** düğmesine basın ve bitmesini bekleyin.
6. **4. Maçı başlat → Başlat** düğmesine basın. 10 saniyelik geri sayımdan sonra maç başlar.

> **Dikkat:** Maç başlarken katılımcıların envanteri, ender sandığı, XP'si ve efektleri silinir. Katılımcı olmayan herkes izleyici olur. Değer verdiğiniz bir dünyada denemeyin.

İki kişiyle deneme yapabilirsiniz. Otomatik ölçek bu durumda 1'e 1 takım, 50 dakika ve 1000 blokluk harita seçer.

---

## Menüyü açma

| Yol | Ne açılır |
|---|---|
| **G** tuşu (Hızlı Eylemler) | Oyuncu menüsü ve Yönetici paneli seçenekleri |
| **Esc** menüsü | Aynı seçenekler. Düğme `mugo's uhc` veya **Özel Ayarlar...** adıyla görünür. |
| `/trigger uhc` | Oyuncu menüsü |
| `/trigger mu_menu set 1` | Yönetici paneli |

G tuşu çalışmıyorsa **Seçenekler → Kontroller** ekranında **Hızlı Eylemler** tuşunun atamasına bakın.

**Yönetici paneli** düğmesini herkes görür, ama panel yalnızca `mu_admin` etiketi olanlarda açılır.

---

## Yönetici rehberi

### Ana ekran (Yönetim)

Üstteki sarı yazı sıradaki adımı söyler. Biten adımın numarası yerine yeşil ✓ görünür.

| Düğme | Ne yapar |
|---|---|
| **1. Lobi** | Lobi kurma onayını açar. |
| **2. Oyuncular ve takımlar** | Kimin oynayacağını ve takımları seçtiğiniz ekranı açar. |
| **3. Haritayı hazırla** | Alanı önceden yükleme onayını açar. |
| **4. Maçı başlat** | Maç özetini ve başlatma onayını açar. |
| **Maç ayarları** | Süreler, harita, kurallar ve yasaklar. |
| **Hazırlık durumu** | Yükleme yüzdesi, durdurma ve bekleyen başlatmayı iptal etme. |
| **Yaratıcı / Macera** | Lobideyken yalnızca sizin oyun modunuzu değiştirir. |
| **Oyuncu menüsü** | Oyuncuların gördüğü menüyü açar. |

Bütün ekranlarda **‹ Geri** bir önceki ekrana döner, **Vazgeç** işlemi yapmadan çıkar, **Kapat** menüyü kapatır.

### 1. Lobi

Lobi, bulunduğunuz chunk'ın üstünde Y=300 seviyesine kurulur. Orada 13 × 13 blokluk boş alan olmalıdır. Ana dünyada olmanız gerekir.

**Herkesi topla** lobiyi kurar ve herkesi oraya ışınlar. Sonradan bağlananlar da lobiye gelir. Lobide herkes macera modundadır, PvP ve hasar kapalıdır. Lobi maç başlayınca kaldırılır.

### 2. Oyuncular ve takımlar

| Düğme | Ne yapar |
|---|---|
| **Herkesi ekle** | Çevrimiçi herkesi katılımcı yapar. |
| **Oyuncu listesi** | Oyuncuları tek tek yönetir. ✓ katılıyor, – katılmıyor demektir. |
| **Takımları karıştır** | Katılımcıları rastgele takımlara dağıtma onayını açar. |
| **Seçimi temizle** | Çevrimiçi herkesi katılımcılıktan çıkarır. |
| **Takım adı ve rengi** | Takımın adını ve rengini değiştirir. |
| **Otomatik ölçek** | Oyuncu sayısına göre ayar seçmeyi açar veya kapatır. |
| **Takım sayısı** | Takım sayısını elle belirler. |
| **Takım başına** | Bir takımdaki oyuncu sayısını elle belirler. |

**Oyuncu listesi**'nde bir isme tıklayınca:

| Düğme | Ne yapar |
|---|---|
| **1–12 numaralı takımlar** | Oyuncuyu katılımcı yapar ve o takıma koyar. |
| **Katılımcı** | Oyuncuyu katılımcı yapar, takımını değiştirmez. |
| **Takımsız** | Oyuncu katılımcı kalır, takımından çıkar. |
| **Çıkar** | Oyuncuyu maçtan ve takımından çıkarır. |

**Takımları karıştır** ekranındaki **Kura çek** mevcut takımları siler ve yeniden dağıtır.

**Takım adı ve rengi** ekranında önce takımı seçin. **Adı değiştir** ile 1–12 karakterlik bir ad yazıp **Kaydet**'e basın. **Renk seç** ile bir renge tıklayın, renk hemen kaydedilir. O rengi başka takım kullanıyorsa iki takımın rengi yer değiştirir.

> **Oyuncu sayısı tam olmalı.** Maç ancak bütün takımlar doluysa başlar. Örneğin 5 kişiyle ikili takım kurulamaz. Bir kişi daha ekleyin, bir kişiyi çıkarın veya takım başına oyuncu sayısını değiştirin.

### 3. Haritayı hazırla

**Yüklemeyi başlat** maç alanını önceden oluşturur ve her takım için güvenli başlangıç noktası arar. 2000 blokluk harita uzun sürer ve disk alanı ister. İlerleme lobide alt satırda ve **Hazırlık durumu** ekranında görünür. Beklerken takımları düzenleyebilirsiniz.

Yeterli güvenli nokta bulunamazsa farklı noktalarla iki kez daha denenir. Yine olmazsa maç başlamaz ve yöneticiler uyarılır. Bu durumda merkezi değiştirin, haritayı büyütün veya yeni dünya açın.

**Hazırlık durumu** ekranı:

| Düğme | Ne yapar |
|---|---|
| **Yenile** | Yüzdeyi günceller. |
| **Maçı başlat ›** | Başlatma onayına gider. |
| **Yüklemeyi durdur** | Harita hazırlığını iptal eder. Oluşmuş arazi silinmez. |
| **Başlatmayı iptal et** | Bekleyen başlatmayı veya geri sayımı durdurur, ayarların kilidini açar. |

### 4. Maçı başlat

Onay ekranında takım, süre ve harita özeti görünür. **Başlat** düğmesine bastıktan sonra:

- Kadro eksikse beklenir. Takımlar tamamlanınca kendiliğinden devam eder.
- Harita hazır değilse hazırlanır ve ayarlar kilitlenir.
- Her şey hazır olunca 10 saniyelik geri sayım başlar.
- Geri sayımda bir katılımcı veya başlatan yönetici çıkarsa sayım durur. Yeniden **Başlat**'a basmanız gerekir.
- Takımlar yerlerine ışınlanır. Herkes yerleşene kadar kimse hareket edemez. Kilit açılınca saat 00:00'dan başlar.

### Maç sırasında (Maç yönetimi)

Maç başlayınca aynı panel bu ekrana dönüşür. Ayarlar ve takımlar kilitlidir.

| Düğme | Ne yapar |
|---|---|
| **Hayattakiler** | Çevrimiçi yaşayan oyuncuları listeler. |
| **Yenile** | Süreyi ve takım sayısını günceller. |
| **PvP'yi şimdi aç** | PvP'yi beklemeden açar. |
| **PvP'yi kapat** | PvP'yi kapatır. Planlanan PvP dakikası henüz gelmediyse o dakikada yeniden açılır. |
| **Daralmayı şimdi başlat** | Sınırı beklemeden küçültmeye başlar. |
| **Maçı bitir** | Onay ister. **Bitir** derseniz maç kazanan ilan edilmeden biter. |

Oyuncuların şikâyet ve yardım istekleri sohbetinize düşer. Bunları yalnızca `mu_admin` etiketi olanlar görür. Datapack kimseye otomatik ceza vermez.

### Maç bittikten sonra

Sonuç ve istatistikler sohbette yazılır. Eski sonuçları `/data get storage mugos:game history` ile görebilirsiniz. Oyun kuralları ve zorluk maçtan önceki hâline döner. Envanterler ve arazi geri gelmez. Yeni maç için yeni dünya açın. Aynı dünyada başlatmaya çalışırsanız panel uyarır.

### Maç ayarları

Ayarları maç başlamadan değiştirin. Seçimleriniz sunucu yeniden başlasa da korunur.

| Düğme | Ne yapar |
|---|---|
| **Otomatik ölçek** | Takım, süre ve harita boyutunu katılımcı sayısına göre seçer. |
| **Süreler** | PvP, daralma, meetup ve maç süresi. |
| **Harita ve sınır** | Merkez, genişlik ve sınır aşamaları. |
| **Oynanış kuralları** | Zorluk, takım içi hasar, Nether ve ekran bilgileri. |
| **Yasaklar** | Yasak eşyalar ve köylü ticareti. |
| **Dünya** | Hava, gece-gündüz ve yaratıklar. |
| **Tüm ayarları varsayılana döndür** | Onay ister. **Sıfırla** derseniz ayarlar sıfırlanır, oyuncular ve takımlar korunur. |

Bir sayıyı değiştirmek için ayara tıklayın, kaydırıcıyı çekin veya sayıyı yazın, sonra **Kaydet**'e basın. **Varsayılana dön** yalnızca o ayarı sıfırlar.

#### Otomatik ölçek

| Katılımcı | Takım başına |
|---:|---:|
| 2 | 1 |
| 3–24 | 2 |
| 25–36 | 3 |
| 37–48 | 4 |
| 49–60 | 5 |
| 61–72 | 6 |
| 73–84 | 7 |
| 85–96 | 8 |

| Takım sayısı | Maç | PvP | Daralma | Meetup |
|---:|---:|---:|---:|---:|
| 2–3 | 50 dk | 10. dk | 18. dk | 37. dk |
| 4–5 | 60 dk | 13. dk | 23. dk | 47. dk |
| 6–8 | 75 dk | 17. dk | 29. dk | 58. dk |
| 9–12 | 90 dk | 20. dk | 35. dk | 70. dk |

Harita ikili takımlarda 1000–2000 blok, daha kalabalık takımlarda 2500–4000 blok olur. Takım sayısını, takım başına oyuncuyu, genişliği, maç süresini, PvP, daralma veya meetup zamanını elle kaydederseniz otomatik ölçek kapanır. Diğer ayarlar onu etkilemez.

#### Süreler

| Ayar | Varsayılan | Aralık | Anlamı |
|---|---:|---:|---|
| **Maç süresi** | 90 dk | 20–180 | Maçın kesin bitişi. Son daralma son 10, ani ölüm son 5 dakikada başlar. |
| **PvP açılışı** | 20. dk | 0–120 | Oyuncuların birbirine hasar verebileceği an. |
| **Daralma başlangıcı** | 35. dk | 0–120 | Sınırın küçülmeye başladığı an. |
| **Daralma süresi** | 45 dk | 0–120 | İlk daralmanın uzunluğu. Sığmazsa kendiliğinden kısalır. |
| **Meetup** | 70. dk | 0–175 | Herkesin yüzeye çıkacağı an. |
| **Koruma** | 30 sn | 0–120 | Başlangıçta hasar almama süresi. |
| **Bağlantı süresi** | 300 sn | 30–900 | Oyundan düşen oyuncunun dönme süresi. |

#### Harita ve sınır

| Ayar | Varsayılan | Aralık | Anlamı |
|---|---:|---:|---|
| **Başlangıç** | 2000 | 100–50.000 | Haritanın ilk kenar uzunluğu. |
| **Son 10 dakika** | 200 | 20–2000 | İlk daralma bittiğinde kalan alan. |
| **Ani ölüm** | 100 | 5–1000 | Son 5 dakikaya girerken kalan alan. |
| **Bitiş** | 1 | 1–500 | Maçın son anında kalan alan. |
| **Merkez X**, **Merkez Z** | 0, 0 | ±29.000.000 | Haritanın merkezi. |
| **Merkezi buraya al** | | | Durduğunuz yeri merkez yapar. |
| **Takım mesafesi** | 350 | 1–20.000 | Takımların başlangıçları arasındaki en az mesafe. |
| **Sınır toleransı** | 0 | 0–100 | Sınırın kaç blok dışına kadar hasar alınmayacağı. |
| **Merkez kontrolü** | açık | | Merkezde okyanus veya yüksek dağ varsa başlatmayı engeller. |

Merkez veya genişlik değişirse haritayı yeniden hazırlayın.

#### Oynanış kuralları

Bu ekranda ve **Dünya** ekranında ✓ açık, – kapalı demektir. Tıkladığınız an değişir.

| Düğme | Varsayılan | Ne yapar |
|---|---|---|
| **Zorluk** | Zor | Kolay, Normal ve Zor arasında geçer. |
| **Takım içi hasar** | açık | PvP açılınca takım arkadaşları birbirine hasar verebilir. |
| **Nether** | kapalı | Kapalıyken Nether'e giren oyuncu geri gönderilir. End her zaman kapalıdır. |
| **Takım yönü oku** | açık | Alt satırda en yakın takım arkadaşının yönünü gösterir. |
| **Alt bilgi satırı** | açık | Ekranın altındaki süre, sınır ve koordinat satırı. |
| **Ölüm mesajları** | açık | Oyunun kendi ölüm mesajları. |
| **Gelişim mesajları** | açık | Kazanılan gelişimler sohbette görünür. |

#### Yasaklar

Hepsi varsayılan olarak yasaktır: **Büyülü altın elma**, **Ölümsüzlük totemi**, **Yenilenme iksiri**, **Yenilenme güveci**, **Köylü ticareti** ve **Gürz**. Tıklayarak **✖ Yasak** ve **✓ Serbest** arasında geçirin. Yasak eşya envanterden silinir ve oyuncuya nedeni yazılır. Normal altın elma ve anlık iyileştirme iksiri her zaman serbesttir.

#### Dünya

| Düğme | Varsayılan | Ne yapar |
|---|---|---|
| **Hava değişimi** | açık | Yağmur ve fırtına. |
| **Gece ve gündüz** | açık | Zaman ilerler. |
| **Yaratıklar** | açık | Yaratıklar doğar. |
| **Phantomlar** | açık | Uyumayan oyunculara phantom gelir. |
| **Yaratık blok hasarı** | açık | Creeper ve endermenler blok bozabilir. |
| **Kısıtlı F3** | kapalı | Açıkken F3 koordinatları gizlenir. |
| **İzleyiciler chunk yükler** | kapalı | Açıkken izleyiciler yeni arazi oluşturabilir. |

---

## Oyuncu rehberi

### Oyuna katılma

1. Minecraft Java 26.4.1 ile sunucuya girin. Başka bir şey kurmanız gerekmez.
2. Lobide bekleyin. Yönetici sizi seçip takıma koyar.
3. Geri sayımdan sonra takım arkadaşınızla yan yana başlarsınız. **BAŞLA!** yazısı çıkana kadar hareket edemezsiniz.

### Oyuncu menüsü

Menüyü **G → Oyuncu menüsü** ile veya `/trigger uhc` yazarak açın.

| Düğme | Ne yapar | Komutu |
|---|---|---|
| **Takım ve can** | Takımınızın canını, öldürmelerini ve durumunu gösterir. | `/trigger uhc set 2` |
| **Koordinat paylaş** | Yerinizi yalnızca yaşayan takım arkadaşlarınıza gönderir. | `/trigger uhc set 3` |
| **Takım sohbeti** | Mesajı yazıp **Gönder**'e basın. Yalnızca takımınız görür. | `/tm mesaj` |
| **Öldürmeler** | Sizin ve takımınızın öldürme sayısı. | `/trigger uhc set 9` |
| **Süre** | Geçen süre, kalan süre ve sıradaki olay. | `/trigger uhc set 8` |
| **Sınır** | Şu anki sınır ve sonraki hedef. | `/trigger uhc set 7` |
| **Kurallar** | Oyuncu kuralları. **Yasak eşyalar ve ayarlar** düğmesi maç ayarlarına gider. | `/trigger uhc set 5` |
| **Maç ayarları** | Bu maçın süreleri, haritası ve yasakları. | `/trigger uhc set 6` |
| **Oyuncu şikâyet et** | Önce oyuncuyu, sonra nedeni seçin. Yalnızca yöneticiler görür. | `/trigger uhc set 10` |
| **Yöneticiye ulaş** | Konu seçin. Yöneticiler adınızı ve yerinizi görür. | `/trigger uhc set 11` |

Şikâyet nedenleri: **Hile veya X-Ray**, **PvP öncesi zarar verme**, **Takım öldürme**, **Takımlar arası ittifak**, **Yayından konum öğrenme**, **Diğer**.

Yardım konuları: **Takıldım**, **Bağlantı sorunu**, **Kural sorusu**, **Oyun hatası**, **Yönetici gelsin**.

İki bildirim arasında 10 saniye beklemeniz gerekir.

### Ekranda ne görünür

| Yer | Bilgi |
|---|---|
| Üstteki çubuk | Yaklaşan olay ve kalan süresi |
| Sağdaki tablo | Süre, PvP durumu, yaşayan oyuncu ve takım sayısı, sınır, sıradaki olay, takım öldürmesi, takım arkadaşlarının canı |
| Alt satır | `T` kalan takım, PvP ve alan sayacı, sınır genişliği, `XYZ` koordinatınız ve takım arkadaşınızın yönünü gösteren ok |
| TAB listesi ve isim altı | Oyuncuların canı. Elenenlerde ✖ görünür. |

`±500` yazıyorsa sınır, merkezden her yöne 500 blok uzaktadır. 20 can puanı 10 kalptir.

### Oyunun temel kuralları

- Tek canınız var. Ölünce eşyalarınız yere düşer ve izleyici olursunuz.
- Can kendiliğinden yenilenmez. Yemek yalnızca açlığı giderir. Altın elma ve anlık iyileştirme iksiri can verir.
- PvP açılana kadar rakibe lav, ateş veya tuzakla da zarar vermek yasaktır.
- Meetup başlayınca yüzeye çıkın ve merkeze ilerleyin.
- Hile, X-Ray, minimap ve takımlar arası ittifak yasaktır.

Tam liste oyundaki **Kurallar** ekranındadır.

### Oyundan düşerseniz

Bulunduğunuz yerde aynı can, zırh ve eşyalarla bir karakter kalır. Rakipler ve sınır ona hasar verebilir.

- 5 dakika içinde dönerseniz karakterin yerinden, onun canıyla devam edersiniz.
- Karakter ölürse veya süre dolarsa elenirsiniz. Eşyalar bir kez düşer.
- Maç saati sizi beklemez.

### Ölürseniz

Takım arkadaşınız yaşıyorsa yalnızca onu izlersiniz. Takımınız tamamen elenince serbestçe izleyebilirsiniz.

---

## Maçın akışı

24 oyunculu varsayılan maç:

| Zaman | Olay | Sınır genişliği |
|---|---|---:|
| 00:00 | Maç başlar, 30 saniye hasar koruması | 2000 |
| 00:30 | Koruma biter | 2000 |
| 20:00 | PvP ve takım içi hasar açılır | 2000 |
| 35:00 | Sınır daralmaya başlar | 2000 → 200 |
| 70:00 | Meetup: yüzeye çıkın, merkeze ilerleyin | 600 |
| 80:00 | Son 10 dakika | 200 → 100 |
| 85:00 | Ani ölüm | 100 → 1 |
| 90:00 | Maç kesin olarak biter | 1 |

Önemli olaylardan önce uyarı gelir. PvP ve maç sonu için son 10 saniye sayılır.

**Kazanan nasıl belirlenir?** Tek takım kalınca maç hemen biter. Son takımlar aynı anda elenirse maç berabere biter. Süre dolarsa yaşayan takımlar sırayla şunlara göre karşılaştırılır:

1. Toplam rakip öldürme. Ölen takım arkadaşının öldürmeleri de sayılır.
2. Yaşayan üye sayısı.
3. Yaşayanların toplam canı. Altın elmanın sarı kalpleri sayılmaz.
4. Hâlâ eşitse maç berabere biter.

Maç sonunda MVP, en çok öldürme, en uzak öldürme, hasar, iyileşme, elmas, altın elma, ilk ölüm ve en uzun hayatta kalma istatistikleri yazılır.

---

## Sorun giderme

| Sorun | Çözüm |
|---|---|
| G tuşunda veya Esc menüsünde `mugo's uhc` yok | Dünyayı kapatıp açın, sunucuyu yeniden başlatın. `/reload` yetmez. Sonra `/datapack list` ile kontrol edin. |
| Yönetici paneli açılmıyor | `/tag @s add mu_admin` yazın. |
| `/tag` çalışmıyor | Operatör değilsiniz veya dünyada komutlar kapalı. |
| "Önce lobi kurun" | Ana dünyada **1. Lobi → Herkesi topla** adımını yapın. |
| "Y=300–303 boş olmalı" | Başka bir chunk'a gidip lobiyi yeniden kurun. |
| "Katılım eksik veya fazla" | Katılımcı sayısı takım sayısı × takım başına oyuncu olmalı. |
| "Kadro bekleniyor" | Eksik veya takımsız oyuncu var. **Oyuncu listesi**'nden kontrol edin. |
| Her düğme Hazırlık durumunu açıyor | Başlatma bekliyor ve ayarlar kilitli. **Başlatmayı iptal et**'e basın. |
| "Geri sayım durdu" | Bir oyuncu veya başlatan yönetici çıktı. Herkes gelince yeniden başlatın. |
| "Güvenli başlangıç yetersiz" | Merkezi değiştirin, haritayı büyütün veya yeni dünya açın. |
| Takım adı kaydedilmiyor | Ad yazmak için operatörlük gerekir. Ad 1–12 karakter olmalı, çift tırnak ve ters eğik çizgi içermemeli. |

---

## Bilinen sınırlar

- Datapack yeni seed oluşturamaz. Her maç için yeni dünya gerekir.
- `/team`, `/coords` gibi yeni komutlar eklenemez. Yerlerini oyuncu menüsü ve `/trigger uhc` alır.
- İzleyicilerin normal sohbeti ve `/msg` kapatılamaz. Turnuvada bunu sunucu tarafında kısıtlayın.
- Ölen oyuncunun kamerası takım arkadaşına bağlanır, ama oyunun kendi izleyici menüsü kapatılamaz.
- Saat oyun hızına bağlıdır. Sunucu yavaşlarsa maç gerçek zamanda uzar. Sunucuda kimse yoksa saat durur.
- Oyuncu tam eşya aldığı anda düşerse son değişiklik kalan karaktere yansımayabilir.
- Sunucu çökerse maç, dünyanın son kaydından devam eder.
- Datapack otomatik testlerden geçti, ama kalabalık bir canlı sunucuda henüz denenmedi. Turnuvadan önce kısa bir deneme maçı yapın.

---

## Geliştiriciler için

| Ne | Nerede |
|---|---|
| Bütün varsayılan ayarlar | `data/mugos/function/defaults.mcfunction` |
| Türkçe duyurular | `data/mugos/function/messages` |
| Eleme ve sonuç metinleri | `out`, `npc/end` ve `result/report` dosyaları |
| Menüler | `data/mugos/function/ui` ve `data/mugos/function/player` |
