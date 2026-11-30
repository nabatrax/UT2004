# UT2004
Ballistic Weapons Control Support — V1

Package: BWControlSupportV1.u
Version: 1.0
Compatibility: Unreal Tournament 2004 — Ballistic Weapons 2.5
Release Status: Initial Release Candidate

Overview

Ballistic Weapons Control Support is a lightweight server-side mutator designed to automatically integrate Ballistic Weapons 2.5 keybindings into the native Unreal Tournament 2004 controls menu.

Traditionally, clients are required to manually install Ballistic.int to register the additional Ballistic Weapons controls. This presents a limitation for multiplayer servers, as UT2004's standard package download mechanism does not distribute standalone .int files.

This mutator eliminates that requirement by dynamically registering the Ballistic Weapons controls through a server-distributed UnrealScript package.

Features

Automatic client-side initialization upon joining the server.

Native integration with the UT2004 Configure Controls menu.

No manual client-side installation required.

No requirement for clients to install Ballistic.int.

Preservation of existing player keybindings.

Persistent storage of player-assigned controls.

Automatic restoration of the original controls menu upon disconnecting.

Support for standard UT2004 HTTP redirect downloads.

No modifications to original UT2004 or Ballistic Weapons packages.

Requirements

Unreal Tournament 2004 dedicated server.

Ballistic Weapons 2.5 installed and configured on the server.

Server administrator access.

Client package downloads enabled.

HTTP redirect server (optional but recommended).

Server Installation

1. Install the package

Copy the following file into the UT2004 server's System directory:

BWControlSupportV1.u

If provided, also copy the following registration metadata file into the same directory:

BWControlSupportV1.ucl

The .ucl file supports mutator discovery through the game's interface and WebAdmin.

2. Register the server package

Open the server's UT2004.ini configuration file.

Locate the following section:

[Engine.GameEngine]

Append the following entry to the existing list of server packages:

ServerPackages=BWControlSupportV1

Do not remove any existing server package entries.

If the server uses an alternative configuration file, apply this change to that file instead.

3. Configure HTTP redirect downloads (optional)

If the server utilizes an HTTP redirect, compress the package using the UT2004 command-line utility.

From the server's System directory, execute:

.\ucc.exe compress BWControlSupportV1.u

This generates:

BWControlSupportV1.u.uz2

Copy the compressed file into the HTTP redirect directory alongside the existing compressed UT2004 packages.

Only the compressed .u.uz2 file is required on the HTTP redirect server when compressed downloads are enabled. Do not compress or publish the .ucl file for automatic client distribution.

4. Activate the mutator

The mutator can be activated through WebAdmin or the dedicated server's launch parameters.

WebAdmin

Locate the following mutator in the available mutators list:

Ballistic Weapons Control Support

Add it to the selected mutators alongside Ballistic Weapons.

Command-line configuration

Append the following class to the server's existing mutator list:

BWControlSupportV1.BWControlMutator

Example:

.\ucc.exe server "DM-Rankin?game=XGame.xDeathMatch?Mutator=BallisticV25.Mut_Ballistic,BWControlSupportV1.BWControlMutator" -log=Server.log

5. Restart the server

Completely restart the dedicated server to apply the package registration and mutator configuration.

Client Instructions

No manual installation is required.

Connect to a server running Ballistic Weapons Control Support.

Allow UT2004 to download the required packages.

Open Settings → Input → Configure Controls.

Locate the Ballistic Weapons section.

Assign the desired keybindings.

Player-assigned keybindings are saved in the client's User.ini and persist between connections.

Upon disconnecting, the original UT2004 controls menu is restored.

Technical Implementation

The package consists of three UnrealScript classes:

Class

Description

BWControlMutator

Initializes the client-side interaction through Unreal Engine actor replication.

BWControlInteraction

Manages temporary controls menu substitution and restoration.

BWControlBinder

Extends the native controls menu and dynamically registers Ballistic Weapons keybinding definitions.

The downloaded package is stored in the client's standard UT2004 cache. If the package is purged, it will be downloaded again upon reconnecting.

Troubleshooting

If the Ballistic Weapons controls do not appear:

Verify that BWControlSupportV1.u exists in the server's System directory.

Verify that the package is registered under ServerPackages.

Verify that the mutator is active.

Verify that the compressed redirect package matches the server's compiled package.

Verify that Ballistic Weapons 2.5 is installed and functioning.

Review the client's UT2004.log.

The following PowerShell command can be used to locate relevant diagnostic messages:

Select-String -Path ".\UT2004.log" -Pattern "BWControlSupport"

Expected log messages include:

BWControlSupport: Original menu: GUI2K4.ControlBinder
BWControlSupport: Custom controls menu activated.
BWControlSupport: Client interaction initialized.
BWControlSupport: Ballistic Weapons controls registered.
BWControlSupport: Original controls menu restored.

Log output may be buffered until the game exits.

Uninstallation

To remove the mutator from the server:

Stop the dedicated server.

Remove the mutator from the active mutator list.

Remove ServerPackages=BWControlSupportV1 from the server configuration.

Remove the associated .u, .ucl, and .u.uz2 files.

Restart the server.

Previously assigned client keybindings will remain in User.ini.

Release Notes — V1.0

Initial implementation of automatic Ballistic Weapons control registration.

Implemented replicated client-side interaction initialization.

Implemented temporary native controls menu substitution.

Implemented automatic menu restoration.

Verified server-to-client package distribution.

Verified repeated initialization and cleanup.

Verified keybinding persistence across connections.

Successfully compiled with zero errors and zero warnings.

Known Limitations

Designed and tested specifically for Ballistic Weapons 2.5.

Compatibility with other mods that replace the native controls menu has not been verified.

Abnormal disconnection and crash recovery have not been fully tested.

Independent validation on a completely untouched UT2004 client remains pending.

Versioning

The V1 package should remain unchanged following distribution. Future modifications should use a new package name, such as BWControlSupportV2, to prevent package mismatch errors with existing client caches.

Credits

Ballistic Weapons was originally developed by RuneStorm.

Ballistic Weapons Control Support is an independent compatibility mutator intended to improve the multiplayer installation and configuration experience. It is not an official RuneStorm release.
