# Changelog

All notable changes to this add-on will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).




















## [13.6.1.1] - 2026-12-27

This release only updates the add-on. Homey Self-Hosted Server stays on version 13.6.1.

### Added
- Homey Web App in the Home Assistant sidebar. Turn on **Show in sidebar** on the add-on page.

### Changed
- The add-on no longer needs full access to your system. It now only requests the `SYS_ADMIN` permission, which Python-based Homey apps need, and limits what it may mount with its own AppArmor profile. You can keep Protection mode turned on.

### Fixed
- Python-based Homey apps crashed on start because the add-on was not allowed to mount the files they need.

## [13.6.1] - 2026-12-19
### Changed
- Updated Homey Self-Hosted Server base image to version 13.6.1
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.6.0] - 2026-12-08
### Changed
- Updated Homey Self-Hosted Server base image to version 13.6.0
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.5.5] - 2026-12-01
### Changed
- Updated Homey Self-Hosted Server base image to version 13.5.5
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.5.4] - 2026-11-10
### Changed
- Updated Homey Self-Hosted Server base image to version 13.5.4
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.5.3] - 2026-10-22
### Changed
- Updated Homey Self-Hosted Server base image to version 13.5.3
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.5.2] - 2026-10-16
### Changed
- Updated Homey Self-Hosted Server base image to version 13.5.2
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.5.1] - 2026-09-29
### Changed
- Updated Homey Self-Hosted Server base image to version 13.5.1
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.5.0] - 2026-09-08
### Changed
- Updated Homey Self-Hosted Server base image to version 13.5.0
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.4.1] - 2026-08-19
### Changed
- Updated Homey Self-Hosted Server base image to version 13.4.1
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.4.0] - 2026-07-28
### Changed
- Updated Homey Self-Hosted Server base image to version 13.4.0
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.3.1] - 2026-07-11
### Changed
- Updated Homey Self-Hosted Server base image to version 13.3.1
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.3.0] - 2026-06-30
### Changed
- Updated Homey Self-Hosted Server base image to version 13.3.0
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.2.1] - 2026-06-12
### Changed
- Updated Homey Self-Hosted Server base image to version 13.2.1
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.2.0] - 2026-05-22
### Changed
- Updated Homey Self-Hosted Server base image to version 13.2.0
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.1.5] - 2026-05-12
### Changed
- Updated Homey Self-Hosted Server base image to version 13.1.5
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.1.0] - 2026-04-01
### Changed
- Updated Homey Self-Hosted Server base image to version 13.1.0
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [13.0.0] - 2026-03-12
### Changed
- Updated Homey Self-Hosted Server base image to version 13.0.0
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [12.13.0] - 2026-03-11
### Changed
- Updated Homey Self-Hosted Server base image to version 12.13.0
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [12.12.0] - 2026-02-22
### Changed
- Updated Homey Self-Hosted Server base image to version 12.12.0
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [12.11.1] - 2026-01-22
### Changed
- Updated Homey Self-Hosted Server base image to version 12.11.1
- You can check out the Homey Self-Hosted Server changelog here: https://homey.app/en-us/wiki/homey-shs-changelog/

## [0.0.5] - 2025-12-25

### Fixed

- Fixed rrdcached service crash (exit code 5) by implementing a wrapper script that handles path resolution issues
- Fixed persistent storage setup by switching from cont-init.d approach to entrypoint wrapper (base image doesn't use s6-overlay)
- Fixed license shield link in README

### Changed

- Refactored Dockerfile to use rootfs directory structure instead of copying individual files
- Changed privileged mode configuration from specific capabilities to `full_access: true` for better compatibility
- Simplified persistent storage setup to use symlinks instead of bind mounts for better reliability
- Improved code comments throughout the codebase
- Updated port numbers in documentation and configuration to correct values (HTTP: 4859, HTTPS: 4860, Bridge V2: 4862)

### Added

- Added webui and watchdog configuration in config.yaml
- Added Web UI documentation section
- Added build.yaml for custom base image support
- Added rrdcached wrapper script to handle path resolution issues
- Added entrypoint wrapper script for persistent storage configuration

## [0.0.4] - 2025-12-17

### Added

- Added troubleshooting note in documentation for when Home Assistant can't find the add-on after adding the repository

### Fixed

- Fixed license link path in README
- Fixed documentation link formatting

### Changed

- Reordered support section in main README for better organization

## [0.0.3] - 2025-12-16

### Fixed

- Fixed image path encoding in README (space to URL encoding)
- Improved documentation formatting in support section

## [0.0.2] - 2025-12-16

### Changed

- Updated repository URLs to `addon-homeyshs` across all documentation and configuration files

### Added

- Added image to README files

## [0.0.1] - 2025-12-16

### Added

- Initial release of Homey Self-Hosted Server add-on
- Support for amd64 and aarch64 architectures
- Host networking support for device discovery
- Automatic data persistence

