# Google Play Store Deployment Guide — Hum Shajar (ہم شجر)

## 1. What Is Already Configured
- **App ID (Package Name):** `com.harisbilal.humshajar` ([build.gradle.kts](android/app/build.gradle.kts))
- **App Display Name:** `ہم شجر` ([strings.xml](android/app/src/main/res/values/strings.xml))
- **App Icon & Adaptive Icon:** `"ہم شجر"` Nastaleeq calligraphy in app theme (`#F9F6F0` & `#2D5A46`)
- **Release Signing Keystore (Local Only, Git-ignored):**
  - Keystore: `android/app/upload-keystore.jks`
  - Properties: `android/key.properties`
  - Alias: `upload` | Password: `HumShajar2025!`
  - **IMPORTANT:** Keep a safe backup copy of `android/app/upload-keystore.jks` and `android/key.properties`! You will need the same keystore for every future app update on Play Store.

---

## 2. Build the Signed `.aab` File (for Play Store Upload)
Google Play Store accepts `.aab` (Android App Bundle), NOT debug APKs.

### Option A — Without Android Studio (Recommended: GitHub Actions Cloud Build)
1. Push the project to GitHub (`https://github.com/riyanmodassar639/humshajarapp`).
2. In your GitHub repo, open **Settings → Secrets and variables → Actions → New repository secret** and add:
   - `KEY_ALIAS` = `upload`
   - `KEYSTORE_PASSWORD` = `HumShajar2025!`
   - `KEY_PASSWORD` = `HumShajar2025!`
   - `KEYSTORE_BASE64` = base64 string of `android/app/upload-keystore.jks`
3. Open **Actions → Build Play Store AAB → Run workflow**.
4. Download `hum-shajar-playstore-release.zip` containing `app-release.aab` and upload it straight to Google Play Console!

### Option B — In Android Studio:
1. Open `D:\hum_shajar_app` in **Android Studio**.
2. Open the **Terminal** tab at the bottom of Android Studio and run:
   ```bash
   flutter build appbundle --release
   ```
   *(Or from menu: **Build → Flutter → Build App Bundle**)*
3. Wait for Gradle to finish. Your signed Play Store bundle will be created at:
   `D:\hum_shajar_app\build\app\outputs\bundle\release\app-release.aab`

*(To test the release build directly on your USB-connected Android phone before uploading, run `flutter build apk --release` or `flutter run --release`.)*

---

## 3. Google Play Console Setup & Listing Details
Sign in to **Google Play Console** (`https://play.google.com/console`), click **Create app**, and fill in:

- **App name:** `ہم شجر — Hum Shajar` (or `ہم شجر`)
- **Default language:** Urdu (`ur`) or English (`en-US`)
- **App or game:** App
- **Free or paid:** Free
- **Category:** Books & Reference
- **Package name:** `com.harisbilal.humshajar`

### Store Listing Text (Copy & Paste)
**Short description (80 chars max):**
> حارث بلال کا پہلا مجموعۂ کلام ”ہم شجر“ — نعت، سلام اور 62 غزلیات۔

**Full description:**
> ”ہم شجر“ نوجوان اردو شاعر حارث بلال کا پہلا شعری مجموعہ ہے، جو 2025ء میں کولاج پبلی کیشنز، لاہور سے شائع ہوا۔
>
> اس ایپ میں پوری کتاب خوبصورت جمیل نوری نستعلیق رسم الخط میں دستیاب ہے:
> • پیشِ لفظ، 2 نعتیں، سلام اور تمام 62 غزلیات
> • اشعار اور الفاظ کی فوری تلاش (Search)
> • پسندیدہ کلام محفوظ کرنے کی سہولت (Bookmarks)
> • ایک ٹیپ پر پورا کلام یا کوئی بھی شعر کاپی کرنے کا فیچر
> • حروف کا سائز کم یا زیادہ کرنے کی سہولت (A+ / A-)
> • تعارفِ شاعر، کتاب کا پسِ ورق، اور رابطہ کی مکمل تفصیلات
> • مکمل آف لائن مطالعہ — کوئی اشتہارات نہیں

### Graphics to Upload (Ready in `store_assets/`)
1. **App icon (512 × 512 px):** `store_assets/play_store_512x512.png`
2. **Feature graphic (1024 × 500 px):** `store_assets/feature_graphic_1024x500.png`
3. **Phone screenshots (at least 2):** Take 2–4 screenshots from your phone or Android Studio Emulator (Home screen, Ghazal list, Poem reading view, Poet/Contact page).

### App Content Declarations (Required by Google Play)
- **Privacy Policy URL:** Host `web/privacy.html` (for example on Netlify at `https://humshajr.netlify.app/privacy.html` or GitHub Pages) and paste the URL.
- **Ads:** No, my app does not contain ads.
- **Data safety:** No, we do not collect or share any user data.
- **App access:** All functionality is available without special access / login.
- **Content rating:** Everyone / All ages (Literature / Poetry book).
- **Target audience:** 13+ / General audience (or All ages).

### Release Track
1. Go to **Testing → Closed testing** (note: new personal Google Play developer accounts require a 14-day closed test with 12 testers before **Production** access is unlocked) or **Production** (for organization accounts).
2. Upload `build/app/outputs/bundle/release/app-release.aab`.
3. Roll out for Google Play review!
