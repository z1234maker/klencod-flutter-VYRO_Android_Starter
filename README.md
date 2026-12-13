# VYRO — Android starter project

**Brand:** VYRO  
**Tagline:** CREATE. SHARE. EXPLODE.  
**Visual direction:** deep black, white, graphite, silver; minimal, premium, futuristic.

This repository is the first runnable Flutter foundation for the Android app. It includes a branded sign-in/preview screen, bottom navigation, feed with stories and post interactions, short-video feed shell, messages list, profile screen, Supabase SQL schema and Android permissions.

## 1. Requirements
- Flutter stable (Dart 3.3+)
- Android Studio + Android SDK
- A Supabase project for live authentication and data

## 2. Generate the Android runner and run locally
This starter contains the Flutter app source and Android manifest customization. Generate the standard Android Gradle/runner files with Flutter first:
```bash
flutter create . --platforms=android
flutter pub get
flutter run
```
If Flutter regenerates `android/app/src/main/AndroidManifest.xml`, re-apply the permissions from the included manifest (`INTERNET`, `CAMERA`, `READ_MEDIA_IMAGES`, `READ_MEDIA_VIDEO`) before building.
The first screen currently opens in **preview mode** and proceeds into the app without a real account. This is deliberate so the visual foundation can be tested before connecting credentials.

## 3. Connect Supabase
1. Create a Supabase project.
2. Open **SQL Editor** and run `supabase/migrations/0001_initial_schema.sql`.
3. Start the app with your project URL and anon key:
```bash
flutter run \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=YOUR_SUPABASE_ANON_KEY
```
Never put a Supabase `service_role` key in a mobile app. The anon key is designed for client use when Row Level Security is correctly configured.

## 4. Current implementation status
- [x] VYRO dark visual theme and color tokens
- [x] Sign-in / create-account presentation (preview navigation only)
- [x] Home feed, story strip, post cards, like/save UI
- [x] Short-video vertical feed shell
- [x] Messages inbox presentation
- [x] Profile presentation and grid
- [x] Initial Supabase schema and baseline RLS policies
- [ ] Real Supabase sign-up/sign-in and profile bootstrap
- [ ] Upload pipeline for images and videos
- [ ] Real feed queries, likes, comments, follows
- [ ] Realtime messaging and notifications
- [ ] Video transcoding, moderation, reporting and blocking
- [ ] Production recommendation/ranking system
- [ ] Automated tests, crash reporting, accessibility and release signing

## 5. Important production notes
The feed currently uses sample presentation data and remote demo imagery. It is not yet a production social network. Before public release, add rate limits, content moderation, report/block flows, secure storage policies, pagination, media processing, backups, monitoring and privacy/legal pages. Review the RLS policies against the final product requirements before launch.

## 6. Brand tokens
- Deep Black: `#0A0A0A`
- Pure White: `#FFFFFF`
- Graphite: `#44444A`
- Silver: `#D1D1D6`
- Typography direction: Montserrat / geometric sans
