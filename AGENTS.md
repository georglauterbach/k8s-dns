# k8s-dns - Agent Guide

BIND9 on Alpine; with K8s in mind. Bring your own `named.conf` and get up and running.

## Repository Layout

|Path|Purpose|
|:-|:-|
|`.github/`|GitHub-related content like CI/CD, issues, etc.|
|`configuration/`|Default BIND9 configuration that the image contains|
|`scripts/`|Entrypoint of the image|
|`CHANGELOG.md`|Keep a Changelog history|
|`Containerfile`|Definition of the image|
|`cspell.config.yaml`|Spell-check configuration|
|`Justfile`|Commands to build and run the image locally|
|`README.md`|Project description|
