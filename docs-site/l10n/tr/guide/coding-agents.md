# Kodlama ajanları

Bir bot, kodlama görevini özel bir kodlama ajanına (Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code veya [kendi eklediğiniz bir ajan](#add-your-own-agent)) devredebilir ve bir özet, değişen dosyalar ve bulut ajanları için bir pull request bağlantısıyla size geri döner. Bir görev bir depo genelinde bir hatayı düzeltmek gibi gerçek bir yazılım işi olduğunda ve bunu botun genel araçları yerine bir kodlama ajanının yapmasını tercih ettiğinizde kullanın.

## Ajan nerede çalışır

Nerede çalışacağını bota sorarak seçersiniz ("bilgisayarımda Claude Code kullanarak şunu ..."). Üç yer vardır. Bu, **Çalıştığı yer** ayarına bağlı değildir; yalnızca **Yalnızca botun bilgisayarı** seçiliyken bilgisayarınızdaki kodlama ajanları kullanılmaz (bkz. [Bir botun çalıştığı yer](/guide/companion#where-a-bot-works)):

| Nerede | Ne kullanır | Anahtarlar ve oturumlar | Ajanlar |
| --- | --- | --- | --- |
| Bilgisayarınız | [Masaüstü uygulaması](/guide/companion) aracılığıyla kendi makineniz | Kendi oturumlarınız; hiçbir anahtar aktarılmaz | Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code, sizinkiler |
| Botun bilgisayarı | Botun korumalı [bilgisayarı](/guide/computers) | Adlandırılmış bir gizli bilgiden API anahtarı | Claude Code, Codex ve Cursor |
| Bulut | Bir GitHub deposu üzerinde çalışan Cursor bulut ajanları | `CURSOR_API_KEY` gizli bilgisi | Cursor |

## Bilgisayarınızda bir kodlama ajanı kullanın

Ajan, paylaşılan klasörlerinizde kendi oturumlarınızla çalışır ve ekran üstü katman onun çalıştığını gösterir.

1. Ajanın komut satırı aracını bilgisayarınıza yükleyin ve oturum açın: `claude`, `codex`, `cursor-agent`, `pi`, T3 Code'un `t3` aracı veya `kimi`.
2. Masaüstü uygulamasında **Ayarlar → Gelişmiş → Botlar için bu bilgisayarı kullan**'ı açın, botu **İzin verilen botlar** altında etkinleştirin ve proje klasörünü **Paylaşılan klasörler** altında paylaşın.
3. **Kodlama ajanları** altında ajanınızın listelendiğini kontrol edin. "Kodlama ajanları komut olarak çalışır, bu yüzden Komut çalıştır'ın açık olması gerekir." mesajını görürseniz **Aç**'a dokunun.
4. Ajanın yanında **İzin ver** varsa ona bir kez dokunun. Bkz. [Yeni ajanlar bir kez İzin ver gerektirir](#new-agents-need-one-allow).
5. Bota sorun, örneğin: "Bilgisayarımda Claude Code kullanarak `~/code/app` içindeki başarısız testleri düzelt."

Uygulama ajanları `PATH` üzerinde ve `/opt/homebrew/bin`, `/usr/local/bin`, `~/.local/bin` ve `~/.npm-global/bin` gibi olağan kurulum klasörlerinde arar.

### T3 Code

T3 Code görevi T3 Code uygulamasında yeni bir ileti dizisi olarak çalıştırır; böylece onu izleyebilir ve orada müdahale edebilirsiniz. Bot çalışırken T3 Code'u açık tutun. Görev, T3 Code'daki projenin varsayılan modelini ve izinlerini kullanır. İsteğinizde klasörü adlandırın: henüz bir T3 Code projesinin parçası değilse proje olarak eklenir. T3 Code bir soru sormak için durursa bot size söyler, siz de o ileti dizisinde yanıtlarsınız.

### Kimi Code

Kimi Code, `kimi -p <task> --output-format stream-json` ile ve kendi Kimi oturumunuzla yalnızca bilgisayarınızda çalışır. Cursor ve Pi gibi sormadan dosya düzenler ve komut çalıştırır; bu yüzden onu paylaşılan klasörleriniz ve **Komut çalıştır** sınırlar. Her bilgisayarda bir kez İzin ver gerektirir.

### Yeni ajanlar bir kez İzin ver gerektirir

Casama'nın kodlama ajanları listesi imzalı galerisinden gelir ([biçim](/develop/gallery-format#coding-agents)), böylece yeni ajanlar uygulama güncellemesi olmadan görünebilir. Claude Code, Codex, Cursor, Pi ve T3 Code, **Komut çalıştır** açık olduğu sürece çalışır. Kimi Code gibi diğer ajanlar ise bir botun onları bir bilgisayarda kullanabilmesi için o bilgisayarda bir kez **İzin ver** gerektirir: **Kodlama ajanları**'nı açın ve yanındaki **İzin ver**'e dokunun. O zamana kadar onu kullanmak isteyen bota, sizden İzin ver'e dokunmanızı istemesi söylenir.

## Kendi ajanınızı ekleyin

Casama'nın listelemediği bir kodlama ajanı kullanıyorsanız onu **Kodlama ajanları → Özel ajan ekle** altında ekleyin:

| Alan | Ne yazılır |
| --- | --- |
| Ad | Sizin ve botun ona verdiği ad, örneğin "Aider". |
| Komut adı | `aider` gibi program. Yalnızca ad, asla bir yol değil. |
| Komut | Görevin geleceği yerde `{task}` bulunan tam komut, örneğin `aider --message {task} --yes`. Casama görevi tırnak içine alır. İçindeki her komut komut adıyla başlar. `{folder}` ve ajan yanıtını bir dosyaya yazıyorsa `{result_file}` da kullanabilirsiniz. |
| Yanıtı okuma | Çıktısının sonu; `result` alanı olan bir JSON satırı; bir JSON satırları akışı; adını verdiğiniz bir JSON alanı veya bir dosyaya yazılan yanıt. |
| Süre sınırı | 1 ila 120 dakika. Varsayılan 30. |

Kaydetmeden önce **Test et**'e dokunun. Bu bilgisayarda ajandan yalnızca pong sözcüğüyle yanıt vermesini ister ve ne yazdırdığını gösterir; böylece komutun ve yanıt ayarının çalıştığını kontrol edebilirsiniz.

Kendi ajanlarınız **Sizinki** etiketiyle gösterilir. Bunlar:

- yalnızca onları eklediğiniz bilgisayarda ve yalnızca sizin için çalışır;
- yöneticiler dahil çalışma alanındaki başka hiç kimse tarafından görülemez veya değiştirilemez;
- İzin ver gerektirmez (onları siz eklediniz), ama yine de **Komut çalıştır**'ın açık olmasını gerektirir.

## Botun bilgisayarında bir kodlama ajanı kullanın

Bot ilk seferde ajanın komut satırı aracını kendi bilgisayarına yükler. API anahtarını yalnızca o tek komuta aktarır ve anahtar, her gizli bilgi gibi çıktıdan gizlenir.

1. **Ayarlar → Gelişmiş → Gizli anahtarlar**'ı açın ve botun kullanabileceği, ajanın adını taşıyan bir gizli bilgi ekleyin:

   | Ajan | Gizli bilgi adı |
   | --- | --- |
   | Claude Code | `ANTHROPIC_API_KEY` |
   | Codex | `OPENAI_API_KEY` |
   | Cursor | `CURSOR_API_KEY` |

2. Bota sorun, örneğin: "`https://github.com/example/app` deposunu klonla ve Codex'e kayıt formuna girdi doğrulaması ekletsin."

Gizli bilgi eksikse bota hangisini eklemesi gerektiği söylenir.

## Bir Cursor bulut ajanı kullanın

Cursor'ın bulut ajanları Cursor'ın bulutunda bir GitHub deposu üzerinde çalışır ve bitirdiklerinde bir pull request açabilir.

1. **Ayarlar → Gelişmiş → Gizli anahtarlar**'da `CURSOR_API_KEY` adlı bir gizli bilgi ekleyin.
2. Bota depo URL'siyle sorun, örneğin: "Bir Cursor bulut ajanına `https://github.com/example/app` içindeki 42 numaralı kaydı düzelttir ve bir pull request aç."

## Ne geri alırsınız

Ajanın çıktısı, çalışırken çalıştırmanın zaman çizelgesine akar. İş bitince bot şunları alır:

- ajanın özeti (bildiriyorsa nihai sonucu, aksi halde çıktısının sonu),
- başladığından beri değişen dosyalar, `git diff --stat` çıktısından, commit ettikleri dahil,
- oluşturduğu ve commit etmediği yeni dosyalar,
- adı verildiyse üzerinde çalıştığı dal,
- bulut ajanları için pull request bağlantısı.

Çalıştırmayı iptal etmek, bulut ajanı dahil ajanı durdurur. Bir bilgisayarda ajanın süreci sonlandırılır, böylece siz çalıştırmayı durdurduktan sonra çalışmaya devam etmez.

## Botun ayarlayabileceği seçenekler

| Seçenek | Anlamı |
| --- | --- |
| Klasör | Proje klasörü. Bilgisayarınızda paylaşılan bir klasörün içinde olmalıdır. |
| Dal | Üzerinde çalışılacak bir dal. Var olan bir dala olduğu gibi geçilir; olmayan bir dal oluşturulur. Bilgisayarınızdaki Codex için değişiklikleri onun adına bu dala commit edilir. |
| Depo | Yalnızca bulut: GitHub deposu URL'si. Bulut ajanları için gereklidir. |
| Pull request aç | Yalnızca bulut: iş bitince bir pull request aç. |
| Zaman aşımı | 1 ila 120 dakika. Varsayılan, bir bilgisayarda 30 dakika, bulutta 60 dakika. |

## Onaylar ve güvenlik

Bir kodlama görevini devretmek orta riskli bir eylemdir, pull request açabileceği durumda ise yüksek risklidir; bu yüzden botunuzun [otonomi](/guide/autonomy) ve onay ayarlarına uyar.

Her ajanın kendi başına ne kadar şey yapabileceği nerede çalıştığına bağlıdır:

- Bilgisayarınızda Claude Code, `--permission-mode acceptEdits` ile ve kendi korumalı alanı açık olarak çalışır; böylece sormadan dosya düzenleyebilir ve komut (testler, git) çalıştırabilir, korumalı alan ise yazma işlemlerini proje klasörü içinde tutar. Codex, `--sandbox workspace-write` ile çalışır; bu da aynısını yapar, tek farkı `.git` klasörünü salt okunur tutmasıdır, bu yüzden Codex commit yapamaz. Bir dal adı verildiğinde Casama, Codex bitirince yalnızca Codex'in değiştirdiği dosyaları o dala commit eder; Codex başlamadan önce sizin zaten değiştirdiğiniz dosyalar olduğu gibi bırakılır. Cursor `--force` ile, Pi ise olduğu gibi çalışır: ikisi de komutları proje içinde tutmaz, bu yüzden kullanıcınızın erişimiyle herhangi bir komutu çalıştırabilir. Paylaşılan klasörleriniz ve masaüstü uygulamasının **Komut çalıştır** izni yine geçerlidir ve bilgisayarınızdaki yüksek riskli eylemler her zaman onay ister.
- Botun bilgisayarında, bilgisayar korumalı bir alan olduğu için Claude Code `--dangerously-skip-permissions` ile, Codex ise `--dangerously-bypass-approvals-and-sandbox` ile çalışır.

## Sınırlar

- Bir kodlama ajanı etrafındaki kurulum ve git yardımcı komutları (CLI'ını yüklemek veya `git diff` kontrol etmek gibi) 2 dakika sonra zaman aşımına uğrar. Kodlama ajanı çalıştırmasının kendisi yukarıdaki 1–120 dakikalık zaman aşımını kullanır (varsayılan olarak bir bilgisayarda 30 dakika, bulutta 60).
- Pi, T3 Code, Kimi Code ve kendi ajanlarınız yalnızca bilgisayarınızda, kendi oturumlarınızla çalışır. Henüz botun bilgisayarında kurulamazlar.
- Gemini CLI, OpenCode ve Cline henüz listelenmiyor: gerçek bir çalıştırmadan geçmediler.
- Bulut ajanları yalnızca Cursor'dır. Diğer ajanlar, bir görev başlatmak için bir API yayımladıklarında eklenebilir.
- Botun bilgisayarındaki Codex bir `OPENAI_API_KEY` gerektirir; orada ChatGPT planıyla oturum açmak henüz desteklenmiyor.
- Yalnızca bulut ajanları pull request açar. Bir bilgisayarda ajan bir dal üzerinde çalışır ve onu siz veya bot push edersiniz.
- Cursor bulut ajanı desteği Cursor'ın herkese açık dokümantasyonundan oluşturuldu ve henüz Cursor'ın kendisine karşı değil, onun yerine geçen bir hizmete karşı test edildi.

## İlgili

- [Kendi bilgisayarınız](/guide/companion)
- [Bilgisayarlar](/guide/computers)
- [Otonomi ve onaylar](/guide/autonomy)
- [Projeler ve talep panosu](/guide/projects)
- [Sınırlar](/guide/limits)
