# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

Casama Link koppelt een Casama-server die je zelf draait aan een Casama Cloud-werkruimte. Het heette vroeger Casama Connect, en het betaalde deel Cloud Connect.

Het bestaat uit twee delen. Je kunt een van beide gebruiken, of allebei.

| Onderdeel | Wat het je server geeft | Kosten | Waar te beginnen |
| --- | --- | --- | --- |
| **Toegang op afstand** | Een adres `https://….casama.link` dat je telefoon kan bereiken zonder domein of open poorten, inloggen door een code te scannen en meldingen in de apps uit de App Store en Google Play | Gratis bij elk abonnement. Live video buiten de computer zelf hoort bij Plus en hoger. | [Je server op je telefoon gebruiken](/self-hosting/remote-access) |
| **Cloudcomputers en credits** | Botcomputers die op Casama Cloud draaien, en modelaanroepen die worden betaald met Casama Cloud-credits | In rekening gebracht bij de cloudwerkruimte | [Cloudcomputers en credits](/self-hosting/casama-link-cloud) |

Casama Link heeft een Casama Cloud-account nodig. Zie [Aanmelden](/guide/getting-an-invite).

Je bots, chats, geheugen en bestanden blijven in beide gevallen op je server. Casama Cloud houdt een overzicht bij van de gekoppelde server (zijn naam, zijn adres en wanneer hij zich voor het laatst meldde) en geeft door wat het onderdeel dat je gebruikt nodig heeft: meldingen voor toegang op afstand, computeropdrachten en modelaanroepen voor het betaalde deel.

<ReelEmbed id="i2" />

## Welke heb ik nodig?

- **Mijn server draait op mijn Mac of pc en ik wil hem op mijn telefoon gebruiken.** Toegang op afstand. Voer `casama selfhost remote on` uit, of kies **Gebruiken op je telefoon** onder **Instellingen → Casama Link** in de desktop-app.
- **Mijn server heeft een eigen domein, maar meldingen bereiken de store-apps niet.** Alleen het meldingsdeel van toegang op afstand: `casama selfhost remote link`. Zie [Koppelen zonder adres](/self-hosting/remote-access#link-without-an-address).
- **Ik wil geen botcomputers hosten of modelsleutels beheren.** Cloudcomputers en credits.
- **De machine van mijn server kan geen botcomputers draaien.** Cloudcomputers geven zijn bots een plek om te draaien. Zie [Cloudcomputers en credits](/self-hosting/casama-link-cloud).

## Sleutels

Elke gekoppelde server heeft één sleutel (`kcc_…`) in `CASAMA_CLOUD_KEY`. Wat de sleutel mag doen, hangt af van hoe hij is gemaakt:

| Gemaakt door | Kan | Gebruikt credits |
| --- | --- | --- |
| Koppelen (`casama selfhost remote on` of `remote link`, of de desktop-app) | Een adres vasthouden, meldingen versturen | Nee |
| **Nieuwe Casama Link-sleutel** in het scherm Facturering van Casama Cloud | Cloudcomputers, modelcredits | Ja |
| De API (`POST /v1/orgs/{id}/link/keys` met `scopes`) | Elke combinatie van de vier | Als het computers of modellen bevat |

Eigenaren en beheerders van de werkruimte zien hun gekoppelde servers en sleutels in Casama Cloud onder **Instellingen → Facturering**, bij **Kosten per server, Casama Link-servers en -sleutels**. Een sleutel intrekken zorgt dat die server hem meteen niet meer kan gebruiken, en verwijdert zijn adres als hij er een had.

## Gerelateerd

- [Je server op je telefoon gebruiken](/self-hosting/remote-access)
- [Cloudcomputers en credits](/self-hosting/casama-link-cloud)
- [Zelf hosten](/self-hosting/)
- [Gebruik, budgetten en abonnementen](/guide/usage)
- [Privacy en beveiliging](/guide/privacy)
