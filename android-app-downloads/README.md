# Personal Android apps — public APK downloads

Source code for these apps may live in **private** GitHub repositories.  
This public repo only hosts **universal debug APKs** for sideloading on your own devices.

Release tag: **`personal-android-apks`** (same URL names every time; assets are replaced when you run `publish-apks.sh`).

## Direct install links

| App | Version | APK |
|-----|---------|-----|
| My Savings (Investment Tracker) | 1.7.6 | [my-savings-universal-debug.apk](https://github.com/gobisakthi/Cpp-Multithreading/releases/download/personal-android-apks/my-savings-universal-debug.apk) |
| My Kids Fees | 1.3.2 | [my-kids-fees-universal-debug.apk](https://github.com/gobisakthi/Cpp-Multithreading/releases/download/personal-android-apks/my-kids-fees-universal-debug.apk) |
| My Bank Details | 1.3.4 | [my-bank-details-universal-debug.apk](https://github.com/gobisakthi/Cpp-Multithreading/releases/download/personal-android-apks/my-bank-details-universal-debug.apk) |
| My Deposit Details | 1.0.4 | [my-deposit-details-universal-debug.apk](https://github.com/gobisakthi/Cpp-Multithreading/releases/download/personal-android-apks/my-deposit-details-universal-debug.apk) |
| My Card Details | 1.0.3 | [my-card-details-universal-debug.apk](https://github.com/gobisakthi/Cpp-Multithreading/releases/download/personal-android-apks/my-card-details-universal-debug.apk) |
| My ID Details | 1.0.0 | [my-id-details-universal-debug.apk](https://github.com/gobisakthi/Cpp-Multithreading/releases/download/personal-android-apks/my-id-details-universal-debug.apk) |

Copy-paste URLs:

```
https://github.com/gobisakthi/Cpp-Multithreading/releases/download/personal-android-apks/my-savings-universal-debug.apk
https://github.com/gobisakthi/Cpp-Multithreading/releases/download/personal-android-apks/my-kids-fees-universal-debug.apk
https://github.com/gobisakthi/Cpp-Multithreading/releases/download/personal-android-apks/my-bank-details-universal-debug.apk
https://github.com/gobisakthi/Cpp-Multithreading/releases/download/personal-android-apks/my-deposit-details-universal-debug.apk
https://github.com/gobisakthi/Cpp-Multithreading/releases/download/personal-android-apks/my-card-details-universal-debug.apk
https://github.com/gobisakthi/Cpp-Multithreading/releases/download/personal-android-apks/my-id-details-universal-debug.apk
```

## Publish updated APKs (after you build locally)

From this folder:

```bash
./publish-apks.sh
```

The script expects sibling projects under `~/AndroidStudioProjects/` and uploads to the `personal-android-apks` release on **this** public repo. Update the version table in this README when you ship new builds.