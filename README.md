# FroggerPro device tree (CalyxOS A16)

Device tree for the Nothing Phone (4a) Pro, codename **FroggerPro** (SoC SM7750
family), for the CalyxOS A16 platform. Based on
`AmphibianArcade/android_device_nothing_FroggerPro`; `NOTICE` records the
provenance, the base commit and how local changes are attributed.

## Building it

Sync this tree with the CalyxOS A16 manifest (branch `calyx-16`), then:

- extract the matching stock vendor blobs from a Nothing OS release into
  `vendor/nothing/FroggerPro` (`extract-files.py`); the vendor directory is
  not part of this repository;
- the add-on makefiles referenced from `device.mk` with
  `inherit-product-if-exists` live in the vendor tree; a clone without them
  builds a reduced image.

Build with `lunch calyx_FroggerPro` (userdebug) and the standard CalyxOS
`brunch`/`m otapackage` flow.

Limitations, per-change records and release notes live in the project
changelog, not in this tree.
