# Ballistic Weapons Control Support — V1

![Version](https://img.shields.io/badge/version-1.0-blue)
![Game](https://img.shields.io/badge/game-UT2004-orange)
![Status](https://img.shields.io/badge/status-release_candidate-green)

## Overview

Ballistic Weapons Control Support is a lightweight server-side mutator
designed to automatically integrate Ballistic Weapons 2.5 keybindings
into the native Unreal Tournament 2004 controls menu.

Traditionally, clients must manually install `Ballistic.int` to register
the additional Ballistic Weapons controls. This presents a limitation
for multiplayer servers because UT2004's standard package download
mechanism does not distribute standalone `.int` files.

This mutator eliminates that requirement by dynamically registering
the Ballistic Weapons controls through a server-distributed
UnrealScript package.

## Features

- Automatic client-side initialization upon joining the server.
- Native integration with the UT2004 Configure Controls menu.
- No manual client-side installation required.
- No requirement for clients to install `Ballistic.int`.
- Preservation of existing player keybindings.
- Persistent storage of player-assigned controls.
- Automatic restoration of the original controls menu upon disconnecting.
- Support for standard UT2004 HTTP redirect downloads.
- No modifications to original UT2004 or Ballistic Weapons packages.

## Requirements

- Unreal Tournament 2004
- Ballistic Weapons 2.5
- Dedicated server with client downloads enabled
- HTTP redirect server (optional but recommended)

## Release Files

| File | Description |
| --- | --- |
| `BWControlSupportV1.u` | Compiled UnrealScript package |
| `BWControlSupportV1.ucl` | Mutator registration metadata |
| `BWControlSupportV1.u.uz2` | Compressed HTTP redirect package |

## Server Installation

### 1. Install the Package

Copy `BWControlSupportV1.u` into the server's `System` directory.

If provided, also copy `BWControlSupportV1.ucl` into the same directory.

The `.ucl` file supports mutator discovery through the game interface
and WebAdmin.

```text
UnrealTournament2004/
└── System/
    ├── BWControlSupportV1.u
    └── BWControlSupportV1.ucl
```

### 2. Register the Server Package

Open the server's `UT2004.ini` configuration file.

Locate the following section:

```ini
[Engine.GameEngine]
```

Append the following entry to the existing list of server packages:

```ini
ServerPackages=BWControlSupportV1
```

> **Important:** Do not remove any existing ServerPackages entries.
> If the server uses an alternative INI file, modify that file instead.

### 3. Configure HTTP Redirect (Optional)

If the server utilizes an HTTP redirect, compress the package using
the Unreal Tournament command-line utility.

From the server's `System` directory, execute:

```powershell
.\ucc.exe compress BWControlSupportV1.u
```

This generates the following file:

```text
BWControlSupportV1.u.uz2
```

Copy the compressed file into the HTTP redirect directory alongside
the existing compressed UT2004 packages.

Example:

```text
Redirect/
├── BallisticV25.u.uz2
├── BCoreV25.u.uz2
└── BWControlSupportV1.u.uz2
```

The `.ucl` file does not need to be compressed or distributed through
the HTTP redirect.

### 4. Activate the Mutator

The mutator can be activated through WebAdmin or the dedicated server's
command-line parameters.

#### WebAdmin

Locate the following mutator in the available mutators list:

**Ballistic Weapons Control Support**

Add it to the selected mutators alongside Ballistic Weapons.

#### Command Line

Append the following class to the server's existing mutator list:

```text
BWControlSupportV1.BWControlMutator
```

Example:

```powershell
.\ucc.exe server "DM-Rankin?game=XGame.xDeathMatch?Mutator=BallisticV25.Mut_Ballistic,BWControlSupportV1.BWControlMutator" -log=Server.log
```

### 5. Restart the Server

Completely restart the dedicated server to apply the updated
ServerPackages configuration.

## Client Instructions

No manual installation is required.

1. Connect to a server running Ballistic Weapons Control Support.
2. Allow UT2004 to download the required packages.
3. Navigate to **Settings > Input > Configure Controls**.
4. Locate the **Ballistic Weapons** section.
5. Assign the desired keybindings.
6. Return to the game.

Player-assigned keybindings are saved in the client's `User.ini`
and persist between connections.

Upon disconnecting normally, the original UT2004 controls menu
is restored.

## Technical Implementation

The package consists of three UnrealScript classes.

| Class | Description |
| --- | --- |
| `BWControlMutator` | Initializes the client-side interaction through actor replication. |
| `BWControlInteraction` | Manages temporary controls menu substitution and restoration. |
| `BWControlBinder` | Extends the native controls menu and dynamically registers Ballistic Weapons keybindings. |

### Execution Lifecycle

```text
Dedicated Server
        |
        v
Client Package Download
        |
        v
BWControlMutator
        |
        v
BWControlInteraction
        |
        v
BWControlBinder
        |
        v
Native UT2004 Controls Menu
```

### Client Storage

The downloaded package is stored in the client's standard UT2004
`Cache` directory as a GUID-based `.uxx` file.

The corresponding package name is registered in `Cache/cache.ini`.

If the package is purged from the cache, it will be downloaded again
upon reconnecting to the server.

Player-assigned keybindings are stored separately in `System/User.ini`
and are not removed when the package cache is purged.

## Troubleshooting

If the Ballistic Weapons controls do not appear, verify the following:

- [ ] `BWControlSupportV1.u` exists in the server's System directory.
- [ ] `ServerPackages=BWControlSupportV1` is configured.
- [ ] The mutator is selected and active.
- [ ] Ballistic Weapons 2.5 is installed and functioning.
- [ ] Client package downloads are enabled.
- [ ] The HTTP redirect package matches the server package.
- [ ] The dedicated server has been restarted.

### Diagnostic Logging

The mutator writes diagnostic messages to the client's `UT2004.log`.

Use the following PowerShell command to retrieve relevant entries:

```powershell
Select-String -Path ".\UT2004.log" -Pattern "BWControlSupport"
```

Expected output:

```text
BWControlSupport: Original menu: GUI2K4.ControlBinder
BWControlSupport: Custom controls menu activated.
BWControlSupport: Client interaction initialized.
BWControlSupport: Ballistic Weapons controls registered.
BWControlSupport: Original controls menu restored.
```

> **Note:** UT2004 may buffer log output. If diagnostic messages
> do not appear immediately, exit the game normally and inspect
> the log again.

### Verify Client Package Download

From the client's System directory:

```powershell
Select-String -Path "..\Cache\cache.ini" -Pattern "BWControlSupport"
```

### Verify Saved Keybindings

```powershell
Select-String -Path ".\User.ini" `
    -Pattern "Reload|WeaponSpecial|ScopeView|SwitchWeaponMode"
```

## Uninstallation

1. Stop the dedicated server.
2. Remove Ballistic Weapons Control Support from the active mutator list.
3. Remove `ServerPackages=BWControlSupportV1` from the server configuration.
4. Remove `BWControlSupportV1.u` from the System directory.
5. Remove `BWControlSupportV1.ucl` from the System directory.
6. Remove `BWControlSupportV1.u.uz2` from the HTTP redirect directory.
7. Restart the dedicated server.

Previously assigned client keybindings will remain in `User.ini`.

## Release Notes

### V1.0 — Initial Release

- Implemented automatic Ballistic Weapons control registration.
- Implemented replicated client-side interaction initialization.
- Implemented temporary native controls menu substitution.
- Implemented automatic controls menu restoration.
- Implemented duplicate interaction prevention.
- Implemented diagnostic logging.
- Verified server-to-client package distribution.
- Verified operation without Ballistic.int.
- Verified repeated initialization and cleanup.
- Verified configuration restoration.
- Verified keybinding persistence across connections.
- Successfully compiled with zero errors and zero warnings.

## Validation

| Test | Status |
| --- | --- |
| UnrealScript compilation | Passed |
| WebAdmin integration | Passed |
| Automatic package distribution | Passed |
| Client-side actor replication | Passed |
| Automatic interaction initialization | Passed |
| Native controls menu integration | Passed |
| Operation without Ballistic.int | Passed |
| Disconnect cleanup | Passed |
| Original configuration restoration | Passed |
| Repeated initialization and cleanup | Passed |
| Keybinding configuration | Passed |
| Keybinding persistence | Passed |
| Reconnection | Passed |
| Duplicate control entry verification | Pending |
| Completely untouched client | Pending |

## Known Limitations

- Designed and tested specifically for Ballistic Weapons 2.5.
- Compatibility with other mods that replace the native controls
  menu has not been verified.
- Abnormal disconnection and crash recovery have not been fully tested.
- Independent validation on a completely untouched UT2004 client
  remains pending.

## Versioning

The V1 package should remain unchanged following distribution.

Future modifications should use a new package name, such as
`BWControlSupportV2`, to prevent package mismatch errors with
existing client caches.

## Credits

Ballistic Weapons was originally developed by RuneStorm.

Ballistic Weapons Control Support is an independent compatibility
mutator intended to improve the multiplayer installation and
configuration experience.

This is not an official RuneStorm release.
