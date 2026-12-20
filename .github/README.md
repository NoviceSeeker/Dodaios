<div align="center">

<h1>Dodaios — Türkçe çatal</h1>

<p><b>Dodaios'un Türkçe arayüzlü, ek kodlama ajanlarıyla genişletilmiş topluluk çatalı.</b></p>

<p>
  <a href="#neler-farklı">Neler farklı</a> ·
  <a href="#durum">Durum</a> ·
  <a href="#kaynaktan-çalıştırma-windows">Kaynaktan çalıştırma</a> ·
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
| Kodlama ajanları | **Freebuff** (ücretsiz) ve **OpenCodex** ajan listesine eklendi. **OpenCode** ana projede zaten hem kodlama ajanı hem model sağlayıcısı olarak var. |
| Model yönlendirici | **OmniRoute** veya **9router**, "Yerel sunucu (OpenAI uyumlu)" kartıyla `http://localhost:20128/v1` adresinden bağlanır. Bkz. [Model yönlendirici](#model-yönlendirici-omniroute--9router). |
| Yardımcı betikler | `scripts/turkce-guncelle.ps1`: çatalı ana projeyle günceller. `scripts/translate_locale.py`: eksik çevirileri kendi modelinizle tamamlar. |

## Durum

- Ön yüz tip denetimi ve testleri (577 test) ile arka uç dil testleri geçiyor.
- **Henüz kurulum dosyası (Setup.exe) yok.** Uygulama şimdilik kaynaktan çalıştırılır.
- Bu daldan derlenen uygulama Windows'ta henüz uçtan uca denenmedi; sorun görürseniz
  [Issues](https://github.com/NoviceSeeker/Dodaios/issues) bölümüne yazın.
- Çeviriler büyük ölçüde makine destekli yapıldı; yer yer daha doğal bir ifade gerekebilir.

## Kaynaktan çalıştırma (Windows)

Gerekenler: Git, Node.js 20+ ve Python 3.11–3.14 (3.15 desteklenmez).

```powershell
git clone -b turkce https://github.com/NoviceSeeker/Dodaios.git dodaios-turkce
cd dodaios-turkce

# Python ortamı ve paketler
py -3.13 -m venv .venv
.venv\Scripts\python scripts\pip_install.py -e ".[full]"

# Arayüzü derle
cd dodaios\ui\web\frontend
npm.cmd ci
npm.cmd run build
cd ..\..\..\..

# Uygulamayı aç
.\run.bat
```

Açıldıktan sonra **Ayarlar > Diller**'den **Türkçe**'yi seçin.

## OpenCode

OpenCode, ana Dodaios'ta zaten tanımlıdır; ek kurulum gerekmez:

- **Kodlama ajanı:** Ajan IDE'de terminal açarken "OpenCode" seçilir. Kurulu değilse Dodaios
  `npm i -g opencode-ai` ile kurmayı önerir.
- **Model sağlayıcısı:** API Anahtarları > OpenCode kartı. Giriş `opencode auth login` ile yapılır;
  giriş yapılmazsa OpenCode'un ücretsiz modelleri kullanılır. Dodaios'ta anahtar saklanmaz.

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
