# Toplantı notları

Casama aramalarınıza bot göndermez. Bunun yerine bot, toplantı uygulamanızın zaten aldığı notlardan veya takviminizden çalışır ve bunları daha sonra bulabileceğiniz bir özete, kararlara ve yapılacak işlere dönüştürür.

## Bir not uygulaması bağlayın

Toplantılarınızı kaydeden veya metne döken uygulamayı bağlayın, ardından bota verin. Bunlar [açık galeriden](https://gallery.casama.ai/#app) gelir ve tek tıklamayla bağlanır:

| Uygulama | Botun okuyabildikleri |
| --- | --- |
| Fireflies | Toplantı dökümleri ve özetleri |
| Granola | Toplantı notları ve dökümleri |
| Circleback | Toplantı notları ve yapılacak işler |
| Otter | Toplantı dökümleri ve özetleri |
| Fathom | Kayıtlar, notlar ve özetler |
| tl;dv | Kayıtlar ve notlar |
| MeetGeek | Kayıtlar ve özetler |
| Krisp | Toplantı notları ve dökümleri |
| Plaud | Kayıtlar, dökümler ve özetler |

1. **Ayarlar** → **Entegrasyonlar** bölümünü açın, **Göz at** sekmesini seçin ve uygulamanızı arayın.
2. Bağlayın ve hangi botların kullanabileceğini seçin. Bkz. [Uygulamalar ve bağlantılar](/guide/connections).

Sohbette bir bottan bağlamasını da isteyebilirsiniz; bir **Bağlan** düğmesi gösterir.

Not uygulaması olmasa da bot takvim etkinliklerinizden ve ona gönderdiğiniz notlardan çalışabilir.

## Günün notlarını her akşam dosyalayın

**Toplantı notları** rutin fikri bunu sizin için her hafta içi saat 18:00'de yapar:

- Günün notlarını bağlı not uygulamanızdan, o yoksa bugünkü takvim etkinliklerinden ve bota gönderdiğiniz her şeyden toplar.
- Her toplantı için üç satırlık bir özet, kararlar ve sahipleri ile tarihleriyle yapılacak işleri yazar.
- Her toplantı için ekip klasörüne, `shared/meetings/`, bir Markdown dosyası kaydeder ve yanıtında bunlara bağlantı verir.
- Kimseye bir şey göndermeden önce size sorar.

Kurmak için:

1. Botun sohbetini açın, **Diğer** menüsünü açın ve **Bot profili**'ne, ardından **Rutinler**'e dokunun.
2. **Yeni rutin**'e, ardından **Fikirler** altındaki **Toplantı notları**'na dokunun.
3. İsterseniz talimatları veya saati değiştirin, ardından **Oluştur**'a dokunun.

Rutinleri düzenlemek, duraklatmak ve bitirmek için bkz. [Rutinler](/guide/routines).

## Her toplantının hemen ardından

Bir toplantı rutini, "her stand-up bittikten 5 dakika sonra" gibi her toplantı bittikten belirli bir süre sonra da çalışabilir; böylece notlar toplantı tazeyken hazır olur.

Uygulamada **Toplantılar** rutinleri toplantının başlangıcından itibaren sayar (en fazla **15 dk** sonrasına kadar). Bitişten itibaren saymak için rutini, takvim tetikleyicisinde `anchor: "end"` ile [API](/develop/api) üzerinden oluşturun:

```json
{
  "bot_id": "…",
  "name": "Standup notes",
  "instructions": "Get this meeting's notes from my notes app and file them in shared/meetings/.",
  "trigger": "calendar_event",
  "calendar": {
    "integration_id": "…",
    "offset_minutes": 5,
    "anchor": "end",
    "title_match": "standup"
  }
}
```

Bunu `POST /v1/routines` adresine gönderin. `offset_minutes` bitişten itibaren sayar; yani `5`, toplantı bittikten beş dakika sonradır. Diğer takvim filtreleri uygulamadaki gibi çalışır. Bkz. [Toplantı tetikleyicileri](/guide/routines#meeting-triggers).

## Sınırlar

- Casama'nın aramalara katılıp onları kaydeden bir toplantı botu yoktur. Bunun için bir not uygulaması kullanın.
- Toplantının bitişinden itibaren saymak yalnızca API üzerinden ayarlanır; uygulama bunu henüz sunmuyor.
- Not uygulaması bağlantıları her sağlayıcının herkese açık dokümanlarını izler ve hepsi gerçek hesaplarla denenmemiştir.

## İlgili

- [Rutinler](/guide/routines)
- [Uygulamalar ve bağlantılar](/guide/connections)
- [Bilgisayarlar](/guide/computers)
- [Kitaplık](/guide/library)
