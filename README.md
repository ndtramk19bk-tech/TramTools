# TramTools for pyRevit

Binary-only pyRevit extension for TramTools 2.0.1 on Revit 2022, 2023, 2024, 2025, 2026, 2027. The combined repository
contains a separate DLL for each declared Revit host version.

All tools are unrestricted. TramTools requires no account, email address,
Free/Premium plan, subscription, or usage limit.

## Install

1. Open **pyRevit > Extensions**.
2. Select **TramTools** and click **Install**.
3. Enable TramTools if needed, then reload pyRevit or restart Revit.

Do not install the native TramTools `.addin` package at the same time.

pyRevit selects the command bundle and DLL that exactly match the running Revit version.

TramTools uses anonymous, best-effort telemetry only to guide tool development.
It does not collect names, email addresses, computer names, model names, or file
paths, and telemetry never controls tool access. See [TELEMETRY.md](TELEMETRY.md).

The Extension Manager entry becomes available after the TramTools registry pull request is accepted by pyRevit. Until then, advanced users can use **Add and install** with `https://github.com/ndtramk19bk-tech/TramTools.git`.

If Windows marks files as downloaded from the Internet, an administrator may need to unblock or approve the ZIP/DLL files. This package does not bypass AppLocker, antivirus, code-signing, or company allow-list policies.

Copyright 2026 © Nguyen Duc Tram. All rights reserved.

## License

TramTools is free to use without account registration or usage limits, but it
is not open-source software. See [LICENSE.txt](LICENSE.txt) for the binary
freeware terms and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for bundled
third-party components.
