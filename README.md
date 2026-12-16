# Wellnote

Wellnote is an Android-first, offline lab-results tracker built with Flutter.

## Run on Android

1. Copy your CSV file to the Android phone (for example, its Downloads folder).
2. Build and install the app:

   ```powershell
   flutter build apk --release
   adb install build\app\outputs\flutter-apk\app-release.apk
   ```

3. On first launch, save and confirm the 24-word recovery phrase. You need a
   screen lock set on the phone to unlock Wellnote. The phrase restores the
   encryption key; it does not contain your records. To restore on another
   device, you also need an encrypted backup. Keep the phrase and backup file
   in separate safe places.
4. Open Wellnote and choose **Import CSV** from the Results tab (or tap the
   upload icon) whenever you want to add more records. New results are merged
   into the selected profile; existing matching results are skipped.
5. Use the profile name in the app bar to switch profiles or add one. Import
   each person's CSV while their profile is selected; results, trends, and visit
   summaries are scoped to that profile. Clearing data removes results only
   from the selected profile.
6. Open **More options → Language** to choose English, Brazilian Portuguese,
   European Portuguese, Spanish (Spain), or Simplified Chinese (Mandarin), or
   select **Use device language**. The language choice is saved on the device.
   Use **More options** to switch between light and dark themes; that choice is
   saved too. Reopen the in-app explanation of profiles and tabs from
   **More options → Tabs & profiles**.
7. In **Visit summary**, choose **Export PDF**, confirm, then choose whether to
   save the PDF to the device, share it, or print it. The PDF contains the
   selected profile's results, grouped by exam with the newest dates first,
   including notes. Numeric groups with at least two results in the same unit
   also include a small trend chart. Treat the exported file as sensitive
   health information. PDF creation is local and works offline.
8. Use **More options → Create encrypted backup** to save a backup of all
   profiles. Restore it on this or another device with **Restore encrypted
   backup** and the recovery phrase. Restore merges data and skips matching
   results; it does not replace existing records.

## Build for Google Play

1. Create an upload keystore outside the project folder and configure its
   credentials in `android/key.properties`. Keep both files private; the
   keystore cannot be committed or shared.
2. Build the signed Android App Bundle:

   ```powershell
   flutter build appbundle --release
   ```

3. Upload `build\app\outputs\bundle\release\app-release.aab` in Play Console
   and enroll in Play App Signing. The application ID is
   `com.christianpeixoto.wellnote`.
4. Increase the build number after `+` in `pubspec.yaml` for every subsequent
   Play release.

The CSV needs `date`, `marker`, and `value` columns. `unit`, `lab`, `reference`,
and `notes` are optional. Dates use `YYYY-MM-DD`; quoted CSV fields and commas
inside fields are supported. Result values and units are kept as written.

## Privacy and scope

Profile names and lab results are encrypted on the phone. Opening the app
requires the device's screen-lock authentication; profiles do not have
separate sign-ins. Android automatic backup is disabled. The recovery phrase
can restore the encryption key, and encrypted backups contain the health data;
keep these two recovery items separate. Exported PDFs and copied summaries are
not protected by the app. These safeguards do not by themselves establish
GDPR or HIPAA compliance. The app does not read PDF/image reports or interpret
medical results. The original CSV is not bundled with the app; choose it from
the phone so personal data is not embedded in a shareable APK.

Run checks with `flutter analyze` and `flutter test`.


### Title — 29/30 characters
**Wellnote: Lab Results Tracker**

### Short description — 79/80 characters
**Organize lab results, follow trends, and prepare summaries for your next visit.**

### Full description
Wellnote helps you keep the lab results you choose to record organized and easy to review. Add results manually or import a supported CSV file, then prepare a summary for your next appointment.

**KEEP RESULTS ORGANIZED**
• Create separate profiles for family members, each with its own results.  
• Add lab results or import CSV files at any time.  
• Search and review your saved results.

**REVIEW YOUR HISTORY**
• View charts for numerical results with matching units.  
• See recorded values over time.  
• Prepare a visit summary grouped by exam, with results ordered newest to oldest.  
• Copy the summary or export it as a PDF to save, share, or print.

**PRIVACY AND CONTROL**
• Profile names and lab results are encrypted on your device.  
• Unlock Wellnote using your device authentication, such as fingerprint or face unlock when supported.  
• Wellnote has no account, server, or cloud sync. Your records stay on your device unless you choose to export them.  
• Create and restore encrypted backups with your recovery phrase. Keep the phrase and backup file in separate safe places.

Profiles are separate collections of results, not separate logins. Anyone who can unlock Wellnote may access the profiles on that device. PDFs and copied summaries are not protected by the app once exported or copied, so take care when saving or sharing them.

Wellnote records information you enter or import. Charts are for personal reference; the app does not diagnose conditions or recommend treatment. Check entries against the original lab report and discuss results with a qualified healthcare professional.