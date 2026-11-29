
# Ghost Spectre Tweaks Toolkit

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![Platform](https://img.shields.io/badge/platform-Windows%2011-0078D6)
![Ghost Spectre](https://img.shields.io/badge/Ghost%20Spectre-Supported-purple)
![License](https://img.shields.io/badge/license-MIT-green)
![Dependencies](https://img.shields.io/badge/dependencies-none-brightgreen)
![Language](https://img.shields.io/badge/language-Batch%20%2F%20PowerShell-yellow)
![Status](https://img.shields.io/badge/status-active%20development-orange)
![Testing](https://img.shields.io/badge/testing-initial%20manual%20tests-blue)

A lightweight, menu-driven Windows customization, maintenance
and diagnostic toolkit designed primarily for Ghost Spectre
Windows installations.

The toolkit also supports standard Windows 11 installations,
subject to Windows build and edition compatibility.

No third-party applications, external libraries or additional
PowerShell modules are required.

---

## Overview

Ghost Spectre already removes or disables many unnecessary
Windows components. However, some Windows behaviors, background
processes, application protocols and usability issues may remain.

This project focuses on:

- Windows usability improvements
- Reduced unwanted background activity
- Gaming-related Windows configuration
- Application compatibility diagnostics
- System maintenance
- Registry backup and rollback
- Hardware and driver diagnostics
- Easier access to Windows management tools

The toolkit does not promise unrealistic FPS improvements,
lower input latency or guaranteed performance gains.

---

## Features

| ID | Feature | Description |
|---|---|---|
| 01 | Game Bar Tweaks | Disables Game Bar and Game DVR capture settings |
| 02 | Mouse Acceleration | Disables Windows pointer acceleration |
| 03 | Menu Delay | Reduces menu opening delay to 100 ms |
| 04 | Startup Delay | Disables Explorer startup application delay |
| 05 | Classic Context Menu | Restores the legacy Windows context menu where supported |
| 06 | Windows Search | Disables Bing search suggestions where supported |
| 07 | Suggested Applications | Disables several promotional content settings |
| 08 | Folder Discovery | Disables automatic folder type discovery |
| 09 | Driver Updates | Excludes driver delivery from Windows quality updates |
| 10 | Edge Background Activity | Disables Edge Startup Boost and background mode |
| 11 | Transparency | Disables Windows transparency effects |
| 12 | Hibernation | Disables hibernation and Fast Startup |
| 13 | SSD TRIM | Displays TRIM notification status |
| 14 | System Diagnostics | Generates a detailed system report |
| 15 | System Integrity | Checks Windows integrity without automatic repairs |
| 16 | Temporary Files | Removes selected old temporary files |
| 17 | Protocol Diagnostics | Checks application protocol registrations |
| 18 | Management Tools | Provides shortcuts to Windows administration tools |
| 19 | Restore Point | Attempts to create a Windows restore point |
| 20 | Recommended Preset | Applies selected general usability tweaks |
| 21 | Registry Rollback | Restores previously recorded registry values |
| 22 | Enable Hibernation | Enables Windows hibernation |
| 23 | Restart Explorer | Restarts Windows Explorer |
| 24 | Restart Windows | Restarts the operating system |

---

## Requirements

- Windows 11
- Administrator privileges
- Windows Command Prompt
- Windows PowerShell 5.1 or compatible built-in PowerShell
- A writable toolkit directory

Some features may also work on Windows 10.

Compatibility with every Ghost Spectre release, Windows build
and customized Windows installation is not guaranteed.

### Target installations

- Ghost Spectre Windows 11 Compact
- Ghost Spectre Windows 11 Superlite
- Ghost Spectre Windows 11 Superlite SE
- Standard Windows 11 Home
- Standard Windows 11 Pro

These are target platforms, not a list of verified test results.

---

## Installation

1. Download or clone this repository.
2. Extract the files into a writable directory.
3. Run `GhostSpectre-Tweaks.bat`.
4. Accept the administrator privilege request.
5. Select the desired operation from the menu.

No conventional installation is required.

The script does not download external software.

Run the toolkit from your normal administrator account.
Using a different administrator account may apply HKCU
settings to the wrong Windows user.

---

## Repository Structure

    GhostSpectre-Tweaks-Toolkit/
    ├── GhostSpectre-Tweaks.bat
    ├── README.md
    ├── LICENSE
    ├── .gitignore
    ├── backups/
    │   ├── restore-tweaks.bat
    │   └── restore-tweaks.previous.bat
    └── reports/
        └── SystemReport.txt

The backups and reports directories are generated automatically.

---

## Detailed Tweaks

### 01. Xbox Game Bar and Game DVR

Disables the following registry settings:

| Registry value | Value |
|---|---|
| AppCaptureEnabled | 0 |
| GameDVR_Enabled | 0 |
| AllowGameDVR | 0 |
| UseNexusForGameBarEnabled | 0 |

Potential benefits:

- Prevents unwanted Windows game recording.
- Disables several Game DVR capture settings.
- Disables controller-triggered Game Bar activation.
- May reduce missing ms-gamingoverlay prompts.

This tweak does not reinstall Xbox Game Bar.

It also does not create a fake protocol handler or redirect
gaming protocols to unrelated applications.

Applications that explicitly request a missing protocol may
still display an application selection prompt.

NVIDIA Overlay and Steam Overlay are not intentionally
modified by this tweak.

### 02. Mouse Acceleration

Registry location:

    HKCU\Control Panel\Mouse

Modified values:

    MouseSpeed      = 0
    MouseThreshold1 = 0
    MouseThreshold2 = 0

Disables Windows Enhance Pointer Precision behavior.

Useful for users who prefer consistent pointer movement.

This does not modify:

- Mouse DPI
- USB polling rate
- Sensor firmware
- Mouse debounce
- Raw Input behavior

Games using Raw Input generally bypass Windows pointer
acceleration.

### 03. Menu Opening Delay

Registry location:

    HKCU\Control Panel\Desktop

Value:

    MenuShowDelay = 100

Reduces the delay before certain Windows menus open.

This is a usability tweak, not a system performance boost.

### 04. Startup Application Delay

Registry location:

    HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Serialize

Value:

    StartupDelayInMSec = 0

Disables Explorer's startup application delay where supported.

Applications may become available sooner after signing in,
but launching multiple applications simultaneously may
temporarily increase CPU and storage activity.

### 05. Classic Context Menu

Registry location:

    HKCU\Software\Classes\CLSID\
    {86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32

Creates an empty default registry value.

Restores the classic Windows context menu on compatible
Windows 11 builds.

The tweak is skipped if the parent CLSID already exists,
to avoid overwriting an existing configuration.

This is an undocumented shell customization and may stop
working after Windows updates.

Restart Explorer or sign out after applying.

### 06. Disable Bing Search Suggestions

Registry location:

    HKCU\Software\Policies\Microsoft\Windows\Explorer

Value:

    DisableSearchBoxSuggestions = 1

Disables supported online search suggestions in Windows Search.

Local search functionality is not intentionally disabled.

Behavior depends on the Windows build and policy support.

### 07. Suggested Applications

Registry location:

    HKCU\Software\Microsoft\Windows\
    CurrentVersion\ContentDeliveryManager

Modified values:

    SilentInstalledAppsEnabled          = 0
    SystemPaneSuggestionsEnabled        = 0
    SoftLandingEnabled                  = 0
    SubscribedContent-338388Enabled     = 0
    SubscribedContent-338389Enabled     = 0
    SubscribedContent-353694Enabled     = 0
    SubscribedContent-353696Enabled     = 0

Targets various Windows recommendation, promotional content
and suggested application settings.

Does not uninstall existing applications.

Some registry values may be ignored by newer Windows builds.

### 08. Automatic Folder Discovery

Registry location:

    HKCU\Software\Classes\Local Settings\Software\
    Microsoft\Windows\Shell\Bags\AllFolders\Shell

Value:

    FolderType = NotSpecified

Prevents supported Explorer behavior from automatically
selecting folder templates based on folder contents.

Potentially useful for:

- Large Downloads folders
- Mixed file collections
- Mechanical hard drives
- Folders containing many media files

Existing cached folder views may remain unchanged.

Performance improvements are not guaranteed.

### 09. Windows Update Driver Delivery

Registry location:

    HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate

Value:

    ExcludeWUDriversInQualityUpdate = 1

Excludes driver delivery through supported Windows Update
quality update mechanisms.

Does not intentionally disable:

- Windows security updates
- Windows cumulative updates
- Manual driver installation

Recommended only for users who maintain their own drivers.

Manufacturer-provided graphics and chipset drivers are
preferred over generic automatic driver updater packages.

This setting does not block every possible driver installation
mechanism.

### 10. Microsoft Edge Background Activity

Registry location:

    HKLM\SOFTWARE\Policies\Microsoft\Edge

Modified values:

    StartupBoostEnabled   = 0
    BackgroundModeEnabled = 0

Disables Microsoft Edge Startup Boost and its supported
background application mode.

Does not remove:

- Microsoft Edge
- Microsoft Edge WebView2 Runtime
- Edge browser updates
- Edge security updates

Applications requiring WebView2 are not intentionally affected.

### 11. Transparency Effects

Registry location:

    HKCU\Software\Microsoft\Windows\
    CurrentVersion\Themes\Personalize

Value:

    EnableTransparency = 0

Disables supported Windows transparency effects.

This is primarily a visual preference.

### 12. Windows Hibernation

Command:

    powercfg -h off

Disables Windows hibernation and removes the hibernation file
where supported.

Potential benefit:

- Recovers disk space used by hiberfil.sys.

Side effects:

- Hibernate becomes unavailable.
- Fast Startup becomes unavailable.
- Hybrid sleep support may become unavailable.

Not included in the recommended preset.

To enable hibernation again:

    powercfg -h on

### 13. SSD TRIM Status

Command:

    fsutil behavior query DisableDeleteNotify

Results:

| Result | Meaning |
|---|---|
| 0 | TRIM notifications enabled |
| 1 | TRIM notifications disabled |

This operation is read-only.

A value of 0 indicates that Windows TRIM notifications
are enabled. It does not independently verify that every
storage device successfully processes TRIM commands.

### 14. System Diagnostic Report

Generates:

    reports/SystemReport.txt

The report contains:

- Windows version and hardware information
- Running processes
- Active services
- Installed third-party driver packages
- Startup registry entries
- Startup folders
- Scheduled tasks
- Network connections
- Active power plan
- Supported sleep modes
- Storage health information
- TRIM notification status
- Recent system errors
- Recent application errors
- Windows optional features
- Installed AppX packages
- Selected application protocol registrations

No diagnostic information is uploaded automatically.

The report is saved locally.

WARNING: Review diagnostic reports before sharing them.
They may contain computer names, usernames, local network
addresses, application paths and other private information.

The diagnostic report collects information; it does not
automatically identify every process or driver as safe,
unsafe, necessary or unnecessary.

### 15. Windows System Integrity

Commands:

    DISM /Online /Cleanup-Image /CheckHealth
    DISM /Online /Cleanup-Image /ScanHealth
    sfc /verifyonly

Checks Windows component store and protected system file
integrity without automatically repairing them.

Ghost Spectre intentionally modifies Windows components,
so integrity checks may report expected modifications.

The toolkit does not automatically run:

    DISM /Online /Cleanup-Image /RestoreHealth
    sfc /scannow

Automatic repairs could conflict with a modified Windows
installation or restore intentionally removed components.

### 16. Temporary File Cleanup

Removes files directly inside the current user's TEMP
directory if they have not been modified within seven days.

The operation:

- Does not recursively delete subdirectories.
- Does not clear Prefetch.
- Does not clear browser profiles.
- Does not clear shader caches.
- Does not delete Windows Update components.

Files currently in use may be skipped.

Deleted temporary files cannot be recovered through the
registry rollback feature.

### 17. Application Protocol Diagnostics

Checks registry registrations for:

    ms-gamingoverlay
    ms-gamebar
    ms-gamebarservices
    microsoft-edge

Also checks common installation paths for:

- Microsoft Edge
- Microsoft Edge WebView2 Runtime

Useful for diagnosing missing application errors on
stripped-down Windows installations.

Protocol registration does not guarantee that a functional
application handler is installed.

Microsoft Edge:

https://www.microsoft.com/edge/download

Microsoft Edge WebView2:

https://developer.microsoft.com/microsoft-edge/webview2/

### 18. Windows Management Tools

Provides convenient access to:

| Tool | Command |
|---|---|
| Reliability Monitor | perfmon /rel |
| Resource Monitor | resmon |
| Event Viewer | eventvwr.msc |
| Services | services.msc |
| Device Manager | devmgmt.msc |
| Task Scheduler | taskschd.msc |
| Advanced System Properties | SystemPropertiesAdvanced |
| Windows Features | optionalfeatures |
| Installed Applications | shell:AppsFolder |
| Disk Management | diskmgmt.msc |
| Startup Folder | shell:startup |
| Performance Options | SystemPropertiesPerformance |

Some utilities may be unavailable on stripped-down
Windows installations.

---

## Recommended Preset

Option 20 applies the following:

- Disable Windows mouse acceleration
- Reduce Windows menu delay
- Disable Bing search suggestions
- Disable suggested applications
- Disable Edge background activity

The recommended preset does not modify:

- Xbox Game Bar
- Windows Update driver delivery
- Hibernation
- Automatic folder discovery
- Windows transparency
- Classic context menu

These settings remain individually selectable.

Review the preset before applying if you rely on
Windows pointer acceleration or web search suggestions.

---

## Backup and Rollback

Before changing a supported registry value, the toolkit
attempts to record its original state.

Existing registry values are recorded in:

    backups/restore-tweaks.bat

If a value did not exist before applying a tweak, the
rollback script attempts to remove that value.

Repeated applications of the same tweak preserve the
initial recorded value.

### Restoring Settings

1. Open GhostSpectre-Tweaks.bat.
2. Select option 21.
3. Confirm the rollback operation.
4. Review command output for failures.
5. Restart Windows.

### Rollback Limitations

Registry rollback is not a full system backup.

It does not restore:

- Deleted temporary files
- Previous hibernation file size
- Previous Fast Startup preferences
- Removed Windows components
- Changes made by unrelated applications
- All registry types or complex registry strings

The rollback implementation targets the simple DWORD
and string values used by this toolkit.

Registry keys created during tweaks may remain empty
after their values are removed.

Only archive the rollback file after confirming that
the restoration completed successfully.

A complete system backup is strongly recommended.

---

## System Restore

Option 19 attempts to create a restore point.

This requires:

- Windows System Protection
- Available restore point services
- Sufficient disk space

Ghost Spectre may disable or remove components required
for System Restore.

Windows may also limit restore point creation frequency.

A restore point is not guaranteed to be created.

---

## What This Toolkit Does NOT Do

This toolkit deliberately avoids aggressive and unverified
performance optimization techniques.

It does not:

- Force HPET changes
- Modify Windows timer resolution
- Disable Dynamic Tick
- Disable CPU security mitigations
- Disable Windows Defender
- Disable Windows Firewall
- Remove Windows Update
- Disable UAC
- Disable CPU core parking
- Force Ultimate Performance power plans
- Disable virtual memory
- Clear RAM standby lists
- Modify GPU voltage
- Modify CPU voltage
- Modify BIOS settings
- Install or uninstall device drivers
- Remove Microsoft Edge
- Remove WebView2
- Automatically disable arbitrary Windows services
- Download and execute remote scripts
- Upload diagnostic information

These exclusions are intentional.

System stability and maintainability are more important
than unverified performance claims.

---

## Performance Expectations

Most tweaks in this project focus on usability,
configuration and background activity.

Results vary depending on:

- Hardware configuration
- Windows version
- Ghost Spectre edition
- Installed drivers
- Existing system configuration
- Running applications

This project does not guarantee:

- Higher average FPS
- Improved 1% low FPS
- Lower network latency
- Lower mouse input latency
- Faster boot times
- Reduced memory usage

Use controlled before-and-after benchmarks when evaluating
performance-related changes.

---

## Security and Privacy

The toolkit uses built-in Windows commands.

It does not include:

- Analytics
- Telemetry
- Automatic downloads
- External dependencies
- Online activation
- Remote execution services

Diagnostic reports and registry backups remain local.

Do not commit generated reports or rollback files to a
public GitHub repository.

Always inspect scripts before running them with
administrator privileges.

---

## Compatibility Notice

Ghost Spectre is an unofficial modified Windows distribution.

This project is independent and is not affiliated with:

- Microsoft
- Ghost Spectre
- NVIDIA
- AMD

Features removed from customized Windows installations
cannot always be restored through registry changes.

Some tweaks may have no effect on specific Windows builds.

The current release is experimental and requires
real-world testing.

---


## Roadmap

The project will gradually evolve from a simple Windows tweak
utility into a comprehensive system configuration, diagnostics
and maintenance toolkit.

### Version 1.1 - Configuration and Control

| Planned Feature | Priority | Status |
|---|---|---|
| Real-time ON/OFF status indicators for each tweak | Very High | Planned |
| Individual rollback for every supported tweak | Very High | Planned |
| Automatic Ghost Spectre edition detection | High | Planned |
| Windows build and edition detection | High | Planned |
| Missing Windows component detection | High | Planned |
| Improved registry backup validation | High | Planned |
| Improved error handling and reporting | High | Planned |
| Turkish and English language selection | Medium | Planned |

### Version 1.2 - Advanced System Diagnostics

| Planned Feature | Priority | Status |
|---|---|---|
| Unnecessary and potentially unused service reporting | High | Planned |
| Outdated Driver Store package analysis | High | Planned |
| NVIDIA driver leftover detection | High | Planned |
| AMD driver leftover detection | High | Planned |
| Missing application protocol detection improvements | High | Planned |
| Microsoft Edge and WebView2 installation validation | Medium | Planned |
| USB device power management diagnostics | Medium | Planned |
| Background process analysis | Medium | Planned |
| Scheduled task analysis | Medium | Planned |
| Startup application analysis | Medium | Planned |
| Before-and-after system diagnostic comparison | Medium | Planned |

### Version 1.3 - Configuration Profiles

- [ ] Gaming profile
- [ ] Desktop profile
- [ ] Minimal background activity profile
- [ ] Custom user-defined profiles
- [ ] Configuration import and export
- [ ] Windows update compatibility checks
- [ ] Detection of tweaks reverted by Windows updates
- [ ] Improved application compatibility diagnostics

### Version 2.0 - Next Generation Toolkit

- [ ] Modular architecture
- [ ] JSON-based configuration
- [ ] PowerShell-based backend
- [ ] Graphical user interface
- [ ] Advanced system configuration dashboard
- [ ] Interactive diagnostic recommendations
- [ ] Individual feature backup and restoration
- [ ] Detailed operation logging

### Development Principles

Future development will prioritize:

- System stability
- Transparency
- User control
- Reversible configuration changes
- Minimal external dependencies
- Compatibility with modified Windows installations
- Preservation of essential Windows functionality

Diagnostic features will report potentially unnecessary
components before offering any removal or modification options.

No driver, service or system component will be classified
as unnecessary solely because it is old, inactive or unused
during a single diagnostic session.

All roadmap features are subject to change.

Planned features are not included in the current release
unless explicitly stated in the changelog.

---

## Contributing

Contributions are welcome.

When submitting an issue, include:

- Windows version and build
- Ghost Spectre edition, if applicable
- Toolkit version
- Selected tweak
- Expected behavior
- Actual behavior
- Relevant error messages

Remove personal information before uploading logs.

Pull requests should:

1. Explain what the change does.
2. Document potential side effects.
3. Include rollback support where applicable.
4. Avoid external dependencies when possible.
5. Avoid unverified performance claims.
6. Preserve Windows security functionality.

---

## Changelog

### v1.0.0 - Initial Experimental Release

- Interactive CMD menu
- 24 selectable operations
- Registry tweak helper
- Registry rollback generation
- Game Bar configuration
- Windows usability tweaks
- Microsoft Edge configuration
- SSD TRIM diagnostics
- System diagnostic reports
- Windows integrity verification
- Application protocol diagnostics
- Windows management shortcuts
- Recommended tweak preset

---

## License

Released under the MIT License.

See the LICENSE file for details.

---

## User Responsibility and Backup Policy

This toolkit provides direct access to Windows configuration,
registry modifications and system maintenance operations.

By using this software, users acknowledge that they are
responsible for understanding the changes they apply.

### Backup Responsibility

Users are strongly advised to:

- Create a complete system backup before applying tweaks.
- Create a Windows restore point where available.
- Back up important files and personal data.
- Review each tweak before applying it.
- Verify compatibility with their Windows installation.

The built-in registry rollback mechanism is provided as
a convenience feature.

It is not a replacement for a complete system backup,
disk image or independent recovery solution.

Backup creation, verification, storage and recovery remain
the responsibility of the user.

### Assumption of Risk

Windows configuration changes may produce different results
depending on:

- Windows version and build
- Ghost Spectre edition
- Hardware configuration
- Installed applications
- Device drivers
- Existing registry settings
- Previously applied system modifications

Users voluntarily apply all modifications at their own risk.

### Disclaimer

This software is provided "AS IS", without warranty of
any kind, express or implied.

To the extent permitted by applicable law, the developer
and contributors shall not be held responsible for:

- Operating system instability
- System startup failures
- Application compatibility issues
- Hardware or driver conflicts
- Performance degradation
- Loss of functionality
- Data loss
- Failed registry restoration
- Failed system recovery
- Direct or indirect damages resulting from software use

Users should not apply modifications they do not understand.

The toolkit is an independent project and is not affiliated
with Microsoft or the Ghost Spectre development team.

Use this software at your own risk.
---

If you find this project useful, consider starring
the repository on GitHub.
