# Kayıtlı sıfırlamalar

Kayıtlı bir sıfırlama, çalışma alanınızın dahil edilen kredilerini yeniden doldurur. Sunucunuzun yöneticisi bir kesintiden sonra veya iyi niyet göstergesi olarak size bir tane verebilir. Satın alınamaz veya kazanılamaz.

**Kullanım** veya **Faturalandırma** içindeki kredi göstergesinin altına bakın. Mesaj, kesin son kullanma zamanını yerel saatinizle gösterir. Çalışma alanı sahipleri **Sıfırlamayı kullan**'ı seçip onaylamadan önce doldurulacak tutarı gözden geçirebilir. Diğer çalışma alanı üyeleri sıfırlamayı görebilir ama kullanamaz.

Bir sıfırlama dahil edilen hakkı doldurur; neredeyse doluyken kullanmak az kredi verir. Dönemin gerçekte verdiğinin (örneğin bir denemenin daha küçük tutarı) ötesine asla doldurmaz ve ücretsiz kredi almayan ikinci bir ücretsiz çalışma alanı bir sıfırlamadan da kredi almaz. Satın alınmış krediye dokunmaz. Bakiye eksideyse doldurulan tutarın bir kısmı önce borcu kapatır. Doldurulan kredinin süresi geçerli fatura döneminin sonunda dolar. Yönetici bu seçenekleri eklediyse bir sıfırlama günün model sınırını da temizleyebilir veya ayın bilgisayar saatlerini yeniden doldurabilir. Temizlenen günlük sınır her yerde geçerlidir: sohbet, sesli aramalar, Casama Link ve bilgilendirmeler. Onay, çalışma alanı sahibi tarafından geri alınamaz.

Duraklatılmış bir kampanya, tükenmiş bir kampanya bütçesi, çalışma alanının dönemlik hakkı veya henüz doldurulacak bir şey olmaması, bir sıfırlamayı geçici olarak kullanılamaz hâle getirebilir; göstergenin altındaki satır hangisi olduğunu söyler. Son kullanma süresi işlemeye devam eder. Birkaç sıfırlama kayıtlıysa önce süresi en erken dolan kullanılabilir sıfırlama kullanılır.

## Sunucu sahipleri için

**Yönetim → Sıfırlamalar**'ı açın. Kayıtlı sıfırlamaları etkinleştirin, dönemlik hakkı ve tutulabilecek sıfırlama sınırını ayarlayın, ardından bir kampanya oluşturun. Hedef kitleyi, başlangıç ve bitişi, doldurma yüzdesini, isteğe bağlı kullanım başına sınırı, isteğe bağlı toplam bütçeyi ve geliş/hatırlatma bildirimlerini seçin. Kaydetmeden önce alıcı sayısını ve en yüksek kredi riskini önizleyin. Yeni kampanyalar taslaktır; başlatmak için **Zamanla**'yı seçin.

Hedef kitle filtreleri kesişir. Boş plan veya çalışma alanı listeleri bu filtreleri sınırsız bırakır. Çalışma alanı listesi kampanya başladığında sabitlenir. Zaten en fazla sayıda sıfırlama tutan çalışma alanları atlanır. Başlatmadan sonra abone olan bir çalışma alanına sıfırlama eklenmez.

Taslak ve zamanlanmış kampanyalar tamamen düzenlenebilir. Başlatıldıktan sonra hedef kitle ve doldurma ayarları sabitlenir. Duraklatmak, son kullanma süresi işlemeye devam ederken kullanımı durdurur. İptal etmek kullanılmamış tüm sıfırlamaları durdurur. Yalnızca taslaklar silinebilir. Başlatılmış bir kampanyanın hedef kitlesini değiştirmek için onu iptal edin ve başka bir kampanya oluşturun.

Kayıtlı sıfırlamalar kapalıyken hiçbir şey dağıtılmaz: zamanlanmış bir kampanya bekler ve açıldıklarında başlar (süresi dolmadıysa); tek seferlik bir sıfırlama ise reddedilir.

Tek seferlik bir sıfırlama vermek, geçmişi yüklemek, kullanılmamış bir sıfırlamayı geri almak veya kullanılmış bir sıfırlamanın harcanmamış doldurmasını geri almak için çalışma alanı kimliği alanını kullanın. **CSV'yi kopyala**, filtrelenmiş denetim geçmişinin tamamını kopyalar. Bir taslak veya çalışma alanı silindikten sonra da geçmiş kalır.

Geliştiriciler `scripts/limit-resets.sh METHOD ROUTE [JSON_FILE]` komutunu, bir sunucu sahibi token dosyasını gösteren `CASAMA_API_URL` ve `CASAMA_ACCESS_TOKEN_FILE` ile kullanır. Bu, uygulamayla aynı yetkilendirmeyi ve denetim kaydını kullanır. Token'ı bir komut argümanına koymayın. `/v1/admin/limit-resets/events.csv` uç noktası filtrelenmiş günlüğün tamamını akış olarak verir. JSON olay uç noktası, daha odaklı bir geçmişi dışa aktarmak için `campaign_id`, `org_id` ve `limit` filtrelerini kabul eder.

Sunucu sahibinin [yönetici botu](./workspaces.md#the-admin-bot) tüm bunları bir sohbetten de yapabilir. Okurken sormaz; her değişiklik sahibin onayını bekler ve önerdiği bir kampanyanın her zaman toplam bir bütçesi olur.

Faturalandırmanın kapalı olduğu sunucularda kayıtlı sıfırlamalar gizlenir.
