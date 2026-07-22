# 室內裝修規則全圖解 Release Status

Updated: 2026-07-22 Asia/Taipei

- ASC app: `6777561090`
- Bundle ID: `com.taiwanarch.interiorrenovation.illustrated`
- Live baseline: `1.1 (3)` / build `VALID`
- Update target: `1.2 (3)`
- Account/team: `jushiung@gmail.com` / Yu Shiung Jiang (`7H7ZUG2WX8`)

## Ready locally

- 224/224 article records and HEIC assets matched.
- `圖卡快覽` two-column gallery and six-tab navigation implemented.
- 10 groups / 100 unique interactive tools implemented.
- Xcode 27 beta Simulator build passed.
- iPhone 6.9 UI navigation/tool interaction test passed.
- iPhone 6.9 and iPad 13 visual screenshot QA passed.
- Fastlane metadata uploaded to ASC version 1.2; local binary upload disabled.
- Fastlane uploaded all 12 current screenshots to ASC version 1.2.

## Release gates

- [x] Push current source/privacy manifest to GitHub.
- [x] Verified the existing single Xcode Cloud `Archive - iOS` workflow (run `35836b46-28bb-4d04-9a2f-c21d317d31ad`).
- [x] Cloud build `3` succeeded; ASC build `8592565f-eb95-45f5-a296-419c7d9591db` is `VALID` for version 1.2.
- [x] Capture and validate current 6 iPhone 6.9 + 6 iPad 13 screenshots.
- [x] Upload the 12 current screenshots to ASC.
- [x] Fastlane selected Cloud build `3`; version 1.2 and submission `1d83b2f7-87a4-4be3-8a20-4dd6cc4d5d9c` are `WAITING_FOR_REVIEW`.
