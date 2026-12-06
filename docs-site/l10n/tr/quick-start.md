# Hızlı başlangıç

Oturum açın ve ilk botunuza bir görev verin. Yaklaşık 15 dakika.

Casama, Casama Cloud'da ya da kendi bilgisayarınızda veya sunucunuzda çalışır. Çoğu kişi Casama Cloud ile başlar.

[Casama Cloud](https://casama.ai/download)'u uygulamadan veya [app.casama.ai](https://app.casama.ai) adresinden edinin ve [5. adıma](#_5-meet-your-first-bot) geçin. Telegram'da [@casama_ai_bot](https://t.me/casama_ai_bot) hesabına mesaj göndererek, **get@casama.app** adresine e-posta göndererek veya [Messenger](https://m.me/1539129842611601) üzerinden Casama'ya mesaj göndererek hiçbir şey yüklemeden de başlayabilirsiniz. Bkz. [Sohbet uygulamaları](/guide/chat-apps).

<ReelEmbed id="k4" />

## 1. Ya da kendi sunucunuzu çalıştırın

Tek bir kişinin kişisel kullanımı için ücretsiz; işletme kullanımı için bir [lisans](/self-hosting/licenses) gerekir. Birini seçin:

- **Bilgisayarınızda:** casama.ai'dan indirilen Mac uygulamasında veya Windows ya da Linux uygulamasında, oturum açma ekranında **Bu Mac'te çalıştır**'ı (**Bu bilgisayarda çalıştır**) seçin. Bkz. [Bilgisayarınıza kurun](/self-hosting/desktop). Kurulum 2 ile 4 arasındaki adımları kapsar.
- **Bir sunucuda:** `casama selfhost install --domain casama.example.com` (veya `--local`) komutunu çalıştırın. Bkz. [Bir sunucuya kurun](/self-hosting/server).

## 2. Bir istemci yükleyin

- **Uygulamalar**: iOS, iPadOS, Android, macOS, Windows, Linux ve web. Mac'te botların Mac'inizi kullanmasını veya üzerinde bir sunucu çalıştırmak istiyorsanız uygulamayı Mac App Store yerine [casama.ai/download](https://casama.ai/download) adresinden edinin; bkz. [hangi Mac uygulamasını edinmeli](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- **CLI**: `brew install stackwares/tap/casama` veya [sürümler sayfasından](https://github.com/casama-ai/casama-releases/releases) bir ikili dosya indirin. Bkz. [CLI](/develop/cli).

## 3. Sunucunuzda oturum açın

**Uygulamada:**

1. **Başlayalım**'a dokunun.
2. **Diğer seçenekler**'e, ardından mevcut sunucuyu gösteren düğmeye (**Sunucu:** ve ardından bir adres) dokunun. Sunucunuzun adresini (örneğin `https://casama.example.com` veya `--local` komutunun yazdırdığı adres) girin ve **Bağlan**'a dokunun.
3. **E-postayla devam et** → **Bunun yerine parola kullan** → **Yeni misiniz? Hesap oluşturun**'a dokunun ve bir e-posta ile parola girin.

Bir sunucudaki ilk hesap onun sahibi olur.

::: info E-posta bağlantıları, Google ve Apple
E-postayla gönderilen bir bağlantıyla oturum açmak sunucunun e-posta göndermesini, Google ve Apple ile oturum açmak ise bunların sunucuda kurulmuş olmasını gerektirir. Yeni bir sunucuda ikisi de yoktur; bu yüzden bir parolayla başlayın. Bkz. [Yapılandırma](/self-hosting/configuration).
:::

**CLI ile:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. Bir model ekleyin

Botların bir modele ihtiyacı vardır. Casama Cloud'da zaten bir modelleri vardır. Kendi sunucunuzda **Ayarlar** → **Model anahtarları** bölümünü açın ve şunlardan birini seçin:

- Zaten ödediğiniz bir ChatGPT planını kullanmak için **ChatGPT ile devam et**. Bunun için masaüstü uygulaması veya CLI'de `casama credential chatgpt` gerekir.
- OpenRouter, OpenAI, Anthropic, Google veya xAI için **Anahtar ekle**.
- Ollama, LM Studio veya vLLM ile sunulan yerel bir model için **Anahtar ekle** → **OpenAI uyumlu sunucu**. Sunucunun ulaşabileceği bir adres kullanın: kendi sunucunuzda bu, `localhost` yerine model makinesinin ağ adresidir ve `OUTBOUND_ALLOW_CIDRS` ile izin verilir (bkz. [Yapılandırma](/self-hosting/configuration)). Yerel bir modele yapılan çağrılar ücretsizdir.

CLI ile:

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. İlk botunuzla tanışın

İlk kez oturum açtığınızda uygulama **Botlar size nasıl hitap etsin?** diye sorar, ardından adınızla bir çalışma alanı ve Casama adlı kişisel bir bot oluşturur ve sohbetini açar. Bu, botun **Genel** sohbetidir; kısa sorular, özetler ve önerileri buraya düşer. Sohbet boş başlar; **Uygulamalarınızı bağlayın** kutucuğu ve dokunabileceğiniz birkaç başlangıç isteği bulunur. Her şeyi kendiniz mi kurmak istiyorsunuz? Çalışma alanı oluşturulurken **Elle kur**'u seçin.

İlk botunuzda bilgilendirmeler açıktır: her sabah bir özet gönderir, gün içinde de yardım edebileceği şeyleri arar ve bunları kabul edip kapatabileceğiniz öneriler olarak sunar. Bkz. [Rutinler ve tetikleyiciler](/guide/routines#check-ins).

CLI ile:

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. Ona gerçek bir iş verin

Bilgisayarına ihtiyaç duyan bir görev deneyin:

> GitHub'da en çok yıldız almış beş Rust web çatısını bul, en son sürümlerini karşılaştır ve bir tabloyu `frameworks.md` dosyasına kaydet.

Çalışmasını izlemek için botun bilgisayarını açın. Riskli bir şey yapmak istediğinde sohbette ve bildirim olarak bir onay görünür. Yukarıdaki tablo, raporlar, resimler ve siteler gibi yaptığı şeyler [Kitaplık](/guide/library)'ta saklanır.

::: tip Çalışıyor mu?
Casama açık kaynaktır. İşinize yarıyorsa [GitHub'da bir yıldız](https://github.com/casama-ai/casama) başkalarının da onu bulmasına yardımcı olur.
:::

## Sonraki adımlar

- Araçlarınızı bağlayın: [Uygulamalar ve bağlantılar](/guide/connections)
- Bir zamanlamaya koyun: [Rutinler ve tetikleyiciler](/guide/routines)
- Kendi başına neler yapabileceğine karar verin: [Otonomi ve onaylar](/guide/autonomy)
- Ekibinizi davet edin: [Çalışma alanları ve ekipler](/guide/workspaces)
- Ona Slack, Teams, Telegram ve daha fazlasından ulaşın: [Sohbet uygulamaları](/guide/chat-apps)
- Kodlama aracınızdan kullanın: [Yapay zeka uygulamalarını bağlayın](/guide/mcp)
