# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [3.2.2](https://github.com/jamieweavis/streaker/compare/v3.2.1...v3.2.2) - 2026-12-30

### Other

- use the larger screenshot in the README
- add a larger screenshot for the website

## [3.2.1](https://github.com/jamieweavis/streaker/compare/v3.2.0...v3.2.1) - 2026-12-24

### Fixed

- sign and notarize macOS releases

### Other

- drop the Gatekeeper workaround now releases are notarized

## [3.2.0](https://github.com/jamieweavis/streaker/compare/v3.1.0...v3.2.0) - 2026-11-22

### Added

- move icon theme picker into a dropdown in General
- open native About panel with homepage link from tray
- restyle update available menu item
- add Symbol and Inset icon themes

### Fixed

- *(assets)* update streaking tile icons

### Other

- disable release-plz semver check
- *(deps)* bump rustls from 0.23.45 to 0.23.46 ([#288](https://github.com/jamieweavis/streaker/pull/288))
- update README screenshot for new preferences layout
- add screenshot script and update README screenshot

## [3.1.0](https://github.com/jamieweavis/streaker/compare/v3.0.0...v3.1.0) - 2026-11-18

### Added

- cache stats when offline

### Fixed

- *(assets)* update streaking tile icon

### Other

- update README badges
- remove duplicate 2.3.3 entry from changelog

## [3.0.0](https://github.com/jamieweavis/streaker/compare/v2.6.4...v3.0.0) - 2026-11-11

### Changed

- rewrite Streaker in Rust, replacing the Electron app

## [2.6.4](https://github.com/jamieweavis/streaker/compare/v2.6.3...v2.6.4) (2026-10-08)


### Bug Fixes

* **macos:** focus preferences window when opened ([7c249cb](https://github.com/jamieweavis/streaker/commit/7c249cba8699b2b932f2eba4b1b7bee2ac8beaee))

## [2.6.3](https://github.com/jamieweavis/streaker/compare/v2.6.2...v2.6.3) (2026-10-08)


### Bug Fixes

* match native window background to theme to prevent white flash ([14175af](https://github.com/jamieweavis/streaker/commit/14175afb0832b88eceb3fb78acf87bda17692832))

## [2.6.2](https://github.com/jamieweavis/streaker/compare/v2.6.1...v2.6.2) (2026-10-08)


### Bug Fixes

* re-sign macOS app bundle after packaging ([1fcf094](https://github.com/jamieweavis/streaker/commit/1fcf09403c818231eca49dab802294c0fd8ba9fa))
* use capitalised executable name on macOS and Windows ([74ccdbd](https://github.com/jamieweavis/streaker/commit/74ccdbdea198976aee0f13b2a9d11ac1c50633ab))

## [2.6.1](https://github.com/jamieweavis/streaker/compare/v2.6.0...v2.6.1) (2025-04-14)


### Bug Fixes

* update description ([36ce895](https://github.com/jamieweavis/streaker/commit/36ce8952587f1879ca7dfbb44ab74ceeab92a8d8))

# [2.6.0](https://github.com/jamieweavis/streaker/compare/v2.5.2...v2.6.0) (2025-03-29)


### Features

* add at risk indicator to previous streak menu item ([3c2571d](https://github.com/jamieweavis/streaker/commit/3c2571d67a6c5d8297d9fad0f6a33a4cf362ceda))

## [2.5.2](https://github.com/jamieweavis/streaker/compare/v2.5.1...v2.5.2) (2025-03-24)


### Bug Fixes

* upgrade to contribution v7 ([3aa7144](https://github.com/jamieweavis/streaker/commit/3aa7144309394f028d8cce8e429ee4b641127151))

## [2.5.1](https://github.com/jamieweavis/streaker/compare/v2.5.0...v2.5.1) (2025-03-20)


### Bug Fixes

* reminder notification checkbox default state ([83b0de8](https://github.com/jamieweavis/streaker/commit/83b0de885aa87a63422a6b2f5c5c930d655d5729))

# [2.5.0](https://github.com/jamieweavis/streaker/compare/v2.4.3...v2.5.0) (2025-03-20)


### Features

* open preferences window when app is reopened and already running ([d00b086](https://github.com/jamieweavis/streaker/commit/d00b086372b43aeb635fe31b989dd520a8f3c1c0))

## [2.4.3](https://github.com/jamieweavis/streaker/compare/v2.4.2...v2.4.3) (2025-03-18)


### Bug Fixes

* increase preferences window width to avoid line wrap which causes scroll ([775c716](https://github.com/jamieweavis/streaker/commit/775c716f783c5cf4f9ab8a1fdc75a16609b34d56))

## [2.4.2](https://github.com/jamieweavis/streaker/compare/v2.4.1...v2.4.2) (2025-03-18)


### Bug Fixes

* add linux specific tray icons ([673d9b0](https://github.com/jamieweavis/streaker/commit/673d9b0eaa31eff51182dfb4d8481a6fa5c0e3e3))

## [2.4.1](https://github.com/jamieweavis/streaker/compare/v2.4.0...v2.4.1) (2025-03-17)


### Bug Fixes

* tile icon theme alpha issue ([abc3797](https://github.com/jamieweavis/streaker/commit/abc37978d2b36856ae8eab5216682e07519309e3))

# [2.4.0](https://github.com/jamieweavis/streaker/compare/v2.3.3...v2.4.0) (2025-03-17)


### Features

* improve tile icon theme to be simpler & clearer ([ed5e361](https://github.com/jamieweavis/streaker/commit/ed5e361aac4f299402d7ce4131dcaa6673cc9dc6))

## [2.3.3](https://github.com/jamieweavis/streaker/compare/v2.3.2...v2.3.3) (2025-03-15)


### Bug Fixes

* test executable name fix for linux ([9dfd176](https://github.com/jamieweavis/streaker/commit/9dfd176119a54de2f8682abd540f2263a33646e2))

## [2.3.2](https://github.com/jamieweavis/streaker/compare/v2.3.1...v2.3.2) (2025-03-15)


### Bug Fixes

* executable name capitalisation ([8ac19b6](https://github.com/jamieweavis/streaker/commit/8ac19b6049c335901567874f28492fd5c56702dc))

## [2.3.1](https://github.com/jamieweavis/streaker/compare/v2.3.0...v2.3.1) (2025-03-15)


### Bug Fixes

* add initial linux icons ([cdda1aa](https://github.com/jamieweavis/streaker/commit/cdda1aadebb4002e98ee0e85be2efedb446e4e69))

# [2.3.0](https://github.com/jamieweavis/streaker/compare/v2.2.0...v2.3.0) (2025-03-15)


### Features

* add auto update via github releases ([95b7958](https://github.com/jamieweavis/streaker/commit/95b79581277a74abd815d6dee8206645aac72c81))

# [2.2.0](https://github.com/jamieweavis/streaker/compare/v2.1.3...v2.2.0) (2025-03-15)


### Features

* add better error handling & logging ([4f4ab7c](https://github.com/jamieweavis/streaker/commit/4f4ab7c8b21a473a14af6fa49c10a507ff6a9e38))
* add logging with electron-log ([6e026ee](https://github.com/jamieweavis/streaker/commit/6e026eef4f43e0cf4eae2e447fd7d7b3bb7ec09a))

## [2.1.3](https://github.com/jamieweavis/streaker/compare/v2.1.2...v2.1.3) (2025-03-14)


### Bug Fixes

* dev tools auto open in dev mode ([25f634c](https://github.com/jamieweavis/streaker/commit/25f634c309898ecfda9385262a3c54fb01f7a71c))

## [2.1.2](https://github.com/jamieweavis/streaker/compare/v2.1.1...v2.1.2) (2025-03-14)


### Bug Fixes

* add missing light mode button styles ([e27e2cb](https://github.com/jamieweavis/streaker/commit/e27e2cbb8310aefad2e40cf2cf376abade65ac0f))

## [2.1.1](https://github.com/jamieweavis/streaker/compare/v2.1.0...v2.1.1) (2025-03-14)


### Bug Fixes

* tidy tooltip & reduce window width ([f22e54a](https://github.com/jamieweavis/streaker/commit/f22e54a4b1d837c8a03ed4ccef82e7d970b8a341))

# [2.1.0](https://github.com/jamieweavis/streaker/compare/v2.0.0...v2.1.0) (2025-03-14)


### Bug Fixes

* always refetch contribution stats on preferences save ([e17c4b4](https://github.com/jamieweavis/streaker/commit/e17c4b4bcdd99aa0d9338db76297480a2a3bb187))
* rename contributions best to most ([e61278f](https://github.com/jamieweavis/streaker/commit/e61278f02e659a4b418301033bbab3c61c960030))


### Features

* improve tile icon theme ([12917d5](https://github.com/jamieweavis/streaker/commit/12917d5bd03d0c9295fc0a6f4a9814617669602e))

# [2.0.0](https://github.com/jamieweavis/streaker/compare/v1.6.1...v2.0.0) (2025-03-13)


* refactor!: upgrade node & tooling, add electron forge, remove react ([2895318](https://github.com/jamieweavis/streaker/commit/2895318cff8996a2e808d9a37fe305bc42e92813))


### BREAKING CHANGES

* Upgrade Node.js to LTS (22)

## [1.6.1](https://github.com/jamieweavis/streaker/compare/v1.6.0...v1.6.1) (2023-08-29)


### Bug Fixes

* streak notification message ([ceec31e](https://github.com/jamieweavis/streaker/commit/ceec31ec8c77ecd0a72130fd373d96a9584425d4))

# [1.6.0](https://github.com/jamieweavis/streaker/compare/v1.5.1...v1.6.0) (2023-03-24)


### Features

* add streak count to notification and only show if streaking ([6669aae](https://github.com/jamieweavis/streaker/commit/6669aaeb541483d73c63b54f12221b255f377084)), closes [#263](https://github.com/jamieweavis/streaker/issues/263)

## [1.5.1](https://github.com/jamieweavis/streaker/compare/v1.5.0...v1.5.1) (2023-03-15)


### Bug Fixes

* enable remote window module ([d36f3df](https://github.com/jamieweavis/streaker/commit/d36f3df42ec82e0c6af2ab9b93b91d59829c3547))
* update contribution to fix stat counts ([8405c6e](https://github.com/jamieweavis/streaker/commit/8405c6e8db0bb73a56bb5e128233562fb95c5e96))

# [1.5.0](https://github.com/jamieweavis/streaker/compare/v1.4.3...v1.5.0) (2022-01-06)


### Bug Fixes

* **deps:** update dependency @primer/components to v23 ([854c545](https://github.com/jamieweavis/streaker/commit/854c5454b0f07c7bfbe21a49b665a5cc97b49f6b))
* **deps:** update dependency electron-store to v7 ([f3718ac](https://github.com/jamieweavis/streaker/commit/f3718acea483a4193e12a67f7967bfd942840da4))
* **deps:** update react monorepo to v17 ([2558f8c](https://github.com/jamieweavis/streaker/commit/2558f8c7b11ea797fd631eaad8c750102d8dd2cb))
* adjust window size to fit content ([77e96de](https://github.com/jamieweavis/streaker/commit/77e96dec5bae40221247ddb6afbe524850049e60))
* resolve svg import error and ignore jsx issue ([0ea1420](https://github.com/jamieweavis/streaker/commit/0ea1420b893706ec0e90463f19a6064a992121be))


### Features

* show crown icon when streaking ([20b0701](https://github.com/jamieweavis/streaker/commit/20b07019b6669a78e291871ba2815d38f952f45d))
