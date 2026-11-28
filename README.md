# JuneOS product: OnePlus 8

This project defines the initial JuneOS product configuration for the OnePlus
8 (`instantnoodle`). It gives JuneOS a separate product identity while
reusing the official LineageOS device integration.

## Product inheritance

`juneos_instantnoodle.mk` inherits
`device/oneplus/instantnoodle/lineage_instantnoodle.mk`, which brings in the
LineageOS device, common SM8250, and hardware configuration. JuneOS defaults
are included afterward. The initial defaults file is intentionally a
documented placeholder: it does not remove inherited packages or services.

## Separate product repository and Android integration

This directory is being prepared to become the root of a separate JuneOS
product Git project. It will remain independent of the LineageOS manifest
fork. The future project should be made available in an Android source
checkout at `vendor/juneos/products`, matching the paths used by
`juneos_instantnoodle.mk`.

Once the separate repository and its canonical GitHub URL and branch have
been established, add it to a local manifest at the `vendor/juneos/products`
path. Verify the repository URL and branch before adding that manifest entry.
Android product discovery should then find this project's `AndroidProducts.mk`
under `vendor/`; no symlink or duplicate copy is part of this integration
plan.

After integration, device repositories and required vendor files are
available, select `juneos_instantnoodle-bp4a-userdebug` and build from the
Android source root. The `bp4a` release configuration is the current
LineageOS 23.2 release target.

The wider device and build plan is maintained separately in the JuneOS
workspace at `build/DEVICE_BUILD_PLAN.md`.

## Not implemented yet

- JuneOS browser-first home experience or Chromium browser application.
- PWA and web-application management.
- JuneOS Quick Settings or other System UI changes.
- JuneOS-specific Phone, Camera, Gallery, or Files applications.
- Package pruning, Google services policy, OTA/update configuration, and
  release signing.
- JuneOS overlays or product defaults beyond this initial placeholder.
