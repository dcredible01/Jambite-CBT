# JAMBITE Web and Android

A responsive public website and Capacitor Android app for the JAMBITE UTME preparation application. It includes the public marketing/download experience, feature overview, installation guidance, FAQs, contact interaction, PWA support, and a native Android project wrapper.

## Current status

This is the first app milestone. The download action intentionally remains disabled until `VITE_APK_DOWNLOAD_URL` points to a real APK hosted in secure storage. No fake APK URL is included.

## Run locally

```bash
npm install
cp .env.example .env.local
npm run dev
```

## Build the Android project

Android Studio, the Android SDK, and Java 17 are required for local APK builds:

```bash
npm install
npm run build
npx cap sync android
cd android
./gradlew assembleDebug
```

The debug APK is created at:

```text
android/app/build/outputs/apk/debug/app-debug.apk
```

Install it on a connected Android phone with:

```bash
adb install android/app/build/outputs/apk/debug/app-debug.apk
```

## Build without Android Studio

The repository includes `.github/workflows/android-apk.yml`. Push the project to GitHub, open the **Actions** tab, run **Build Android APK**, and download the `jambite-debug-apk` artifact when the workflow completes.

## Production release APK

The workflow currently creates a debug APK for testing. For public distribution, create a private Android signing keystore and configure a release workflow using GitHub Actions Secrets. Never commit `.jks`, `.keystore`, passwords, APKs, or service credentials.

## Build for Vercel

The project uses Vite and can be deployed with the default build command `npm run build` and output directory `dist`. Vercel is optional for the APK build; GitHub Actions builds the Android artifact independently.

## Supabase

`supabase/schema.sql` contains the initial profiles, practice results and app releases tables with Row Level Security enabled. Use only the Supabase project URL and anon key in browser variables. Keep service-role credentials exclusively in server-side functions or a separate secure admin service.

## APK releases

The public page reads `VITE_APK_DOWNLOAD_URL` for the download button. For the planned admin workflow, move release metadata to the `app_releases` table and store APK binaries in a private storage bucket or dedicated signed-download provider. Never commit APK files or credentials.

## Before production

- Create the Supabase project and apply the schema.
- Implement Supabase Auth and an admin role check before exposing release management.
- Upload a real APK and record version, size, minimum Android version, checksum, and release notes.
- Replace the temporary newsletter handler with a server-side Supabase insert or email provider.
- Add a custom domain in Vercel and verify HTTPS, redirects, metadata, and download headers.
- Run `npm run build` and test the deployed preview on phone and desktop.
