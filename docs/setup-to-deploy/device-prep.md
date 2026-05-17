---
title: Device and Network Prep
status: draft
audience: "Academic developers and technically capable beginners"
applies_to: "Apple Vision Pro; Developer Mode; Xcode device pairing"
last_verified: "2026-05-06"
owner: "XR Developer Support Maintainers"
sources: "apple-xcode-devices-simulator; apple-xcode-developer-mode"
confidence: medium
known_issues: "Device pairing, local network rules, and managed-device policies need field reports."
---

# Device and Network Prep

Start with Simulator if the development goal does not require device-only capabilities. Move to physical Apple Vision Pro when the prototype needs headset hardware, real input behavior, room-scale context, performance checks, or APIs unavailable in Simulator.

## Before Pairing

- Update the Mac and Apple Vision Pro only after checking project compatibility.
- Put the Mac and headset on a network that allows local device discovery.
- Confirm the developer is allowed to use the Apple ID and developer team on that headset.
- Confirm whether the headset is personal, lab-owned, managed, or shared.
- Avoid exposing private Apple ID, device serial, or provisioning details in screenshots.

## Developer Mode

Apple requires Developer Mode for running development-signed apps on a physical device. Follow the current Apple documentation for enabling Developer Mode, then restart the device if prompted.

## Pairing and Trust

Use Xcode's Devices and Simulator workflow to pair and manage devices. If the device does not appear:

- confirm both devices are awake and unlocked,
- confirm local network access,
- retry with the headset and Mac on the same network,
- check whether institutional network rules block discovery,
- capture the exact Xcode error before changing settings.

## Shared Device Notes

For lab headsets, maintain a local usage policy:

- who may sign in,
- whether Apple IDs are personal or institutional,
- how test builds are removed,
- how screenshots/logs are scrubbed,
- how OS updates are approved.

