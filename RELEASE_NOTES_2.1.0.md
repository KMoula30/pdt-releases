# PDT 2.1.0

## What changed

### New

- **Operating point tool.** The Template screen has a new button "Operating point...". It solves the motor on screen at one current, with progress and cancel, and makes no job and no result file. It shows the field on the mesh with a position slider, the air-gap flux density, the waves of one period, the losses against speed, the iron loss map and the induced voltage. "No load" solves the same positions at zero current, and the two results are paired. Export writes the result to one file.
- **User manual.** The full user manual comes with the program: Help > User manual. It is also a file of this release.
- **Cluster nodes run the installed program.** A cluster node now holds a compiled copy of the program of your version, sent by "Update nodes". A node no longer needs a copy of the source code.
- **Results can stay on the cluster.** The storage "On the nodes" keeps each result on the node that solved it. "Copy these results to this PC" brings the checked rows over.
- **Inverter junction temperature check.** Each switch of the library has its highest allowed junction temperature. The inverter map marks the points above it and the metrics give the smallest margin and a pass flag.
- **Short circuit in time.** The dynamic stage keeps the whole transient of the short circuit (currents and torque against time), not only its peaks.

### Fixes that change results

- **Flux linkage of slots with unequal layers (SynRM).** The flux linkage now weights each coil side by its area. Designs whose slot layers differ in area (for example a tapered SynRM slot) change; designs with equal layers do not.
- **Automatic skew angle.** The automatic skew angle is now one full cogging period, so the skew cancels the cogging torque as intended. Before, the slices sat too close and much of the cogging stayed. A typed skew angle keeps its meaning.
- **Sound power of the noise model.** Two errors made the sound power too low (about 9 dB for most orders) and made a longer stack look quieter. Natural frequencies and resonance speeds do not change.
- **GaN switch on-resistance.** The GaN switch GaN126A100V now has the on-resistance of its datasheet (1.7 mOhm at 25 C, before 8.3 mOhm). Its conduction losses fall.
- **Battery cell tables.** The open-circuit voltage and its temperature slope now come from the cell's own data at the right state of charge. Before, the tables sat on a shifted state-of-charge axis.
- **Battery cell R1 and tau1.** The resistance and time constant of the cell's RC branch are now fitted exactly. Before, they came out too small.
- **Actuator selection.** The selection of actuators for a robot no longer drops candidates early. It could lose the best answer for a small number of actuator types, or find none.
- **Gearbox bearing loads.** The bearing loads of planetary stages now follow the balance of forces. Bearing losses and efficiencies of the gearbox and of the drive unit change a little.
- **Gearbox life, drive unit fault torque, robot energy.** The backdrive life of each duty point uses its own forward solve. The fault torques of a drive unit with more than one motor now scale with the number of motors. The energy of a joint counts electrical energy only. The energy of a robot run at a step the battery cannot supply is now the energy the battery gave.
- **Actuator selection with missing data.** A missing cost, energy, mass or mass price now stops the selection with the name of the unit, in place of counting as 0. The mass price of a joint is found again for robot files that name their joints in a different form.
- **Cluster node pause.** Pausing one node no longer pauses other nodes whose names begin the same way.
- **Cluster storage.** A cluster target now takes its own store at once when you switch to it.

### Results stored with 2.0.0

Results stored by PDT 2.0.0 are stale in the quantities above. Solve the affected stages again: FEA and the later stages for SynRM designs, the dynamic stage and later for designs with automatic skew, eDrive for the noise results, the inverter and later for GaN designs and for the junction check, the battery cell and pack, the gearbox and drive unit, and the robot stages.

## Files of this release

<!-- files: written by release.publish_linux -->
- **Arch Linux:** the package `pdt-2.1.0-1-x86_64.pkg.tar.zst`, also in the pacman repository of this project (see the README).
- **Ubuntu:** the package `pdt_2.1.0-1_amd64.deb`, also in the apt repository of this project.
- **Fedora:** the package `pdt-2.1.0-1.x86_64.rpm`, also in the dnf repository of this project.
- **NixOS:** the package `pdt` of the overlay of this repository installs the Arch package `pdt-2.1.0-1-x86_64.pkg.tar.zst`.
- **Windows:** no installer in this release. The newest is `PDT_2.0.0_x64-setup.exe` of the release [v2.0.0](https://github.com/KMoula30/pdt-releases/releases/tag/v2.0.0).
- **The third-party sources:** `pdt-2.1.0-linux-x86_64-third-party-sources.tar`, the source code that the licences of the third-party parts ask for. Not encrypted.
- **The user manual:** `PDT-User-Manual-2.1.0.pdf`, the PDF that Help > User manual opens in the app. Not encrypted.
<!-- /files -->

## Checksums

`SHA256SUMS` holds the checksum of each file of this release. The README explains how to check a file.
