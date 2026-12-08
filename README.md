# Backgammon (Capacitor Android APK, built by GitHub)

## Build the APK
1. Create a new GitHub repository and upload everything in this folder (keep the folder layout, including the hidden `.github` folder).
2. Open the repo's **Actions** tab. The "Build Android APK" workflow runs on every push to `main`, or press **Run workflow** to start it by hand.
3. When it finishes (about 5 to 8 minutes), open the run and download **backgammon-apk** from the Artifacts section. Unzip it to get `backgammon.apk`.
4. Copy `backgammon.apk` to your Android phone and open it. Allow "install unknown apps" for your file manager or browser if asked.

## Publish a download link
Push a tag such as `v1.0.0` (`git tag v1.0.0 && git push --tags`). The workflow then attaches `backgammon.apk` to a GitHub Release.

## Change the game
Edit `www/index.html` and push. The workflow rebuilds the APK.

## Notes
- Change `appId` in `capacitor.config.json` (for example `com.yourname.backgammon`) before you publish anywhere.
- This builds a debug-signed APK, which installs fine on any phone. The Play Store needs a signed release build (`./gradlew bundleRelease` plus a keystore stored in GitHub Secrets).
- `android/` is generated in CI, so it is not stored in the repo. To open it in Android Studio, run `npm install && npx cap add android && npx capacitor-assets generate --android && bash scripts/patch-android.sh && npx cap sync` locally.
- `scripts/patch-android.sh` locks landscape and hides the navigation bar.
