# ร่วมพัฒนา Casama

Casama เป็นโอเพนซอร์ส และยินดีรับทั้งรายงานบั๊ก การแก้เอกสาร เทสต์ และฟีเจอร์ หน้านี้พาคุณตั้งเครื่องสำหรับพัฒนาให้ใช้งานได้ แสดงวิธีรันการตรวจสอบ และอธิบายว่าการเปลี่ยนแปลงถูกรวมเข้ามาอย่างไร หากต้องการแผนที่ของโค้ด ให้อ่าน[Casama สร้างขึ้นอย่างไร](/develop/architecture)ก่อน

- เจอบั๊ก? [เปิด issue](https://github.com/casama-ai/casama/issues/new/choose) พร้อมขั้นตอนที่ทำให้เกิดซ้ำได้
- วางแผนจะเปลี่ยนแปลงครั้งใหญ่? เริ่มด้วย[การสนทนา](https://github.com/casama-ai/casama/discussions)ก่อน จะได้ตกลงแนวทางกันก่อนลงมือเขียน
- เจอปัญหาด้านความปลอดภัย? อย่าเปิด issue ให้ทำตาม [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md)
- อยากเริ่มจากงานเล็กๆ? มองหา [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) แล้วบอกว่าคุณรับไปทำ

## สิ่งที่อยู่ในรีโพซิทอรี

[`casama-ai/casama`](https://github.com/casama-ai/casama) เก็บส่วนที่เปิดของ Casama: แอป (`client/` รวมแอป Apple Watch และ Wear OS) ส่วนขยายเบราว์เซอร์ (`apps/extension`) `computerd` CLI และ SDK (`dart/`, `packages/client`) เซิร์ฟเวอร์ MCP และตัวตรวจปลั๊กอิน สคีมา API (`packages/contracts`) กฎความปลอดภัย (`packages/safety`) อิมเมจคอมพิวเตอร์ของบอตและตัวป้องกันเครือข่าย (`infra/`) ชุดเครื่องมือสำหรับสร้างบน Casama และเอกสารเหล่านี้ [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) ระบุทุกโฟลเดอร์

Casama Engine (API, worker, เอเจนต์ และฐานข้อมูลเบื้องหลัง Casama Cloud) ไม่ใช่โอเพนซอร์สและไม่อยู่ในรีโพซิทอรี จึงส่งการเปลี่ยนแปลงเป็น pull request ไม่ได้ บอกเราว่าคุณต้องการอะไรใน issue แอปและ CLI รันกับ Casama Cloud

## สิ่งที่ต้องมี

| เครื่องมือ    | เวอร์ชัน                                  | ใช้ทำอะไร                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 ขึ้นไป (ดู `.nvmrc`)               | แพ็กเกจ TypeScript และส่วนขยาย  |
| pnpm    | 12 (`packageManager` ใน `package.json`)  | dependency ของ JavaScript                    |
| Dart    | 3 (stable)                               | CLI, SDK และ `computerd`              |
| Flutter | 3.50                                     | แอป                                   |

บน macOS: `brew install node pnpm` แล้วติดตั้ง Flutter บน Ubuntu และ Debian: `npm install -g pnpm@12` (หรือ `corepack enable`) แล้วติดตั้ง Flutter สำหรับแอปเดสก์ท็อป Linux ให้ติดตั้งแพ็กเกจสำหรับบิลด์ของมันด้วย:

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` ไม่บังคับ: ถ้าไม่มี การแชร์หน้าจอจากแอป Linux จะไม่มีเสียงของระบบ

จากนั้นโคลนรีโพซิทอรีและติดตั้ง dependency ของ JavaScript:

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## รันแอป

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

ถ้าต้องการ ใช้ `-d linux`, `-d chrome`, ซิมูเลเตอร์ iOS หรืออีมูเลเตอร์ Android แทน `macos` ได้ แอปได้ทุกอย่างที่ต้องการจาก API ที่อยู่ API จึงเป็นการตั้งค่าเดียว ลงชื่อเข้าใช้ด้วยบัญชี Casama ของคุณ บิลด์ทางการสำหรับสโตร์ทำโดย Stackwares

### การ์ดแผนที่

แผนที่ที่บอตวาดในแชทโหลดแผ่นแผนที่จากหนึ่งในสี่แหล่ง ลองตามลำดับนี้: Google Map Tiles, MapTiler, HERE แล้วจึง OpenStreetMap แหล่งที่ไม่มีคีย์จะถูกข้าม เมื่อแหล่งหนึ่งล้มเหลว (ถูกปฏิเสธ ติดขีดจำกัดอัตรา หรือออฟไลน์) ทุกแผนที่ต่อจากนั้นในเซสชันแอปนั้นจะย้ายไปแหล่งถัดไป

ส่งคีย์ตอนบิลด์แอป ด้วย `--dart-define` หรือไฟล์ที่ให้กับ `--dart-define-from-file`:

| การตั้งค่า | แหล่ง |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

ถ้าไม่มีคีย์ แผนที่จะใช้แผ่นแผนที่สาธารณะของ OpenStreetMap ตั้งโควตารายวันให้คีย์ Google เพื่อให้ทราฟฟิกส่วนเกินถูกปฏิเสธ ซึ่งจะไหลไปแหล่งถัดไป แทนที่จะถูกเรียกเก็บเงิน HERE มีการแจ้งเตือนแต่ไม่มีเพดานการใช้จ่ายที่เข้มงวด จึงควรเว้นคีย์ไว้ว่าง เว้นแต่คุณคอยดูการใช้งาน

## รัน CLI

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

ดู [CLI](/develop/cli) สำหรับทุกคำสั่ง

## รันเอกสาร

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## รันการตรวจสอบ

รันสิ่งที่เกี่ยวกับการเปลี่ยนแปลงของคุณก่อน push CI ของรีโพซิทอรีรันทั้งหมดในทุก pull request

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

สำหรับแพ็กเกจเดียว ใช้ชื่อของมัน: `pnpm --filter @casama/safety test` สำหรับไฟล์เทสต์ของแอปไฟล์เดียว: `(cd client && flutter test test/<file>_test.dart)`

- **ไม่มีเทสต์ไหนเรียกโมเดลจริงหรือ Casama Cloud** เทสต์ของแอปรันกับแบ็กเอนด์จำลอง และเทสต์ end-to-end ของ CLI จะถูกข้าม เว้นแต่ `CASAMA_E2E_API` ชี้ไปที่เซิร์ฟเวอร์
- **บน Windows `flutter test` ครั้งแรกใช้เวลาหลายนาที** hook บิลด์เนทีฟของ Flutter (sqlite3, flutter_soloud, cnativeapi และอื่นๆ) บิลด์ใหม่ทุกครั้งที่ `PATH` เปลี่ยน การสลับระหว่าง PowerShell, Git Bash และเทอร์มินัลอื่นจึงเสียเวลาประมาณ 2.5 นาทีหนึ่งครั้ง นอกจากนั้น การคอมไพล์ครั้งแรกจะค้างที่ “loading” 2–3 นาทีขณะที่ Windows Defender สแกนแคชแพ็กเกจ หลังจากนั้นไฟล์เทสต์หนึ่งไฟล์ใช้เวลาประมาณ 15 วินาที หากต้องการให้เร็วขึ้น ให้รันเทสต์จากเชลล์ชนิดเดียว และเพิ่มข้อยกเว้นของ Defender (ผู้ดูแลระบบ) สำหรับโฟลเดอร์เช็กเอาต์ `%LOCALAPPDATA%\Pub\Cache` และ Flutter SDK หรือย้ายไปไว้บน Dev Drive
- **บิลด์ Android บน Windows:** JDK, SDK, อีมูเลเตอร์ และเครื่องมือสำหรับปล่อยรุ่น ตั้งค่าตาม[บิลด์ Android บน Windows](./android-windows.md)

## กฎสำหรับทุกการเปลี่ยนแปลง

1. **เฉพาะโฟลเดอร์ที่เปิด** เปลี่ยนเฉพาะโฟลเดอร์ที่ระบุใน `LICENSING.md` ไฟล์ `package.json` ที่ราก `pnpm-workspace.yaml` `pnpm-lock.yaml` และไฟล์คอนฟิกที่รากอื่นๆ เขียนโดยการซิงค์ ถ้าการเปลี่ยนแปลงของคุณต้องแก้ไฟล์ใดไฟล์หนึ่งในนั้น ให้บอกใน pull request
2. **สัญญาก่อน** เปลี่ยนเส้นทางและสคีมาใน `packages/contracts` รัน `pnpm gen` และคอมมิตสิ่งที่มันเขียน อย่าแก้ไคลเอนต์ Dart ที่สร้างอัตโนมัติ (`dart/casama_api`) ด้วยมือ
3. **ห้ามมีข้อมูลลับ** ในโค้ด ล็อก fixture หรือผลลัพธ์ของเทสต์
4. **มีเทสต์กับทุกการเปลี่ยนแปลง** ถ้าเทสต์ล้มเหลว ให้แก้ที่สาเหตุ อย่าข้ามเทสต์
5. **ข้อความในแอป** ใส่ใน `client/lib/l10n/app_en.arb`
6. **dependency ใหม่** ใช้เวอร์ชันล่าสุดที่เข้ากันได้ และเข้ากันได้กับสิทธิ์การใช้งานของโฟลเดอร์ ใส่การอัปเกรดไว้ในคอมมิตของตัวเอง
7. **เอกสารเปลี่ยนตามพฤติกรรม** ที่มันอธิบาย เอกสารสำหรับผู้ใช้อยู่ใน `docs-site/`
8. **จัดรูปแบบเฉพาะสิ่งที่คุณแตะ** รัน `npx biome check --write <files>` กับ TypeScript ที่คุณเปลี่ยน และ `dart format <files>` กับไฟล์ Dart ที่คุณสร้าง โค้ดแอปที่มีอยู่ไม่ได้อยู่ในความกว้างของ `dart format` จึงให้แก้ไฟล์ Dart ที่มีอยู่ด้วยมือ อย่าจัดรูปแบบทั้งโฟลเดอร์ใหม่

## ส่งการเปลี่ยนแปลง

1. ฟอร์กรีโพซิทอรีและสร้างบรานช์จาก `main`
2. เปลี่ยนแปลงเป็นคอมมิตเล็กๆ ที่โฟกัสจุดเดียว พร้อมเทสต์
3. เซ็นรับรองทุกคอมมิต:

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   คำสั่งนี้เพิ่มบรรทัด `Signed-off-by` เพื่อรับรอง [Developer Certificate of Origin](https://developercertificate.org/): ว่าคุณเขียนการเปลี่ยนแปลงนั้นเอง หรือมีสิทธิ์ส่งมัน
4. เปิด pull request บน `casama-ai/casama` และกรอกเทมเพลต: เปลี่ยนอะไร ทำไม และทดสอบอย่างไร
5. เซ็น[ข้อตกลงใบอนุญาตผู้ร่วมพัฒนา (CLA)](https://github.com/casama-ai/casama/blob/main/CLA.md)ครั้งเดียว โดยคอมเมนต์ใน pull request แรกของคุณว่า “I have read the Casama CLA (CLA.md) and I agree to it.”

ผู้ดูแลจะตรวจ ปกติภายในไม่กี่วัน pull request เล็กๆ ได้รับการตรวจเร็วที่สุด

**เมื่อเรารับไปแล้วจะเกิดอะไรขึ้น:** รีโพซิทอรีสาธารณะเป็นสำเนาของรีโพซิทอรีส่วนตัวของ Casama อัปเดตทีละหนึ่งคอมมิตซิงค์ ผู้ดูแลคัดลอก pull request ของคุณเข้าไปในรีโพซิทอรีส่วนตัวโดยใส่คุณเป็นผู้ร่วมเขียน และรันการตรวจสอบทั้งหมดที่นั่น จากนั้นการเปลี่ยนแปลงของคุณจะมาถึงในคอมมิตซิงค์ถัดไป และเราจะปิด pull request ของคุณพร้อมลิงก์ไปยังคอมมิตนั้น pull request จึงแสดงว่าปิด ไม่ใช่ merge แต่การเปลี่ยนแปลงและชื่อของคุณในฐานะผู้ร่วมพัฒนาจะอยู่ในรีโพซิทอรี

## สิทธิ์การใช้งาน

แอป `computerd` และกฎความปลอดภัย (กฎว่าเมื่อไรที่บอตต้องถามก่อน สิ่งที่บอตห้ามทำบนเว็บไซต์เด็ดขาด ใครทำอะไรได้ในพื้นที่ทำงาน ช่วงเวลาเงียบ และวิธีซ่อนข้อมูลลับ) อิมเมจคอมพิวเตอร์ของบอต และตัวป้องกันเครือข่าย อยู่ภายใต้ AGPL-3.0 ส่วน SDK, CLI, เซิร์ฟเวอร์ MCP, ชุดเครื่องมือปลั๊กอิน, ตัวอย่าง และเอกสารเหล่านี้อยู่ภายใต้ Apache-2.0 สิ่งที่คุณสร้างบน Casama จึงใช้สิทธิ์การใช้งานแบบใดก็ได้ Casama Cloud รันบน Casama Engine ซึ่งไม่ใช่โอเพนซอร์ส ผลงานของคุณเผยแพร่ภายใต้สิทธิ์การใช้งานของโฟลเดอร์ที่คุณเปลี่ยน และทุกผลงานต้องเซ็น[ข้อตกลงใบอนุญาตผู้ร่วมพัฒนา](https://github.com/casama-ai/casama/blob/main/CLA.md)ครั้งเดียว [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) มีรายละเอียด และ [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) ครอบคลุมการใช้ชื่อ Casama สำหรับฟอร์ก
