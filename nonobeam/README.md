# Zeus Panel Dock

Customized Nonobeam Panel Dock for KDE Plasma 6.

## Recovery material

- upstream-url: original repository
- upstream-version: pinned upstream commit
- patches/zeus-dock.patch: customized QML
- blur-helper/: custom C++/QML blur integration

## Customizations

- Hover magnification and neighboring icon scaling
- Compact dock background geometry
- Customized running and active indicators
- Drag and reorder geometry
- KWindowEffects blur integration

## Deployment

Plasmoid ID: per.nonobeam.paneldock

Installation directory:
~/.local/share/plasma/plasmoids/per.nonobeam.paneldock/

The blur helper is built using CMake. Its shared library and
qmldir file are deployed into contents/ui/blur/ inside the
installed plasmoid.

## Validation

Patch reconstruction, deployed QML comparison, and independent
blur helper compilation passed on December 21, 2026.

Compiled binaries are intentionally excluded from Git.

Known issue: glass may occasionally require an initial hover
after restarting Plasma.

Full installation automation is deferred.
