# KWin Glass

Custom compatibility patch for the Glass compositor effect.

## Validated environment

- Kubuntu 26.04
- KWin 6.6.7
- Wayland
- Qt 6.10.2
- KDE Frameworks 6.24.0

## Recovery material

- upstream-url: original repository
- upstream-version: pinned upstream commit
- patches/kwin-6.6-compat.patch: compatibility modifications
- install_manifest.txt: installed system files

## Changes

- Correct shader resource loading.
- Correct Wayland blur region handling.

## Build

Clone the recorded upstream repository, check out the pinned
commit, and apply the compatibility patch.

Configure a Release CMake build with installation prefix /usr.

Patch reconstruction and independent compilation were validated
on Zeus on December 21, 2026.

Recheck KWin compatibility following system upgrades.
Native KDE Blur must not be enabled alongside Glass.

Full installation automation is deferred.
