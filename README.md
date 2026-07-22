# 室內裝修規則全圖解 iOS

- Bundle ID: `com.taiwanarch.interiorrenovation.illustrated`
- App Store Connect ID: `6777561090`
- Update target: `1.2 (3)`
- Apple team/account: Yu Shiung Jiang / `jushiung@gmail.com`

## Commercial update

- Six functional tabs, including `圖卡快覽`.
- Pinterest-style two-column gallery backed by all 224 local illustrations.
- 100 unique interactive professional tools with checklist, progress, risk score, persistent notes, and sharing.
- UI tests live in `UITests/CommercialUpdateUITests.swift`.

## Release contract

The App Store binary must be produced only by an Xcode Cloud `Archive - iOS` workflow and synchronized to App Store Connect as `VALID`. Fastlane may update metadata/screenshots, select that Cloud build, and submit review. Local IPA/archive upload is disabled in `fastlane/Fastfile`.

Use the Jiang account and Xcode 27 beta through a per-command `DEVELOPER_DIR`; never switch global `xcode-select`.

## App Store Connect result

- Xcode Cloud Archive run: `35836b46-28bb-4d04-9a2f-c21d317d31ad`
- Selected ASC build: `1.2 (3)` / `8592565f-eb95-45f5-a296-419c7d9591db` / `VALID`
- Review submission: `1d83b2f7-87a4-4be3-8a20-4dd6cc4d5d9c` / `WAITING_FOR_REVIEW`
- Storefront assets: 6 iPhone 6.9 + 6 iPad 13 screenshots, all `COMPLETE`; IAP `6777567085` is `APPROVED`.
