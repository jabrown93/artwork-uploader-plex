## [3.0.0](https://github.com/jabrown93/artwork-uploader-plex/compare/v2.1.0...v3.0.0) (2026-12-30)

### ⚠ BREAKING CHANGES

* Replace PUID and PGID with Compose user or Kubernetes runAsUser and runAsGroup.

### Build System

* run on Docker Hardened Python Alpine as a non-root user ([#181](https://github.com/jabrown93/artwork-uploader-plex/issues/181)) ([485de0f](https://github.com/jabrown93/artwork-uploader-plex/commit/485de0fa844296bd0b6613ad9d9fa1b8c16084cf))

## [2.1.0](https://github.com/jabrown93/artwork-uploader-plex/compare/v2.0.8...v2.1.0) (2026-12-29)

### Features

* Accept multiple ZIPs and standalone images in the web uploader ([#180](https://github.com/jabrown93/artwork-uploader-plex/issues/180)) ([2dbbfe0](https://github.com/jabrown93/artwork-uploader-plex/commit/2dbbfe0c23855ecc0dfddf82586c7ad6bce3d726))

## [2.0.8](https://github.com/jabrown93/artwork-uploader-plex/compare/v2.0.7...v2.0.8) (2026-12-21)

## [2.0.7](https://github.com/jabrown93/artwork-uploader-plex/compare/v2.0.6...v2.0.7) (2026-12-15)

## [2.0.6](https://github.com/jabrown93/artwork-uploader-plex/compare/v2.0.5...v2.0.6) (2026-12-07)

## [2.0.5](https://github.com/jabrown93/artwork-uploader-plex/compare/v2.0.4...v2.0.5) (2026-11-30)

## [2.0.4](https://github.com/jabrown93/artwork-uploader-plex/compare/v2.0.3...v2.0.4) (2026-11-21)

### Bug Fixes

* **docker:** drop default --debug CMD ([#169](https://github.com/jabrown93/artwork-uploader-plex/issues/169)) ([79d4bbd](https://github.com/jabrown93/artwork-uploader-plex/commit/79d4bbdb24cde52e1383554cfc93c27132d64bd1))

## [2.0.3](https://github.com/jabrown93/artwork-uploader-plex/compare/v2.0.2...v2.0.3) (2026-11-16)

## [2.0.2](https://github.com/jabrown93/artwork-uploader-plex/compare/v2.0.1...v2.0.2) (2026-11-09)

## [2.0.1](https://github.com/jabrown93/artwork-uploader-plex/compare/v2.0.0...v2.0.1) (2026-11-03)

### Bug Fixes

* **web:** use the stored Plex token when the form sends the redacted placeholder ([#166](https://github.com/jabrown93/artwork-uploader-plex/issues/166)) ([ef8f4be](https://github.com/jabrown93/artwork-uploader-plex/commit/ef8f4be309f7b15138739d9ddfcffd42d6fca78e))

## [2.0.0](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.18...v2.0.0) (2026-11-03)

### ⚠ BREAKING CHANGES

* **release:** the fork's auth config keys (auth_mode, oidc_provider_name, oidc_allow_password_fallback, session_*, trusted_proxy_count, cors_allowed_origins) are replaced by upstream's (auth_enabled, oidc_enabled, oidc_label, ...); the OIDC callback moves from /auth/oidc/callback to /login/oidc/callback; OIDC_CLIENT_ID/OIDC_CLIENT_SECRET env overrides are gone (use the config keys). See #163.
* **sync:** merge upstream mscodemonkey/artwork-uploader-plex through v1.3.3 (#163)

### Features

* **release:** cut v2.0.0 for the upstream v1.3.3 sync ([#165](https://github.com/jabrown93/artwork-uploader-plex/issues/165)) ([c0dafcb](https://github.com/jabrown93/artwork-uploader-plex/commit/c0dafcb0c8f5f1b28c98e10ab7744e69d36e5d8f)), closes [#163](https://github.com/jabrown93/artwork-uploader-plex/issues/163)
* **sync:** merge upstream mscodemonkey/artwork-uploader-plex through v1.3.3 ([#163](https://github.com/jabrown93/artwork-uploader-plex/issues/163)) ([edc4635](https://github.com/jabrown93/artwork-uploader-plex/commit/edc4635fe43c424ba85fbe6b14c0dd95dec91840))

## [1.1.18](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.17...v1.1.18) (2026-11-02)

## [1.1.17](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.16...v1.1.17) (2026-10-22)

## [1.1.16](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.15...v1.1.16) (2026-10-19)

## [1.1.15](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.14...v1.1.15) (2026-10-12)

## [1.1.14](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.13...v1.1.14) (2026-10-05)


### Bug Fixes

* **deps:** update python docker tag to v3.14.8 ([9e1d199](https://github.com/jabrown93/artwork-uploader-plex/commit/9e1d199f303c9f51831204795cdd9957f5125719))
* **deps:** update python:3.14.8 docker digest to 5046790 ([0f9513c](https://github.com/jabrown93/artwork-uploader-plex/commit/0f9513ce673dbf746a776c5a35af220b45aa528e))

## [1.1.13](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.12...v1.1.13) (2026-09-30)


### Bug Fixes

* **security:** update dependency oauthlib to v4 [security] ([#148](https://github.com/jabrown93/artwork-uploader-plex/issues/148)) ([d339c4a](https://github.com/jabrown93/artwork-uploader-plex/commit/d339c4aff4fb89d92308b639593e90d14cd8bd22))

## [1.1.12](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.11...v1.1.12) (2026-09-29)


### Performance Improvements

* **zip:** memoize Plex title resolution per import run ([#145](https://github.com/jabrown93/artwork-uploader-plex/issues/145)) ([2dd8c15](https://github.com/jabrown93/artwork-uploader-plex/commit/2dd8c15d6e9f5ef6c3aaeda0be883b293616bfad)), closes [#133](https://github.com/jabrown93/artwork-uploader-plex/issues/133)

## [1.1.11](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.10...v1.1.11) (2026-09-29)


### Performance Improvements

* **plex:** memoize Plex show/season/episode lookups in UploadProcessor ([#146](https://github.com/jabrown93/artwork-uploader-plex/issues/146)) ([0ed947f](https://github.com/jabrown93/artwork-uploader-plex/commit/0ed947fa05c20d95aea29daaf7b14af73ea5c2be)), closes [#132](https://github.com/jabrown93/artwork-uploader-plex/issues/132)

## [1.1.10](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.9...v1.1.10) (2026-09-26)


### Bug Fixes

* **release:** build and sign image in this repo's workflow ([#143](https://github.com/jabrown93/artwork-uploader-plex/issues/143)) ([4797f2f](https://github.com/jabrown93/artwork-uploader-plex/commit/4797f2f8326e85de1863f41e993408869aa2968b)), closes [jabrown93/homelab#3190](https://github.com/jabrown93/homelab/issues/3190)

## [1.1.9](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.8...v1.1.9) (2026-09-21)


### Bug Fixes

* **deps:** update python:3.14.7 docker digest to a2e9788 ([aaffc4d](https://github.com/jabrown93/artwork-uploader-plex/commit/aaffc4d5704d901fe1fa1b6494d50e58c479be0e))
* **deps:** update python:3.14.7 docker digest to be8ccd0 ([17a2211](https://github.com/jabrown93/artwork-uploader-plex/commit/17a2211b9e1d6a69288b21eca65e26fd1a34aa8e))
* **deps:** update python:3.14.7 docker digest to ffc89bc ([58047f5](https://github.com/jabrown93/artwork-uploader-plex/commit/58047f51b8376c0f31d20ac3960d3fdc8cc2af59))

## [1.1.8](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.7...v1.1.8) (2026-09-14)


### Bug Fixes

* **deps:** update python:3.14.7 docker digest to e06cc11 ([5d724cd](https://github.com/jabrown93/artwork-uploader-plex/commit/5d724cd5c1a98efcc2c65421edb86286cb409eff))

## [1.1.7](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.6...v1.1.7) (2026-09-01)


### Bug Fixes

* **plex:** recover libraries after startup outage ([#137](https://github.com/jabrown93/artwork-uploader-plex/issues/137)) ([8396c2f](https://github.com/jabrown93/artwork-uploader-plex/commit/8396c2f49246416ddc44d2d34ab47c66bd0cfa99))

## [1.1.6](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.5...v1.1.6) (2026-09-01)


### Bug Fixes

* isolate chunked uploads by socket client ([#140](https://github.com/jabrown93/artwork-uploader-plex/issues/140)) ([2db9c9a](https://github.com/jabrown93/artwork-uploader-plex/commit/2db9c9a0029976862ca0801b4c528ccd503e8d47))

## [1.1.5](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.4...v1.1.5) (2026-09-01)


### Bug Fixes

* report bulk import upload failures ([#139](https://github.com/jabrown93/artwork-uploader-plex/issues/139)) ([eb50aad](https://github.com/jabrown93/artwork-uploader-plex/commit/eb50aadf711de8761de41525b6ef351e6b2ef5c0))

## [1.1.4](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.3...v1.1.4) (2026-09-01)


### Bug Fixes

* **deps:** update python:3.14.7 docker digest to 8edbf9e ([228471d](https://github.com/jabrown93/artwork-uploader-plex/commit/228471d96803de98e6bd6a0848bb39017ae4012d))
* **docker:** restore runtime user and signal handling ([#138](https://github.com/jabrown93/artwork-uploader-plex/issues/138)) ([6d76252](https://github.com/jabrown93/artwork-uploader-plex/commit/6d762528a71e2ac8bdc4bd68241e171523350927))

## [1.1.4-beta.1](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.3...v1.1.4-beta.1) (2026-09-01)


### Bug Fixes

* **deps:** update python:3.14.7 docker digest to 8edbf9e ([228471d](https://github.com/jabrown93/artwork-uploader-plex/commit/228471d96803de98e6bd6a0848bb39017ae4012d))
* **docker:** restore runtime user and signal handling ([#138](https://github.com/jabrown93/artwork-uploader-plex/issues/138)) ([6d76252](https://github.com/jabrown93/artwork-uploader-plex/commit/6d762528a71e2ac8bdc4bd68241e171523350927))

## [1.1.3](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.2...v1.1.3) (2026-08-30)


### Bug Fixes

* **deps:** update python:3.14.7 docker digest to 1b3f778 ([a84d28d](https://github.com/jabrown93/artwork-uploader-plex/commit/a84d28db4d763c36313799dc536ece89784b0c22))
* **deps:** update python:3.14.7 docker digest to 93e0cf8 ([383c4a0](https://github.com/jabrown93/artwork-uploader-plex/commit/383c4a030ab12e9df73d1f1ac499f395b575e51d))
* **deps:** update python:3.14.7 docker digest to b0aed0e ([a1f5ee7](https://github.com/jabrown93/artwork-uploader-plex/commit/a1f5ee746894a27aaf429d7a0ca2f1cfd20d61e9))
* **security:** contain bulk import and upload filenames to their directories ([#134](https://github.com/jabrown93/artwork-uploader-plex/issues/134)) ([13a756c](https://github.com/jabrown93/artwork-uploader-plex/commit/13a756c1941e5894c9981ed5ca8720268b3521f1))

## [1.1.2](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.1...v1.1.2) (2026-08-17)


### Bug Fixes

* **deps:** update python:3.14.7 docker digest to 4fad234 ([caf889e](https://github.com/jabrown93/artwork-uploader-plex/commit/caf889eff1068fd30d87eee0f1312c406f1b4656))
* **deps:** update python:3.14.7 docker digest to 5ef1a8c ([e37ea56](https://github.com/jabrown93/artwork-uploader-plex/commit/e37ea561fcd80ba85939cbf2fc13271fafe56986))

## [1.1.1](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.1.0...v1.1.1) (2026-08-10)


### Bug Fixes

* **deps:** update python docker tag to v3.14.7 ([50c45df](https://github.com/jabrown93/artwork-uploader-plex/commit/50c45df0e6f414ff733c3b1c339087185422f8ff))
* **deps:** update python:3.14.6 docker digest to 004e5a1 ([09ab827](https://github.com/jabrown93/artwork-uploader-plex/commit/09ab8274ced9dfbfd141d36344f21ee5703339c5))
* **deps:** update python:3.14.6 docker digest to 51570a5 ([b49f368](https://github.com/jabrown93/artwork-uploader-plex/commit/b49f3688eecd9bac3d60924adf309c3a45b486c9))

# [1.1.0](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.0.1...v1.1.0) (2026-08-05)


### Features

* serve HTTPS with user-provided TLS cert and key ([#118](https://github.com/jabrown93/artwork-uploader-plex/issues/118)) ([6a92693](https://github.com/jabrown93/artwork-uploader-plex/commit/6a9269349b9759571ba9e56ba43c675a1d088652))

## [1.0.1](https://github.com/jabrown93/artwork-uploader-plex/compare/v1.0.0...v1.0.1) (2026-08-03)


### Bug Fixes

* **deps:** pin python docker tag to 5f1cdbc ([a0fc7f4](https://github.com/jabrown93/artwork-uploader-plex/commit/a0fc7f4f46b4de7d6abd921067fb2b16dfa3b7e2))

# [1.0.0](https://github.com/jabrown93/artwork-uploader-plex/compare/v0.10.1...v1.0.0) (2026-08-01)


* feat(auth)!: OIDC single sign-on, Socket.IO authentication, secret redaction ([#116](https://github.com/jabrown93/artwork-uploader-plex/issues/116)) ([3bd99d6](https://github.com/jabrown93/artwork-uploader-plex/commit/3bd99d6e380a621458ab2de22b17381b3b351a4a))


### BREAKING CHANGES

* cross-origin HTTP and Socket.IO requests are rejected unless
the origin is listed in `cors_allowed_origins`, and Socket.IO clients must
carry an authenticated session whenever authentication is enabled.

Claude-Session: https://claude.ai/code/session_01L36Toh7ZeuvkytjGaAuXnB

* fix(security): stop sending stored secrets to the web UI

The settings payload carried the Plex token and the Radarr/Sonarr API keys to
the browser in cleartext on every config load. They are now replaced with a
placeholder, alongside the OIDC client secret that already was.

Echoing the placeholder back keeps the stored value, typing over it sets a new
one, and clearing the field removes it. "Test Plex connection" falls back to the
stored token when the field is untouched. The placeholder deliberately matches
the token input's validation pattern so the settings form still submits.

Saving no longer reports failure when only the Plex reconnect fails: the
settings are already stored at that point, so an unreachable server now
produces a warning instead of a misleading "could not be saved", and the UI
gets its save_config acknowledgement either way.

Claude-Session: https://claude.ai/code/session_01L36Toh7ZeuvkytjGaAuXnB

## [0.10.1](https://github.com/jabrown93/artwork-uploader-plex/compare/v0.10.0...v0.10.1) (2026-07-25)


### Bug Fixes

* **renovate:** actually enable branch automerge ([#115](https://github.com/jabrown93/artwork-uploader-plex/issues/115)) ([45c6827](https://github.com/jabrown93/artwork-uploader-plex/commit/45c6827409b6452568ea65b9b33142e4587b58a3))

# [0.10.0](https://github.com/jabrown93/artwork-uploader-plex/compare/v0.9.1...v0.10.0) (2026-07-20)


### Bug Fixes

* **ci:** install @semantic-release/exec for the release workflow ([#112](https://github.com/jabrown93/artwork-uploader-plex/issues/112)) ([4db1e89](https://github.com/jabrown93/artwork-uploader-plex/commit/4db1e89f5c643d4067bee3b39df6a1d8553fc188))


### Features

* add skip_locked_artwork option to skip locked Plex fields ([#94](https://github.com/jabrown93/artwork-uploader-plex/issues/94)) ([57c118a](https://github.com/jabrown93/artwork-uploader-plex/commit/57c118ab8c26447a8cb184fe190b609c745ac459)), closes [#55](https://github.com/jabrown93/artwork-uploader-plex/issues/55)
* automate versioning and releases via semantic-release ([#91](https://github.com/jabrown93/artwork-uploader-plex/issues/91)) ([e8a0cd6](https://github.com/jabrown93/artwork-uploader-plex/commit/e8a0cd6717bc028cffae4d3c828876d76b5acf43))
