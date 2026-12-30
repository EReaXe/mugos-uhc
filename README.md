# Mugo's UHC

Varsayılan olarak 24 oyuncunun 12 ikili takım hâlinde yarıştığı Vanilla UHC datapack'i. Final 90. dakikada başlar. Son takım ayakta kalana kadar maç sürer. Oyuncu sayısı farklıysa süreleri ve harita boyutunu kendisi ayarlar.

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

G tuşuyla menüyü açın, **Yönetici paneli → Yönetici ol** düğmesine basın. Oyun onay sorarsa kabul edin, panel açılır. Düğme yalnızca komut izni olanlarda çalışır: sunucuda operatör, tek oyunculu dünyada komutları açık olan dünya sahibi. Komutlar kapalıysa **Esc → LAN'a Aç** ekranından izin verin.

İsterseniz aynı işi komutla da yapabilirsiniz:

```mcfunction
/tag @s add mu_admin
```

İlk yöneticiden sonra komuta gerek yoktur: **Yönetici paneli → Yöneticiler** ekranında oyuncuya tıklayın, sonra **Yönetici yap** veya **Yetkiyi kaldır** düğmesine basın. Liste yalnızca çevrimiçi oyuncuları gösterir ve kendi yetkinizi kaldıramazsınız. Yetki ekranından geri döndüğünüzde seçim iptal edilir. Takım menüsünde seçtiğiniz oyuncuya yetki verilmez. Çevrimdışı birinin yetkisini almak için bağlanmasını bekleyin. Komutla yapmak isterseniz: `/tag OyuncuAdı add mu_admin` ve `/tag OyuncuAdı remove mu_admin`.

Yönetici yetkisi operatörlük kalksa da silinmez. Yalnızca güvendiğiniz kişilere verin.

Takım adını değiştirmek ayrıca operatörlük ister, çünkü oyun yazılan adı bir komutla kaydeder.

### Güncelleme

Eski ZIP'i silip yenisini koyun. Aynı dünyada iki kopya bulunmasın. Sonra dünyayı kapatıp açın veya sunucuyu yeniden başlatın. `/reload` yeni menüleri yüklemez.

---

## Hızlı başlangıç

Yönetici için en kısa yol:

1. **G** tuşuna basın, **Yönetici paneli**'ni açın.
2. **1. Lobi → Herkesi topla** düğmesine basın.
3. Paneli yeniden açın. **2. Oyuncular ve takımlar → Herkesi ekle** ile oyuncuları seçin.
4. Aynı ekranda **Takımları karıştır → Kura çek** ile takımları dağıtın.
5. **3. Haritayı hazırla → Yüklemeyi başlat** düğmesine basın ve bitmesini bekleyin.
6. **4. Maçı başlat → Maçı başlat** düğmesine basın. 10 saniyelik geri sayımdan sonra maç başlar.

> **Dikkat:** Maç başlarken katılımcıların envanteri, ender sandığı, XP'si ve efektleri silinir. Katılımcı olmayan herkes izleyici olur. Değer verdiğiniz bir dünyada denemeyin.

İki kişiyle deneme yapabilirsiniz. Otomatik ölçek bu durumda 1'e 1 takım, 50. dakikada final ve 1000 blokluk harita seçer.

---

## Menüyü açma

| Yol | Ne açılır |
|---|---|
| **G** tuşu (Hızlı Eylemler) | Oyuncu menüsü ve Yönetici paneli seçenekleri |
| **Esc** menüsü | Aynı seçenekler. Düğme `Mugo's UHC` veya **Özel Ayarlar...** adıyla görünür. |
| `/trigger uhc` | Oyuncu menüsü |
| `/trigger mu_menu set 1` | Yönetici paneli |

**Kapat** ile aynı anda gelen bir sayfa değişikliği veya form kaydı iptal edilir. Bir ayarı değiştirdikten sonra yeni ekranı görmeyi bekleyip menüyü kapatın.

G tuşu çalışmıyorsa **Seçenekler → Kontroller** ekranında **Hızlı Eylemler** tuşunun atamasına bakın.

**Yönetici paneli** düğmesini herkes görür, ama panel yalnızca yöneticilerde açılır. Diğerleri **Yönetici ol** ekranını görür.

---

## Yönetici rehberi

### Ana ekran (Yönetim)

En üstte **Sıradaki adım** ne yapmanız gerektiğini söyler. Altındaki listede lobi, kadro ve haritanın durumu renkli görünür: yeşil hazır, sarı sürüyor veya eksik, kırmızı yapılmadı.

Düğmelerde yeşil ✓ biten adımı, sarı ▶ sıradaki adımı gösterir. Bir düğmenin ne yaptığını görmek için farenizi üstünde bekletin.

| Düğme | Ne yapar |
|---|---|
| **1. Lobi** | Lobi kurma onayını açar. |
| **2. Oyuncular ve takımlar** | Kimin oynayacağını ve takımları seçtiğiniz ekranı açar. |
| **3. Haritayı hazırla** | Alanı önceden yükleme onayını açar. |
| **4. Maçı başlat** | Son kontrolü ve maç özetini açar. Hemen başlatmaz. |
| **Maç ayarları** | Süreler, harita, kurallar, yasaklar ve dünya. |
| **Hazırlık durumu** | Yükleme çubuğu, durdurma ve bekleyen başlatmayı iptal etme. |
| **Oyun modum** | Lobideyken sizi Yaratıcı ve Macera modu arasında geçirir. |
| **Oyuncu menüsü** | Oyuncuların gördüğü menüyü açar. |
| **Yöneticiler** | Yönetici listesi, yetki verme ve kaldırma. |

Menü tıklamalarının sohbette yanıt yazmaması için komut yanıtları kapalıdır (`send_command_feedback`). Bu, diğer komutların başarı mesajlarını da gizler, hatalar yine görünür. **Yöneticiler → Komut mesajları** ile açabilirsiniz.

Bütün ekranlarda en alttaki düğme çıkıştır: **‹ Geri** bir önceki ekrana döner, **Vazgeç** işlemi yapmadan çıkar, **Kapat** menüyü kapatır. Bir işlem yapılamazsa açılan ekran nedenini yazar ve düzelten düğmeyi gösterir. Örneğin **Ayarlar çelişiyor** ekranındaki **Ayarı düzelt** sizi ilgili ayara götürür.

### 1. Lobi

Lobi, bulunduğunuz chunk'ın üstünde Y=300 seviyesine kurulur. Orada 13 × 13 blokluk boş alan olmalıdır. Ana dünyada olmanız gerekir.

**Herkesi topla** lobiyi kurar ve herkesi oraya ışınlar. Sonradan bağlananlar da lobiye gelir. Lobide herkes macera modundadır, PvP ve hasar kapalıdır. Lobi maç başlayınca kaldırılır.

### 2. Oyuncular ve takımlar

| Düğme | Ne yapar |
|---|---|
| **Herkesi ekle** | Çevrimiçi herkesi katılımcı yapar. |
| **Oyuncu listesi** | Oyuncuları tek tek yönetir. ✓ oynuyor, – oynamıyor demektir. |
| **Takımları karıştır** | Katılımcıları rastgele takımlara dağıtma onayını açar. |
| **Takım adı ve rengi** | Takımın adını ve rengini değiştirir. |
| **Takım sayısı** | Takım sayısını elle belirler. |
| **Takım başına** | Bir takımdaki oyuncu sayısını elle belirler. |
| **Otomatik ölçek** | Oyuncu sayısına göre ayar seçmeyi açar veya kapatır. |
| **Seçimi temizle** | Çevrimiçi herkesi katılımcılıktan çıkarır. |

Ekranın üstünde kadronun eksik mi, fazla mı olduğu ve ne yapmanız gerektiği yazar.

**Oyuncu listesi**'nde bir isme tıklayınca:

| Düğme | Ne yapar |
|---|---|
| **1–12 numaralı takımlar** | Oyuncuyu katılımcı yapar ve o takıma koyar. |
| **Takımsız ekle** | Oyuncuyu katılımcı yapar, takımı sonra belirlenir. |
| **Maçtan çıkar** | Oyuncuyu maçtan ve takımından çıkarır. |

Takım numarası ayarlı takım sayısından büyükse **Takım sayısını değiştir** düğmesi çıkar.

**Takımları karıştır** ekranındaki **Kura çek** mevcut takımları siler ve yeniden dağıtır.

**Takım adı ve rengi** ekranında önce takımı seçin. **Adı değiştir** ile 1–12 karakterlik bir ad yazıp **Kaydet**'e basın. **Renk seç** ile bir renge tıklayın, renk hemen kaydedilir. O rengi başka takım kullanıyorsa iki takımın rengi yer değiştirir.

> **Oyuncu sayısı tam olmalı.** Maç ancak bütün takımlar doluysa başlar. Örneğin 5 kişiyle ikili takım kurulamaz. Bir kişi daha ekleyin, bir kişiyi çıkarın veya takım başına oyuncu sayısını değiştirin.

### 3. Haritayı hazırla

**Harita ayarları** genişliği ve merkezi değiştirdiğiniz ekrana gider. **Yüklemeyi başlat** maç alanını önceden oluşturur ve her takım için güvenli başlangıç noktası arar. 2000 blokluk harita uzun sürer ve disk alanı ister. İlerleme lobide alt satırda ve **Hazırlık durumu** ekranında görünür. Beklerken takımları düzenleyebilirsiniz.

Yükleme başlamadan önce takımların alana sığıp sığmadığı kontrol edilir. Dar alanlarda daha sık örnek alınır. Yeterli güvenli nokta bulunamazsa farklı noktalarla iki kez daha denenir. Yine olmazsa maç başlamaz ve yöneticiler uyarılır. Bu durumda merkezi değiştirin, haritayı büyütün veya yeni dünya açın.

**Hazırlık durumu** ekranı:

| Düğme | Ne yapar |
|---|---|
| **Yenile** | Yükleme çubuğunu ve durumu günceller. |
| **Maçı başlat ›** | Başlatma onayına gider. |
| **Yüklemeyi durdur** | Harita hazırlığını iptal eder. Oluşmuş arazi silinmez. |
| **Başlatmayı iptal et** | Bekleyen başlatmayı veya geri sayımı durdurur, ayarların kilidini açar. |

### 4. Maçı başlat

Onay ekranında maçın özeti ile lobi, kadro ve haritanın durumu görünür. **Ayarları gözden geçir** maç ayarlarına gider. **Maçı başlat** düğmesine bastıktan sonra:

- Kadro eksikse beklenir ve neyin beklendiği ekranda yazar. Takımlar tamamlanınca kendiliğinden devam eder.
- Harita hazır değilse hazırlanır ve ayarlar kilitlenir.
- Her şey hazır olunca 10 saniyelik geri sayım başlar.
- Geri sayımda bir katılımcı veya başlatan yönetici çıkarsa sayım durur. Yeniden **Maçı başlat**'a basmanız gerekir.
- Takımlar yerlerine ışınlanır. Herkes yerleşene kadar kimse hareket edemez. Kilit açılınca saat 00:00'dan başlar.

### Maç sırasında (Maç yönetimi)

Maç başlayınca aynı panel bu ekrana dönüşür. Ayarlar ve takımlar kilitlidir.

| Düğme | Ne yapar |
|---|---|
| **Yenile** | Bilgileri günceller. |
| **Hayattakiler** | Çevrimiçi yaşayan oyuncuları listeler. |
| **PvP’yi aç** | PvP'yi beklemeden açar. |
| **PvP’yi kapat** | PvP açıkken onun yerinde görünür. Planlanan PvP dakikası henüz gelmediyse o dakikada yeniden açılır. |
| **Daralmayı başlat** | Sınırı beklemeden küçültmeye başlar. |
| **Oyuncu menüsü** | Oyuncuların gördüğü menüyü açar. |
| **Maçı bitir** | Maçı kazanan ilan etmeden bitirir. |
| **Yöneticiler** | Yönetici listesi, yetki verme ve kaldırma. |

PvP, daralma ve bitirme düğmeleri önce onay ister. Ekranda geçen süre ve finale kalan süre, PvP durumu, sıradaki olay, yaşayanlar ve sınır da görünür.

Oyuncuların şikâyet ve yardım istekleri sohbetinize düşer. Bunları yalnızca `mu_admin` etiketi olanlar görür. Datapack kimseye otomatik ceza vermez.

### Maç bittikten sonra

Sonuç ve istatistikler sohbette yazılır. Eski sonuçları görmek için önce **Yöneticiler → Komut mesajları** ayarını açın, sonra `/data get storage mugos:game history` yazın. Oyun kuralları ve zorluk maçtan önceki hâline döner. Envanterler ve arazi geri gelmez. Yeni maç için yeni dünya açın. Aynı dünyada başlatmaya çalışırsanız panel uyarır.

### Maç ayarları

Ayarları maç başlamadan değiştirin. Seçimleriniz sunucu yeniden başlasa da korunur.

| Düğme | Ne yapar |
|---|---|
| **Otomatik ölçek** | Takım, süre ve harita boyutunu katılımcı sayısına göre seçer. |
| **Süreler** | PvP, daralma, meetup ve final zamanı. |
| **Harita ve sınır** | Merkez, genişlik ve sınır aşamaları. |
| **Oynanış kuralları** | Zorluk, Nether ve ekran bilgileri. |
| **Yasaklar** | Yasak eşyalar ve köylü ticareti. |
| **Dünya** | Hava, gece-gündüz ve yaratıklar. |
| **Tüm ayarları varsayılana döndür** | Onay ister. **Sıfırla** derseniz ayarlar sıfırlanır, oyuncular ve takımlar korunur. |

Bir sayıyı değiştirmek için ayara tıklayın, kaydırıcıyı çekin veya sayıyı yazın, sonra **Kaydet**'e basın. Değer aralık dışındaysa kaydedilmez, ekran açık kalır ve izin verilen aralığı yazar. **Varsayılana dön** yalnızca o ayarı sıfırlar.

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

| Takım sayısı | Final | PvP | Daralma | Meetup |
|---:|---:|---:|---:|---:|
| 2–3 | 50 dk | 10. dk | 18. dk | 37. dk |
| 4–5 | 60 dk | 13. dk | 23. dk | 47. dk |
| 6–8 | 75 dk | 17. dk | 29. dk | 58. dk |
| 9–12 | 90 dk | 20. dk | 35. dk | 70. dk |

Harita ikili takımlarda 1000–2000 blok, daha kalabalık takımlarda 2500–4000 blok olur. Takım sayısını, takım başına oyuncuyu, genişliği, final zamanını, PvP, daralma veya meetup zamanını elle kaydederseniz otomatik ölçek kapanır. Diğer ayarlar onu etkilemez.

#### Süreler

| Ayar | Varsayılan | Aralık | Anlamı |
|---|---:|---:|---|
| **Final zamanı** | 90 dk | 20–180 | Sınır bu dakikada durur. Son daralma finalden 10, ani ölüm 5 dakika önce başlar. |
| **PvP açılışı** | 20. dk | 0–120 | Oyuncuların birbirine hasar verebileceği an. |
| **Daralma başlangıcı** | 35. dk | 0–120 | Sınırın küçülmeye başladığı an. |
| **Daralma süresi** | 45 dk | 0–120 | İlk daralmanın uzunluğu. Sığmazsa kendiliğinden kısalır. |
| **Meetup** | 70. dk | 0–175 | Herkesin yüzeye çıkacağı an. |
| **Koruma** | 30 sn | 0–120 | Başlangıçta hasar almama süresi. |
| **Bağlantı süresi** | 300 sn | 30–900 | Oyundan düşen oyuncunun dönme süresi. |

#### Meetup cezası

**Maç ayarları → Süreler → Meetup cezası** ekranında aşağıdaki süreleri saniye cinsinden değiştirebilirsiniz. Otomatik ölçek bu ayarları değiştirmez.

| Ayar | Varsayılan | Aralık | İşlev |
|---|---:|---:|---|
| İlk çıkış | 60 | 10–300 | Meetup başladığında yer altında olanlara tanınan süre |
| Tekrar giriş | 15 | 1–120 | Yüzeye çıktıktan sonra tekrar yer altına girenlere tanınan süre |

Süre dolunca yüzeye dönene kadar parlarsınız. Rakipler sizi blokların arkasından görebilir. Meetup cezası can götürmez. Finalde herkes parlamaya devam eder.

#### Harita ve sınır

| Ayar | Varsayılan | Aralık | Anlamı |
|---|---:|---:|---|
| **Başlangıç** | 2000 | 100–50.000 | Haritanın ilk kenar uzunluğu. |
| **İlk hedef** | 200 | 20–2000 | İlk daralma bittiğinde kalan alan. |
| **Ani ölüm** | 100 | 5–1000 | Ani ölüm başlarken kalan alan. |
| **Final** | 1 | 1–500 | Finalde sabit kalan alan. |
| **Merkez X**, **Merkez Z** | 0, 0 | ±29.000.000 | Haritanın merkezi. |
| **Merkezi buraya al** | | | Durduğunuz yeri merkez yapar. |
| **Takım mesafesi** | Otomatik | 1–20.000 | Takımların başlangıçları arasındaki en az mesafe. |
| **Sınır payı** | Otomatik | 1–20.000 | Başlangıç noktalarının sınıra en az uzaklığı. Sınır hasarını etkilemez. |
| **Sınır toleransı** | 0 | 0–100 | Sınırın kaç blok dışına kadar hasar alınmayacağı. |
| **Merkez kontrolü** | açık | | Merkezde okyanus veya yüksek dağ varsa başlatmayı engeller. |

Merkez veya genişlik değişirse haritayı yeniden hazırlayın.

**Takım mesafesi** ve **Sınır payı** başlangıç genişliğine göre ayrı ayrı hesaplanır. Bir değeri **Kaydet** ile sabitlerseniz genişlik değiştiğinde o değer korunur. Tekrar otomatik hesaplamak için aynı ayarı açıp **Varsayılana dön** düğmesine basın. Bu seçimler oyuncu sayısına göre çalışan **Otomatik ölçek** ayarından bağımsızdır. Mesafeler değişirse haritayı yeniden hazırlayın.

| Genişlik (blok) | Takım mesafesi | Sınır payı |
|---:|---:|---:|
| 100 | 12 | 5 |
| 300 | 50 | 20 |
| 500 | 80 | 30 |
| 1000 | 150 | 50 |
| 1500 | 250 | 75 |
| 2000 | 350 | 100 |
| 3000 | 500 | 150 |
| 4000 | 700 | 200 |

Ara değerler doğrusal hesaplanır ve aşağı yuvarlanır. 4000 bloktan sonra aynı oranlar korunur. Küçük haritalarda **İlk hedef** değerini başlangıç genişliğinden küçük tutun.

#### Oynanış kuralları

Bu ekranda ve **Dünya** ekranında her ayarın yanında yeşil **Açık** veya kırmızı **Kapalı** yazar. Tıkladığınız an değişir.

| Düğme | Varsayılan | Ne yapar |
|---|---|---|
| **Zorluk** | Zor | Kolay, Normal ve Zor arasında geçer. |
| **Nether** | kapalı | Kapalıyken Nether'e giren oyuncu geri gönderilir. Meetup başladığında Nether kapanır. End her zaman kapalıdır. |
| **Takım yönü oku** | açık | Alt satırda aynı boyuttaki en yakın yaşayan takım arkadaşınızın yönünü, adını ve canını gösterir. |
| **Alt satır** | açık | Maç süresini, sayaçları, sınırı ve koordinatları gösterir (actionbar). |
| **Skor tablosu** | kapalı | Sağda maç ve takım bilgilerini gösterir (scoreboard). |
| **Üst çubuk** | kapalı | Maç süresini ve sıradaki olaya kalan zamanı gösterir (bossbar). |
| **Ölüm mesajları** | açık | Oyunun kendi ölüm mesajları. |
| **Gelişim mesajları** | açık | Kazanılan gelişimler sohbette görünür. |

Takım arkadaşları birbirine hiçbir zaman hasar veremez, PvP açıkken de. Bunun ayarı yoktur. Oyundan düşen arkadaşınızın yerinde kalan karakter de korunur. Lav ve ateş gibi dolaylı hasarlar ise işler.

#### Yasaklar

Hepsi varsayılan olarak serbesttir: **Büyülü altın elma**, **Ölümsüzlük totemi**, **Yenilenme iksiri**, **Yenilenme güveci**, **Köylü ticareti** ve **Gürz**. Tıklayarak **Yasak** ve **Serbest** arasında geçirin. Yasak eşya envanterden silinir ve oyuncuya nedeni yazılır. Normal altın elma ve anlık iyileştirme iksiri her zaman serbesttir.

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
| **Maç durumu** | Geçen süre ve finale kalan süre, PvP, sıradaki olay, yaşayanlar, sınır, sizin ve takımınızın öldürmeleri. | `/trigger uhc set 8` |
| **Takımım** | Takım arkadaşlarınızın canı, öldürmeleri ve durumu. | `/trigger uhc set 2` |
| **Takım sohbeti** | Mesajı yazıp **Gönder**'e basın. Yalnızca takımınız görür. | `/tm mesaj` |
| **Koordinat paylaş** | Yerinizi yalnızca yaşayan takım arkadaşlarınıza gönderir. | `/trigger uhc set 3` |
| **Kurallar** | Oyuncu kuralları. **Yasak eşyalar ve ayarlar** düğmesi maç ayarlarına gider. | `/trigger uhc set 5` |
| **Maç ayarları** | Bu maçın süreleri, haritası ve yasakları. | `/trigger uhc set 6` |
| **Yöneticiye ulaş** | Konu seçin. Yöneticiler adınızı ve yerinizi görür. | `/trigger uhc set 11` |
| **Oyuncu şikâyet et** | Önce oyuncuyu, sonra nedeni seçin. Yalnızca yöneticiler görür. | `/trigger uhc set 10` |

Maç başlamadan **Maç durumu** ve **Takımım** boştur. Bilgiler menü açıkken kendiliğinden değişmez, **Yenile**'ye basın.

Şikâyet nedenleri: **Hile veya X-Ray**, **PvP öncesi zarar verme**, **Takım öldürme**, **Takımlar arası ittifak**, **Yayından konum öğrenme**, **Diğer**.

Yardım konuları: **Takıldım**, **Bağlantı sorunu**, **Kural sorusu**, **Oyun hatası**, **Yönetici gelsin**.

İki bildirim arasında 10 saniye beklemeniz gerekir. Çevrimiçi yönetici yoksa bildiriminiz kimseye ulaşmaz ve ekranda bu yazar.

### Ekranda ne görünür

Maçtan önce **Maç ayarları → Oynanış kuralları** bölümünden üç göstergeyi ayrı ayrı açıp kapatabilirsiniz. Varsayılan olarak yalnızca alt satır açıktır.

| Yer | Bilgi |
|---|---|
| Üstteki çubuk | Yaklaşan olay ve kalan süresi |
| Sağdaki tablo | Süre, PvP durumu, yaşayan oyuncu ve takım sayısı, sınır, sıradaki olay, takım öldürmesi, takım arkadaşlarının canı |
| Alt satır | Maç süresi, PvP ve alan sayacı, sınır genişliği, `XYZ` koordinatınız ve takım yönü bilgisi |
| TAB listesi | `⚔ 2` oyuncunun iki rakip elediğini, `✖ Elendi` maçtan elendiğini gösterir. |

Oyuncuların canı TAB listesinde, isimlerinin altında veya bağlantısı kopan oyuncunun mankeninde görünmez. Takım yönü oku açıksa `↗ Bora ❤16` gibi bir gösterge görürsünüz. Çok yakındayken ok yerine `◆` çıkar. Uygun takım arkadaşı yoksa bu bölüm gizlenir. Can göstergesi 15 ve üstünde yeşil, 7–14 arasında sarı, 6 ve altında kırmızıdır.

Ana dünyada sınıra 20 blok veya daha az kaldığında alan bilgisi ve sınır genişliği kırmızıya döner. Alan 200 bloktan dar olduğunda uyarı mesafesi genişliğin %10’una iner. Sınırın dışında uyarı devam eder.

`±500` yazıyorsa sınır, merkezden her yöne 500 blok uzaktadır. 20 can puanı 10 kalptir.

### Oyunun temel kuralları

- Tek canınız var. Ölünce eşyalarınız yere düşer ve izleyici olursunuz.
- Can kendiliğinden yenilenmez. Yemek yalnızca açlığı giderir. Altın elma ve anlık iyileştirme iksiri can verir.
- PvP açılana kadar rakibe lav, ateş veya tuzakla da zarar vermek yasaktır.
- Meetup başlayınca yüzeye çıkın ve merkeze ilerleyin. Yüzeyden 6 bloktan fazla uzaklaşırsanız uyarı alırsınız. Varsayılan olarak ilk çıkış için 60 saniyeniz, tekrar girişte 15 saniyeniz var. Parlamaya 30 saniye kala sohbet uyarısı gelir. Son 10 saniye ekranda sayılır. Süre dolunca yüzeye dönene kadar parlarsınız.
- Hile, X-Ray, minimap ve takımlar arası ittifak yasaktır.

Tam liste oyundaki **Kurallar** ekranındadır.

### Oyundan düşerseniz

Bulunduğunuz yerde aynı can, zırh ve eşyalarla bir karakter kalır. Karakter darbelerle geri tepmez. Yalnızca alan dışında kalan karaktere sınır hasarı ve PvP açıkken rakiplerin saldırıları can kaybettirir. Takım arkadaşları, yaratıklar ve çevre hasarı canını azaltmaz.

- 5 dakika içinde dönerseniz karakterin yerinden, onun canıyla devam edersiniz.
- Karakter ölürse veya süre dolarsa elenirsiniz. Eşyalar bir kez düşer.
- Maç saati sizi beklemez. Maç başlarken yerleşme sırasında bağlantınız kesilirse maç başladığında yerinizde bir karakter kalır.

### Ölürseniz

Takım arkadaşınız yaşıyorsa yalnızca onu izlersiniz. Takımınız tamamen elenince serbestçe izleyebilirsiniz.

---

## Maçın akışı

24 oyunculu varsayılan maç:

| Zaman | Olay | Sınır genişliği |
|---|---|---:|
| 00:00 | Maç başlar, 30 saniye hasar koruması | 2000 |
| 00:30 | Koruma biter | 2000 |
| 20:00 | PvP açılır | 2000 |
| 35:00 | Sınır daralmaya başlar | 2000 → 200 |
| 70:00 | Meetup: yüzeye çıkın, merkeze ilerleyin | 600 |
| 80:00 | Son daralma | 200 → 100 |
| 85:00 | Ani ölüm | 100 → 1 |
| 90:00 | Final başlar, sınır sabitlenir | 1 |

Önemli olaylardan önce uyarı gelir. PvP ve final için son 10 saniye sayılır.

**Meetup nasıl denetlenir?** Oyun her saniye bulunduğunuz sütundaki yüzey yüksekliğini kontrol eder. Yapraklar hesaba katılmaz. Yüksek çatılar ve köprüler yüzey sayılabilir. Aynı ceza bağlantısı kesilen oyuncunun mankenine de uygulanır. Nether’deki oyuncular geri gönderilir. Orada kalan mankenlerin de ceza sayacı işler. Bağlantınız kesilip geri geldiğinizde süre baştan başlamaz.

**Kazanan nasıl belirlenir?** Tek takım kalınca maç hemen biter. Son takımlar aynı anda elenirse maç berabere biter. Final başladığında birden fazla takım varsa PvP açılır ve yaşayan oyuncularla mankenler parlar. Maç saati ilerler. Öldürme sayısı, oyuncu sayısı ve toplam can kazananı belirlemez.

Maç sonunda MVP, en çok öldürme, en uzak öldürme, hasar, iyileşme, elmas, altın elma, ilk ölüm ve en uzun hayatta kalma istatistikleri yazılır.

---

## Sorun giderme

| Sorun | Çözüm |
|---|---|
| G tuşunda veya Esc menüsünde `Mugo's UHC` yok | Dünyayı kapatıp açın, sunucuyu yeniden başlatın. `/reload` yetmez. Sonra `/datapack list` ile kontrol edin. |
| Komut yazınca yanıt görünmüyor | **Yöneticiler → Komut mesajları** ayarını açın. |
| Yönetici paneli açılmıyor | **Yönetici ol** düğmesine basın veya `/tag @s add mu_admin` yazın. |
| **Yönetici ol** işe yaramıyor | Komut izniniz yok. Sunucuda operatör olun, tek oyunculu dünyada komutları açın. |
| `/tag` çalışmıyor | Operatör değilsiniz veya dünyada komutlar kapalı. |
| "Önce lobi kurun" | Ana dünyada **1. Lobi → Herkesi topla** adımını yapın. |
| "Y=300–303 boş olmalı" | Başka bir chunk'a gidip lobiyi yeniden kurun. |
| "Katılım eksik veya fazla" | Katılımcı sayısı takım sayısı × takım başına oyuncu olmalı. |
| "Kadro bekleniyor" | Eksik veya takımsız oyuncu var. **Oyuncu listesi**'nden kontrol edin. |
| Her düğme Hazırlık durumunu açıyor | Başlatma bekliyor ve ayarlar kilitli. **Başlatmayı iptal et**'e basın. |
| "Geri sayım durdu" | Bir oyuncu veya başlatan yönetici çıktı. Herkes gelince yeniden başlatın. |
| "Harita çok dar" | Takım mesafesi ve sınır payı için **Varsayılana dön** seçeneğini kullanın veya başlangıç genişliğini artırın. |
| "Arazi tarandı. Güvenli başlangıç sayısı…" | Merkezi değiştirin, haritayı büyütün veya yeni dünya açın. |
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
- Geçici sunucuda 96 yapay oyuncuyla maç akışı ve 12 eşzamanlı bağlantı kesintisi test edildi. Kalabalık bir canlı sunucuda henüz denenmedi. Turnuvadan önce kısa bir deneme maçı yapın.

---

## Geliştiriciler için

| Ne | Nerede |
|---|---|
| Bütün varsayılan ayarlar | `data/mugos/function/defaults.mcfunction` |
| Türkçe duyurular | `data/mugos/function/messages` |
| Eleme ve sonuç metinleri | `out`, `npc/end` ve `result/report` dosyaları |
| Menüler | `data/mugos/function/ui` ve `data/mugos/function/player` |
