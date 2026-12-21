<div align="center">

<h1>Dodaios — Türkçe çatal</h1>

<p><b>Dodaios'un Türkçe arayüzlü, ek kodlama ajanlarıyla genişletilmiş topluluk çatalı.</b></p>

<p>
  <a href="#neler-farklı">Neler farklı</a> ·
  <a href="#durum">Durum</a> ·
  <a href="#kurulum-windows">Kurulum</a> ·
  <a href="#model-yönlendirici-omniroute--9router">Model yönlendirici</a> ·
  <a href="#güncel-tutma">Güncel tutma</a> ·
  <a href="#lisans-ve-kaynak">Lisans</a>
</p>

</div>

> Bu depo resmî Dodaios değildir. [Dodaios/Dodaios](https://github.com/Dodaios/Dodaios) projesinden
> türetilmiş bağımsız bir çataldır. Türkçe çalışmalar **`turkce`** dalındadır; `main` dalı ana
> projenin değiştirilmemiş kopyasıdır.

## Neler farklı

| Alan | Değişiklik |
|---|---|
| Arayüz dili | Ayarlar > Diller'de ve ilk kurulum sihirbazında **Türkçe** seçilebilir. 18.630 arayüz metninin 18.334'ü (%98) çevrildi; ana projeye sonradan eklenen metinler İngilizce görünür. |
| Sistem cümleleri | Asistanın hata, durum ve sesli bildirim cümlelerinin tamamı (514) Türkçe. Türkçe konuşulduğunda bu mesajlar da Türkçe gelir. |
| Dil algılama | Kısa Türkçe cevaplarda ("tamam", "ok") konuşma dili artık İngilizceye kaymaz. |
| Kodlama ajanları | **Freebuff** (ücretsiz) ve **OpenCodex** ajan listesine eklendi; OpenCodex kendi logosuyla görünür. **OpenCode** ana projede zaten hem kodlama ajanı hem model sağlayıcısı olarak var. |
| Tasarımlar | Ayarlar > Tasarımlar'a dört hazır görünüm eklendi: **Nebula** (lacivert-mor, parıltı), **Izgara** (terminal yeşili), **Aurora** (mor-mavi renk geçişi), **Pro Siyah** (sade siyah, camgöbeği). Her birinin koyu ve açık hâli var; Dodaios'un kendi görünümü varsayılan kalır. |
| Model yönlendirici | **OmniRoute** veya **9router**, "Yerel sunucu (OpenAI uyumlu)" kartıyla `http://localhost:20128/v1` adresinden bağlanır. Bkz. [Model yönlendirici](#model-yönlendirici-omniroute--9router). |
| Yardımcı betikler | `scripts/turkce-guncelle.ps1`: çatalı ana projeyle günceller. `scripts/translate_locale.py`: eksik çevirileri kendi modelinizle tamamlar. |

## Durum

- Ön yüz tip denetimi ve testleri (577 test) ile arka uç dil testleri geçiyor.
- Windows kurulum dosyası var (aşağıda). Kurulum adımları deneme modunda baştan sona doğrulandı;
  gerçek bir kurulumla uygulamanın uçtan uca çalışması henüz denenmedi. Sorun görürseniz
  [Issues](https://github.com/NoviceSeeker/Dodaios/issues) bölümüne yazın.
- Çeviriler büyük ölçüde makine destekli yapıldı; yer yer daha doğal bir ifade gerekebilir.

## Kurulum (Windows)

1. **[Dodaios-Turkce-Kurulum.cmd](https://github.com/NoviceSeeker/Dodaios/releases/download/kurulum-1/Dodaios-Turkce-Kurulum.cmd)**
   dosyasını indirin ve çift tıklayın. Windows "tanınmayan uygulama" uyarısı gösterirse
   "Ek bilgi > Yine de çalıştır" deyin.
2. Kurulum, resmî Dodaios kurulum programını bu çatalın `turkce` dalı için çalıştırır: kodu
   `%USERPROFILE%\.dodaios` klasörüne indirir, Python paketlerini kurar, arayüzü derler ve
   Başlat menüsüne "Dodaios" kısayolunu ekler. İlk kurulum 10-30 dakika sürebilir.
3. Uygulama açılınca **Ayarlar > Diller**'den **Türkçe**'yi seçin.

Gerekenler: Git, Node.js 20+ ve Python 3.11-3.14. Bilgisayarınızda yalnızca Python 3.15 varsa
önce `winget install Python.Python.3.13` ile 3.13 kurun; kurulum dosyası uygun sürümü kendisi bulur.

- **Güncelleme:** Aynı kurulum dosyasını tekrar çalıştırın. Uygulama, güncellemeleri resmî
  İngilizce sürüm yerine bu çataldan bekleyecek şekilde ayarlanır.
- **Kaldırma (PowerShell):** `& "$env:USERPROFILE\.dodaios\install\uninstall.ps1"`, ardından
  isterseniz `[Environment]::SetEnvironmentVariable('JARVIS_OFFICIAL_REPO_SLUG', $null, 'User')`.

<details>
<summary>Geliştiriciler için: kaynaktan çalıştırma</summary>

```powershell
git clone -b turkce https://github.com/NoviceSeeker/Dodaios.git dodaios-turkce
cd dodaios-turkce
py -3.13 -m venv .venv
.venv\Scripts\python scripts\pip_install.py -e ".[full]"
cd dodaios\ui\web\frontend; npm.cmd ci; npm.cmd run build; cd ..\..\..\..
.\run.bat
```
</details>

## OpenCode

OpenCode, ana Dodaios'ta zaten tanımlıdır; ek kurulum gerekmez:

- **Kodlama ajanı:** Ajan IDE'de terminal açarken "OpenCode" seçilir. Kurulu değilse Dodaios
  `npm i -g opencode-ai` ile kurmayı önerir.
- **Model sağlayıcısı:** API Anahtarları > OpenCode kartı. Giriş `opencode auth login` ile yapılır;
  giriş yapılmazsa OpenCode'un ücretsiz modelleri kullanılır. Dodaios'ta anahtar saklanmaz.

## Ajan kurulumları

| Ajan | Nasıl kurulur |
|---|---|
| Freebuff | Dodaios'taki **Kur** düğmesi (`npm install -g freebuff`). Freebuff'ın resmî logosu olmadığı için baş harfiyle görünür. |
| OpenCodex | Dodaios kurulum sayfasını açar: [opencodex.me](https://opencodex.me/getting-started/installation/). Windows için .msi dosyası en kolayıdır. Komut adı `ocx`. Tek tıkla npm kurulumu bilerek yok: OpenCodex `--allow-scripts=bun` ister, düz `npm install -g` eksik kurar. |
| OpenCode | Dodaios'taki **Kur** düğmesi (`npm i -g opencode-ai`). |

Hiçbir ajan kendiliğinden kurulmaz; Dodaios sadece siz istediğinizde kurar.

## Model yönlendirici (OmniRoute / 9router)

Yönlendirici, birçok ücretsiz ve ücretli modeli tek bir adresten verir; biri yanıt vermezse
diğerine geçer. İkisi de aynı adresi kullanır, **aynı anda yalnızca birini çalıştırın.**

1. Kurun (OmniRoute için 3.8.49 veya üstü şarttır; daha eski sürümlerde kritik bir uzaktan kod
   çalıştırma açığı vardır, CVE-2026-88062):
   ```powershell
   npm.cmd install -g omniroute      # veya: npm.cmd install -g 9router
   omniroute                         # veya: 9router
   ```
2. Açılan panelde dinleme adresinin yalnızca bu bilgisayar (`127.0.0.1`) olduğundan emin olun,
   varsayılan bir şifre varsa değiştirin ve kullanmak istediğiniz sağlayıcıları bağlayın.
3. Dodaios'ta **API Anahtarları > Yerel sunucu (OpenAI uyumlu)** kartına sunucu adresi olarak
   `http://localhost:20128/v1` yazın; panel bir anahtar veriyorsa onu da girin.

> Yönlendirici, isteklerinizi bağladığınız bulut sağlayıcılarına iletir; yani metniniz bu
> bilgisayardan çıkar. Müşteri, fiyat, GTIN gibi gizli verileri yönlendirici yerine yerel
> modelle (Ollama) işleyin.

Kaldırmak için: `npm.cmd uninstall -g omniroute` (veya `9router`).

## Güncel tutma

Ana Dodaios'taki yenilikleri bu çatala almak için deponun klasöründe:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\turkce-guncelle.ps1
```

Betik önce GitHub'daki `main` dalını ana projeyle eşitler, sonra yenilikleri `turkce` dalına birleştirir.
Çakışma çıkarsa hiçbir şey göndermez ve uyarır.

## Lisans ve kaynak

Bu çatal, [Dodaios](https://github.com/Dodaios/Dodaios) projesinin Apache License 2.0 lisanslı
kaynak kodundan türetilmiştir. Lisans metni `LICENSE`, atıf bilgileri `NOTICE` dosyasındadır ve olduğu
gibi korunmuştur. "Dodaios" adı ve logosu ana projeye aittir. Bu çatal ana proje tarafından
yayımlanmaz ve desteklenmez.

Ana projenin İngilizce tanıtımı: [README.md](https://github.com/NoviceSeeker/Dodaios/blob/turkce/README.md) · Eski Türkçe özet: [docs/i18n/README.tr.md](https://github.com/NoviceSeeker/Dodaios/blob/turkce/docs/i18n/README.tr.md)
