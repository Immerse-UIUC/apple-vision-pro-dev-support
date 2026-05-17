# Security Policy

This project includes setup guidance and helper scripts that may touch sensitive development concepts such as Apple IDs, signing identities, provisioning profiles, device pairing, and local network trust.

## Reporting

Report security issues privately to the repository maintainers. Do not open public issues that include secrets, Apple ID details, provisioning profiles, signing certificates, device identifiers, or private network information.

## Script Safety

Repository scripts must:

- explain what they check,
- support `--help`,
- avoid collecting secrets,
- avoid silently modifying account, signing, keychain, device trust, or network state,
- print suggested commands instead of executing privileged setup automatically.

