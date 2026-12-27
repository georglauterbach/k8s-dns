# Changelog

All notable changes to this project will be documented in this file. The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## Unreleased

> [!NOTE]
>
> Changes in this section have not been released yet.

- **Updated**
  - updated Alpine (base image) from 3.25.0 to 3.25.1

## [0.8.0] - 2026-12-27

- **Changed**
  - `configuration/named.conf` now enables DNSSEC validation
  - documented that a read-only root filesystem needs a writable volume at `/var/cache/named`
- **Added**
  - CI starts the image and checks that `named` answers
  - Dependabot updates the base image again
- **Removed**
  - the image no longer contains an `rndc.key`; mount your own to use `rndc`
- **Fixed**
  - the image contains the default `named.conf` again
  - `user_patches_main` is now called when the user script defines it
  - the image label `org.opencontainers.image.revision` now contains the commit
  - changes to `Containerfile` on `main` now trigger a build

## [0.7.0] - 2026-12-06

- **Updated**
  - updated Alpine (base image) from 3.24 to 3.25
  - update GitHub Actions
- **Added**
  - introduced template from [`georglauterbach/template`](https://github.com/georglauterbach/template)

## [0.6.1] - 2026-08-01

- **Changed**
  - `bind` and associated packages now have a floating tag again (so that future builds are still possible
    with the selected Alpine version)
- **Fixed**
  - resolved failing workflow due to missing declared secrets

## [0.6.0] - 2026-02-07

- **Changed**
  - `LABELS` in `Dockerfile` were revised
  - Alpine bumped to 3.23
- **Added**
  - `configuration/named.conf` is now the default configuration inside the container
  - also exposed port 53 in `Dockerfile`
- **Removed**
  - removed packages `bash` & `tz-data` from image
  - removed time zone setup from image

## [0.5.0] - 2025-06-02

- **Updated**
  - updated Alpine (base image) from 3.21 to 3.22

## [0.4.0] - 2025-05-19

- **Updated**
  - updated Alpine (base image) from 3.20 to 3.21
  - updated workflows and their runners (Ubuntu 24.04)

## [0.3.0] - 2024-05-28

- **Updated**
  - updated Alpine (base image) from 3.16 to 3.20

## [0.2.1] - 2022-11-24

- **Added**
  - a new file called `VERSION` used for checking the version
- **Changed**
  - build arguments use different syntax now
  - `org.opencontainers.image.version` & `org.opencontainers.image.revision` have new values

## [0.2.0] - 2022-11-16

- **Added**
  - usage information
  - option to set config and user patches file with environment variables
- **Changed**
  - adjusted ENV variable names in [#4](https://github.com/georglauterbach/k8s-dns/pull/4)
  - adjusted `Makefile`'s `run` target in [#4](https://github.com/georglauterbach/k8s-dns/pull/4)
  - changed to a Ubuntu base image in [#4](https://github.com/georglauterbach/k8s-dns/pull/4)
  - refactored `Dockerfile` in [#4](https://github.com/georglauterbach/k8s-dns/pull/4)
  - added a changelog [#4](https://github.com/georglauterbach/k8s-dns/pull/4)
  - improved entrypoint script (better user-integration)
- **Fixed**
  - updated PR linting workflow to now actually run on PR

## [0.1.0] - 2022-07-05

- initial release

[0.1.0]: https://github.com/georglauterbach/k8s-dns/releases/tag/v0.1.0
[0.2.0]: https://github.com/georglauterbach/k8s-dns/releases/tag/v0.2.0
[0.2.1]: https://github.com/georglauterbach/k8s-dns/releases/tag/v0.2.1
[0.3.0]: https://github.com/georglauterbach/k8s-dns/releases/tag/v0.3.0
[0.4.0]: https://github.com/georglauterbach/k8s-dns/releases/tag/v0.4.0
[0.5.0]: https://github.com/georglauterbach/k8s-dns/releases/tag/v0.5.0
[0.6.0]: https://github.com/georglauterbach/k8s-dns/releases/tag/v0.6.0
[0.6.1]: https://github.com/georglauterbach/k8s-dns/releases/tag/v0.6.1
[0.7.0]: https://github.com/georglauterbach/k8s-dns/releases/tag/v0.7.0
[0.8.0]: https://github.com/georglauterbach/k8s-dns/releases/tag/v0.8.0
