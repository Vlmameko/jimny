# Changelog

## v0.3 — мастер-компоновка (2026-12-19)

- Added one shared parameter library for the 1:10 layout, coordinate datums,
  wheel centres, frame envelopes, powertrain/electronics envelopes, candidate
  body mounts, suspension points, and component IDs.
- Added a unified OpenSCAD layout assembly. It shows only bounding envelopes
  and interface markers; no detailed frame, axle, suspension, or body surfaces.
- Added `MASTER_LAYOUT.md`, `MASTER_DIMENSIONS.md`, and `INTERFACES.md`.
- Updated `PARTS_REGISTER.csv` to include master-layout components and IDs.
- Preserved the existing `JIMNY_JB74_RC10_master_v01.scad` source unchanged.
- Marked component packaging, frame position, and suspension points as
  assumptions requiring confirmation against selected hardware and prototypes.

## v0.2 — preliminary body concept

- See the existing `JIMNY_JB74_RC10_master_v01.scad`; this filename retains
  the original master-file naming, while its source header identifies concept
  revision v0.2.
