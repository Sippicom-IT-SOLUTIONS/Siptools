# Siptools Changelog

All notable changes to the SIPPICOM Cloud Suite are recorded here. Entries from
2026-08-21 onward are generated automatically by `Build-And-Deploy.ps1` in the
private source repo; everything before that was reconstructed from this
repo's commit history when the changelog was introduced.

## 2026-08-21: Source split, repo rename, deploy pipeline

- Split the local tool-source workspace out into its own private repository,
  `Sippicom-IT-SOLUTIONS/Siptools-Raw`, so `.cs` source can no longer end up
  in this public repo. Added a `.gitignore` entry here to enforce it.
- Reorganized the private source workspace: removed unrelated side projects
  and a redundant nested clone of this repo, and renamed each tool's source
  folder to match its current public name (RootOfTrust, PingMeMaybe,
  CtrlAltPass, PaperJamZero, TurnKey).
- Renamed this repository on GitHub from `Sippicom-IT-SOLUTIONS/tools` to
  `Sippicom-IT-SOLUTIONS/Siptools`; updated every `irm | iex` one-liner,
  README badge, and script reference to match.
- Replaced the old ad-hoc local build script with a full build pipeline:
  change detection, a sensitive-file guard, per-tool versioning, automatic
  changelog generation, build-only-what-changed compilation, PowerShell
  syntax validation, and tagged pushes to both repos. This closed a gap
  where CtrlAltPass, PaperJamZero, TurnKeyPC, and TurnKeyFast had source
  checked in but no active build step.

## 2026-08-19: Org migration, tool rebrand, PingMeMaybe

- Migrated the repository to the Sippicom-IT-SOLUTIONS GitHub organization
  and updated all cloud endpoints; redid the SIPPICOM logo with proper
  rotational symmetry and TrueColor.
- Added the CI workflow (`verify-and-release.yml`) that validates PowerShell
  syntax and confirms all expected binaries are present.
- Removed internal AI-agent customization files (`AGENTS.md`,
  `.agents/skills/...`) that had briefly been committed to the public repo.
- Rebranded the whole suite to its current public tool names: `CertRDP` →
  **RootOfTrust**, `AutoDeploy`/`AutoDeployFast` → **TurnKeyPC**/**TurnKeyFast**,
  `PrinterFix` → **PaperJamZero**, `ctrlaltpass` → **CtrlAltPass**.
- Added **PingMeMaybe**, a new network diagnostics / port scanner / SSL
  certificate inspector tool, along with a short-lived **SubnetZero** tool
  that was later retired and dropped from the suite.
- Numerous incremental binary rebuilds of PingMeMaybe and RootOfTrust as the
  tool was refined (including column-header sorting for the scan results
  table). Note: the repeated commit message on many of these ("Refactor
  PingMeMaybe with clean column-header sorting & sanitize repository") was a
  hardcoded default in the local deploy script, not a per-commit description
  of what actually changed. The new pipeline generates accurate messages.

## 2026-08-14: Initial public release

- Initial commit of the SIPPICOM Cloud Tools suite: RootOfTrust (as
  `CertRDP`), TurnKeyPC/TurnKeyFast (as `AutoDeploy`/`AutoDeployFast`),
  CtrlAltPass, and PaperJamZero (as `PrinterFix`), each with a standalone
  binary and an `irm | iex` launcher script.
- Removed the one-off internal upload/publish helper scripts
  (`GitHubUploader.cs`, `GitPush.ps1`, `Publish.ps1`, `PushAll.ps1`, etc.)
  once the live GitHub-hosted `irm | iex` execution model was in place.
- Reworked every launcher script and `main.ps1` for reliable one-liner
  execution: removed `param()` blocks (which broke piped `iex` execution)
  and re-encoded every script as UTF-8 without a BOM.
- Added and iteratively refined the SIPPICOM ASCII/block-character logo
  banner in `main.ps1`: typography, centering, Floyd-Steinberg dithering,
  TrueColor orange, and codepage-safe rendering.
- Fixed a raw string formatting bug in CtrlAltPass and updated the README
  with live GitHub URLs.

## 2026-08-21 13:52:55: Security & correctness fixes across all 5 tools

- **RootOfTrust** v1.0.1: Hardened certificate/RDP-signing commands against
  malformed input, fixed leftover trust-store entries not being fully
  cleaned up when a certificate is deleted, and fixed a bug where signing
  could reuse the wrong certificate for a similarly-named host.
- **PaperJamZero** v1.0.1: Hardened printer add/remove commands against
  malformed input, fixed the delete-printer action always reporting success
  even when it failed, and the app no longer keeps running fully unelevated
  if administrator rights are declined.
- **PingMeMaybe** v1.0.1: Fixed a bug where scanning up to `255.255.255.255`
  could freeze the app, fixed a crash when tracing a route from the
  right-click menu, closed a stored-content risk in the HTML export, and
  fixed a resource leak in command execution.
- **TurnKeyPC** / **TurnKeyFast** v1.0.1: Fixed a bug where a failed
  software install (e.g. no network, package unavailable) could be logged
  as successful; hardened long-running install commands against a rare
  hang.
- **CtrlAltPass** v1.0.1: Fixed the custom-pattern generator producing a
  stray character in grouped/quantified patterns, fixed negated character
  classes (`[^0-9]`) not working correctly, improved randomness distribution,
  and fixed a validation badge that could show "valid" incorrectly for
  case-sensitive patterns.

## 2026-08-21 14:13:23: PingMeMaybe topology map improvements

- **PingMeMaybe** v1.0.2: Traced routes to a device on a different network
  or to an internet host (e.g. `google.com`) now draw correctly through the
  gateway/firewall instead of appearing to jump straight from the switch;
  devices on a different subnet are now visually grouped separately from
  your local network. Also: connection lines no longer bunch together when
  many devices are shown, added clearer section labels and an "Internet &
  Remote Networks" filter, and fixed the category filter dropdown not
  actually filtering anything.

## 2026-08-21 14:34:48: PingMeMaybe topology map: pan, layout shapes, full hop chain

- **PingMeMaybe** v1.0.3: You can now click and drag the topology map to move
  it around (plus a "Reset View" button), instead of only scrolling
  vertically. Added a "Map Shape" selector to display the same devices as a
  Star, Bus, Line, Ring, Mesh, Fully Meshed, or Tree diagram, alongside the
  original real-routing view. Tracing a route now shows every hop the
  traffic actually took along the way (not just the final destination),
  with hostnames resolved where available.

## 2026-08-21 14:45:28: PingMeMaybe topology map fixes

- **PingMeMaybe** v1.0.4: Fixed node labels/IP text staying frozen in place
  while you dragged their boxes around. Devices on different networks are
  now grouped and labeled by their actual subnet instead of one generic
  "remote" bucket. Dragging the map around now feels like a large open
  canvas instead of being limited to roughly the window's own size.

## 2026-08-21 15:05:15: PingMeMaybe topology map: enterprise-style redesign

- **PingMeMaybe** v1.0.5: The map now lays out like a standard network
  diagram: your PC, switch, and gateway sit in a straight line (the "trunk"),
  with everything else branching off to the side instead of sitting in the
  way. Connection lines now turn at clean right angles around other devices
  instead of cutting diagonally through them. After a trace, everything not
  on the traced path fades out and the actual route glows, so the path you
  care about stands out immediately.

## 2026-08-21 15:17:41: PingMeMaybe topology map: zoom, no more overlapping labels

- **PingMeMaybe** v1.0.6: You can now zoom the topology map in and out with
  the scroll wheel (drag still pans), centered on wherever your cursor is.
  Fixed network labels overlapping each other when several different
  subnets were shown side by side. Fixed multiple devices connecting to the
  switch/gateway from the same spot looking like a single line instead of
  one line per device.

## 2026-08-21 15:56:08: PingMeMaybe: multi-network map redesign

- **PingMeMaybe** v1.0.7: Every network is now drawn as its own star: your
  local devices fan out around your switch, and each other network the app
  discovers (from a scan or from a traced route) gets its own star too,
  centered on a best-effort guess at that network's gateway/firewall. The
  "Map Shape" picker is gone; this replaces it as the one correct view.
  Traced routes now show an explicit "Internet" box where traffic leaves
  your network, or flag it as a VPN tunnel if it looks like one instead.
  Also added an option to manually drag individual devices to reposition
  them on the map.

## 2026-08-21 16:10:23: PingMeMaybe: fixes from your screenshot

- **PingMeMaybe** v1.0.8: Networks now actually render as a real star (a
  full circle around the hub) instead of a lopsided fan that looked
  scattered. Fixed your local network's box not including the switch itself.
  Fixed tracing to a device inside an already-known network showing the
  path stopping at your gateway even though the device further along was
  correctly found. The glowing path now runs all the way through.

## 2026-08-21 16:22:03: PingMeMaybe: gateway placement and cleaner connectors

- **PingMeMaybe** v1.0.9: Your gateway/firewall now shows up inside your
  local network's box, where it belongs. Fixed connector lines between
  networks visually cutting through a network's own devices before reaching
  its gateway. A network's devices are now positioned entirely on the far
  side of its gateway from the connecting line, so the line only ever
  touches the gateway itself.

## 2026-08-21 16:44:06: PingMeMaybe: fixed overlapping star nodes

- **PingMeMaybe** v1.0.10: Devices in a network's star were positioned
  closer together than the boxes are wide, so they were guaranteed to
  overlap regardless of how many there were. Spaced them out properly.

## 2026-08-25 13:13:14: CtrlAltPass: bigger, German wordbook

- **CtrlAltPass** v1.0.2: The "Wordbook Dictionary Engine" password mode
  now draws from 238 German words (up from 60 English ones): nature,
  animals, sky, myth, and more, giving noticeably stronger word-based
  passwords. Spelled without umlauts so every generated password is still
  easy to type on any keyboard.

## 2026-08-25 13:43:45: PingMeMaybe: star margins and hub-stacking fix

- **PingMeMaybe** v1.0.11: Devices in a network's star could land stacked
  directly on top of the switch/gateway they orbit, and a network with a lot
  of devices could overlap the network drawn next to it. Both are fixed:
  every star now keeps a solid gap between its hub and the nearest device,
  and wide stars no longer crowd into their neighbor's space.

## 2026-08-26 11:38:12: Build pipeline: binary protection

- Every binary in this suite is now obfuscated as part of the build, to
  protect the code behind these tools from casual reverse-engineering. No
  tool's features or behavior changed.

## 2026-08-26 12:09:05: Build pipeline: obfuscation fix

- The previous build's binary protection didn't actually protect anything.
  Fixed, and the build now automatically double-checks the protection took
  effect on every binary before it can ship. No tool's features or behavior
  changed.

## 2026-09-02 08:47:07
- **RootOfTrust** v1.0.2 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PingMeMaybe** v1.0.12 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **CtrlAltPass** v1.0.3 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PaperJamZero** v1.0.2 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **TurnKey** v1.0.2 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey

## 2026-09-02 08:49:36
- **RootOfTrust** v1.0.3 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PingMeMaybe** v1.0.13 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **CtrlAltPass** v1.0.4 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PaperJamZero** v1.0.3 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **TurnKey** v1.0.3 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey

## 2026-09-02 08:56:36
- **RootOfTrust** v1.0.4 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PingMeMaybe** v1.0.14 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **CtrlAltPass** v1.0.5 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PaperJamZero** v1.0.4 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **TurnKey** v1.0.4 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey

## 2026-09-02 09:02:29
- **RootOfTrust** v1.0.5 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PingMeMaybe** v1.0.15 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **CtrlAltPass** v1.0.6 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PaperJamZero** v1.0.5 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **TurnKey** v1.0.5 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey

## 2026-09-02 09:12:11
- **RootOfTrust** v1.0.6 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PingMeMaybe** v1.0.16 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **CtrlAltPass** v1.0.7 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PaperJamZero** v1.0.6 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **TurnKey** v1.0.6 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey

## 2026-09-02 09:20:58
- **RootOfTrust** v1.0.7 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PingMeMaybe** v1.0.17 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **CtrlAltPass** v1.0.8 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PaperJamZero** v1.0.7 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **TurnKey** v1.0.7 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey

## 2026-09-02 09:53:13
- **RootOfTrust** v1.0.8 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PingMeMaybe** v1.0.18 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **CtrlAltPass** v1.0.9 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PaperJamZero** v1.0.8 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **TurnKey** v1.0.8 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey

## 2026-09-02 09:54:02
- **RootOfTrust** v1.0.9 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PingMeMaybe** v1.0.19 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **CtrlAltPass** v1.0.10 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PaperJamZero** v1.0.9 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **TurnKey** v1.0.9 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey

## 2026-09-02 09:55:57
- **RootOfTrust** v1.0.10 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PingMeMaybe** v1.0.20 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **CtrlAltPass** v1.0.11 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PaperJamZero** v1.0.10 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **TurnKey** v1.0.10 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey

## 2026-09-02 10:00:04
- **RootOfTrust** v1.0.11 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PingMeMaybe** v1.0.21 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **CtrlAltPass** v1.0.12 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PaperJamZero** v1.0.11 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **TurnKey** v1.0.11 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey

## 2026-09-02 10:33:04
- **RootOfTrust** v1.0.12 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PingMeMaybe** v1.0.22 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **CtrlAltPass** v1.0.13 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PaperJamZero** v1.0.12 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **TurnKey** v1.0.12 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey

## 2026-09-02 10:33:39
- **RootOfTrust** v1.0.13 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PingMeMaybe** v1.0.23 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **CtrlAltPass** v1.0.14 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PaperJamZero** v1.0.13 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **TurnKey** v1.0.13 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey

## 2026-09-02 11:04:04
- **RootOfTrust** v1.0.14 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PingMeMaybe** v1.0.24 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **CtrlAltPass** v1.0.15 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **PaperJamZero** v1.0.14 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey
- **TurnKey** v1.0.14 - Updated RootOfTrust, PingMeMaybe, CtrlAltPass, PaperJamZero, TurnKey

## 2026-09-02 11:04:38
- **PaperJamZero** v1.0.15 - Updated PaperJamZero

## 2026-09-02 11:10:34
- **PingMeMaybe** v1.0.25 - Updated PingMeMaybe

## 2026-09-02 13:13:28
- **CtrlAltPass** v1.0.16 - Updated CtrlAltPass

## 2026-09-02 13:17:36
- **CtrlAltPass** v1.0.17 - Updated CtrlAltPass

## 2026-09-02 15:00:10
- **CtrlAltPass** v1.0.18 - CtrlAltPass: fix Fuerst dative form (Fuerstn -> Fuersten)

## 2026-09-02 15:15:00
- Improved the build pipeline's changelog generation to show real per-file changes (line deltas, touched method names) instead of a generic "Updated <Tool>" placeholder.

## 2026-09-04 08:40:21
- **PaperJamZero** v1.0.16 - PaperJamZero: TCP/IP printer port is now just the raw IP, not IP_<ip>
  - PaperJamZero.cs (+1/-1 lines) - near: Action_AddIpPrinter

## 2026-09-04 09:03:08
- **PingMeMaybe** v1.0.26 - PingMeMaybe: fix-and-perfect pass - 21 review findings (thread-count parse, unbounded scan range, CSV/JSON injection, redirect scan-pivot, resource leaks, mask-aware subnet, DNS PTR parse, trace re-entrancy/stale-node, split-panel sizing, DNS-dialog UI-freeze, label overlaps, speedtest cancel)
  - PingMeMaybe.cs (+247/-37 lines) - near: EnableDoubleBuffering, BuildView0_NetworkInfo, LoadNetworkInformation, ExecuteRenewIpAsync, ExecuteResetStackAsync

## 2026-09-04 13:12:09
- **PingMeMaybe** v1.0.27 - PingMeMaybe: fix topology node-box overlap - spoke rings were 140px apart, less than the 190px box width, so 9+ local devices overlapped on the second ring. Ring spacing now 215px (>= box diagonal).
  - PingMeMaybe.cs (+9/-1 lines) - near: SubnetKeyOf

## 2026-09-04 13:31:00
- **PingMeMaybe** v1.0.28 - PingMeMaybe: fix trace-flow pulse direction on the This-PC spoke - it animated switch->PC (looked like the switch sending to you); This PC is the trace source so the pulse now flows PC->switch, away from you toward the destination.
  - PingMeMaybe.cs (+13/-5 lines) - near: OnPaint, DrawStarSpoke

## 2026-09-14 08:28:08
- **PingMeMaybe** v1.0.29 - PingMeMaybe: remove the SSL-/TLS-Inspektor tab entirely (limited use case, unreliable in practice). Dropped the nav item, view, build method and all SSL fields/helpers (InspectSslCertificateAsync/ExportSslCertificate); renumbered the remaining tabs (WAN/WLAN/Speedtest) from 4/5/6 to 3/4/5.
  - PingMeMaybe.cs (+16/-245 lines) - near: InitializeModernUI, GetDefaultGatewayIp, BuildView3_WanDnsBenchmark, RunDnsBenchmarkAsync, BuildView4_WifiSniffer

## 2026-09-14 08:33:53
- **PingMeMaybe** v1.0.30 - PingMeMaybe: fix Subnet-Scanner stats line overrunning the export buttons - the scan-counts summary (online hosts/firewalls/SQL/RDP/etc) grew with a full scan and covered the CSV/JSON/HTML export buttons. Moved it to its own row below the filter/export toolbar.
  - PingMeMaybe.cs (+7/-2 lines)

## 2026-09-14 08:43:56
- **PingMeMaybe** v1.0.31 - PingMeMaybe: add 'Zur verfolgten Route zuruck' button to the topology inspector - after tracing a dataflow, clicking a node overwrote the route details with that node's info and there was no way back to the traced path without re-scanning. The button restores the last trace's route listing and clears the node selection (the map's path highlight persists), no re-trace needed.
  - PingMeMaybe.cs (+30/-2 lines)

## 2026-09-14 09:01:51
- **PingMeMaybe** v1.0.32 - PingMeMaybe: make topology 'Karte exportieren' actually export the map - it previously only copied a text list to the clipboard with feedback going to a status label on another tab (looked like it did nothing). Now renders the full map (all nodes, not just the viewport) to a PNG via a Save dialog and confirms the saved path in a message box.
  - PingMeMaybe.cs (+85/-19 lines) - near: BuildView2_TopologyMap, ExportTopologyMap, OnPaint

## 2026-09-14 12:00:39
- **PingMeMaybe** v1.0.33 - PingMeMaybe: topology map now profiles ARP-discovered devices by MAC - previously a host that appeared on the map via the ARP sweep (not port-scanned) showed a bare 'Netzwerk-Host'/'vendor-Geraet' even when its MAC vendor was known. New DescribeDeviceByMac reuses the full offline OUI DB, the scan's vendor heuristics, and this session's cached online MAC lookups, so a known MAC shows what device it actually is (Raspberry Pi, Apple, UniFi, FRITZ!Box, Cisco, NAS, etc.).
  - PingMeMaybe.cs (+56/-6 lines) - near: PopulateTopologyMap, PopulateTopologyMapAsync, ResolveCategory

## 2026-09-14 12:08:17
- **TurnKey** v1.0.15 - TurnKey: fix Office install putting multiple/wrong versions on a machine - now installs exactly Microsoft 365 Apps for Enterprise (O365ProPlusRetail), German de-de, 64-bit via the Office Deployment Tool with a pinned config XML, instead of 'winget install Microsoft.Office' (consumer edition, could stack a 2nd Office) plus a broken '/configure'-with-no-XML fallback. Install/repair only (no RemoveMSI), so other Office installs are left untouched.
  - TurnKey.cs (+41/-11 lines) - near: ExecuteDeployment, Task_InstallOffice

## 2026-09-16 15:46:27
- **RootOfTrust** v1.0.15 - Icons: give PingMeMaybe its own location-pin/ping icon (was using the generic company icon) and harden the shared embedded-logo loader. New SippicomPingMeMaybe.ico (map-marker teardrop + ping ripple, multi-size 16-256) wired into the pipeline for PingMeMaybe's window+taskbar+file icon; LoadEmbeddedLogo now returns a stream-independent Bitmap copy so the header logo can't intermittently fail to paint after the source stream is disposed. Shared-file change rebuilds all 5 tools.
  - No source diff detected (rebuild only).
- **PingMeMaybe** v1.0.34 - Icons: give PingMeMaybe its own location-pin/ping icon (was using the generic company icon) and harden the shared embedded-logo loader. New SippicomPingMeMaybe.ico (map-marker teardrop + ping ripple, multi-size 16-256) wired into the pipeline for PingMeMaybe's window+taskbar+file icon; LoadEmbeddedLogo now returns a stream-independent Bitmap copy so the header logo can't intermittently fail to paint after the source stream is disposed. Shared-file change rebuilds all 5 tools.
  - No source diff detected (rebuild only).
- **CtrlAltPass** v1.0.19 - Icons: give PingMeMaybe its own location-pin/ping icon (was using the generic company icon) and harden the shared embedded-logo loader. New SippicomPingMeMaybe.ico (map-marker teardrop + ping ripple, multi-size 16-256) wired into the pipeline for PingMeMaybe's window+taskbar+file icon; LoadEmbeddedLogo now returns a stream-independent Bitmap copy so the header logo can't intermittently fail to paint after the source stream is disposed. Shared-file change rebuilds all 5 tools.
  - No source diff detected (rebuild only).
- **PaperJamZero** v1.0.17 - Icons: give PingMeMaybe its own location-pin/ping icon (was using the generic company icon) and harden the shared embedded-logo loader. New SippicomPingMeMaybe.ico (map-marker teardrop + ping ripple, multi-size 16-256) wired into the pipeline for PingMeMaybe's window+taskbar+file icon; LoadEmbeddedLogo now returns a stream-independent Bitmap copy so the header logo can't intermittently fail to paint after the source stream is disposed. Shared-file change rebuilds all 5 tools.
  - No source diff detected (rebuild only).
- **TurnKey** v1.0.16 - Icons: give PingMeMaybe its own location-pin/ping icon (was using the generic company icon) and harden the shared embedded-logo loader. New SippicomPingMeMaybe.ico (map-marker teardrop + ping ripple, multi-size 16-256) wired into the pipeline for PingMeMaybe's window+taskbar+file icon; LoadEmbeddedLogo now returns a stream-independent Bitmap copy so the header logo can't intermittently fail to paint after the source stream is disposed. Shared-file change rebuilds all 5 tools.
  - No source diff detected (rebuild only).

## 2026-09-16 15:54:26
- **RootOfTrust** v1.0.16 - Icons: fix every tool's window/taskbar icon falling back to the default WinForms icon. LoadEmbeddedIcon did s.CopyTo(ms) then new Icon(ms) WITHOUT rewinding - ms.Position was left at the end, so new Icon(stream) (which reads from the current position, unlike Image.FromStream which seeks) got zero bytes and threw, LoadEmbeddedIcon returned null, and Form.Icon=null silently reverted to the generic .NET icon. Added ms.Position=0. Fixes the title-bar/taskbar icon for all 5 tools (the exe file icons were always fine since those are baked into the PE via /win32icon).
  - No source diff detected (rebuild only).
- **PingMeMaybe** v1.0.35 - Icons: fix every tool's window/taskbar icon falling back to the default WinForms icon. LoadEmbeddedIcon did s.CopyTo(ms) then new Icon(ms) WITHOUT rewinding - ms.Position was left at the end, so new Icon(stream) (which reads from the current position, unlike Image.FromStream which seeks) got zero bytes and threw, LoadEmbeddedIcon returned null, and Form.Icon=null silently reverted to the generic .NET icon. Added ms.Position=0. Fixes the title-bar/taskbar icon for all 5 tools (the exe file icons were always fine since those are baked into the PE via /win32icon).
  - No source diff detected (rebuild only).
- **CtrlAltPass** v1.0.20 - Icons: fix every tool's window/taskbar icon falling back to the default WinForms icon. LoadEmbeddedIcon did s.CopyTo(ms) then new Icon(ms) WITHOUT rewinding - ms.Position was left at the end, so new Icon(stream) (which reads from the current position, unlike Image.FromStream which seeks) got zero bytes and threw, LoadEmbeddedIcon returned null, and Form.Icon=null silently reverted to the generic .NET icon. Added ms.Position=0. Fixes the title-bar/taskbar icon for all 5 tools (the exe file icons were always fine since those are baked into the PE via /win32icon).
  - No source diff detected (rebuild only).
- **PaperJamZero** v1.0.18 - Icons: fix every tool's window/taskbar icon falling back to the default WinForms icon. LoadEmbeddedIcon did s.CopyTo(ms) then new Icon(ms) WITHOUT rewinding - ms.Position was left at the end, so new Icon(stream) (which reads from the current position, unlike Image.FromStream which seeks) got zero bytes and threw, LoadEmbeddedIcon returned null, and Form.Icon=null silently reverted to the generic .NET icon. Added ms.Position=0. Fixes the title-bar/taskbar icon for all 5 tools (the exe file icons were always fine since those are baked into the PE via /win32icon).
  - No source diff detected (rebuild only).
- **TurnKey** v1.0.17 - Icons: fix every tool's window/taskbar icon falling back to the default WinForms icon. LoadEmbeddedIcon did s.CopyTo(ms) then new Icon(ms) WITHOUT rewinding - ms.Position was left at the end, so new Icon(stream) (which reads from the current position, unlike Image.FromStream which seeks) got zero bytes and threw, LoadEmbeddedIcon returned null, and Form.Icon=null silently reverted to the generic .NET icon. Added ms.Position=0. Fixes the title-bar/taskbar icon for all 5 tools (the exe file icons were always fine since those are baked into the PE via /win32icon).
  - No source diff detected (rebuild only).

## 2026-09-16 16:02:34
- **RootOfTrust** v1.0.17 - PingMeMaybe icon: redraw as thin orange LINE-ART outline (hollow teardrop + hollow center ring + ping signal arcs) to match the SIPPICOM brand outline style of the other tool icons, instead of the previous bold solid-filled pin.
  - No source diff detected (rebuild only).
- **PingMeMaybe** v1.0.36 - PingMeMaybe icon: redraw as thin orange LINE-ART outline (hollow teardrop + hollow center ring + ping signal arcs) to match the SIPPICOM brand outline style of the other tool icons, instead of the previous bold solid-filled pin.
  - No source diff detected (rebuild only).
- **CtrlAltPass** v1.0.21 - PingMeMaybe icon: redraw as thin orange LINE-ART outline (hollow teardrop + hollow center ring + ping signal arcs) to match the SIPPICOM brand outline style of the other tool icons, instead of the previous bold solid-filled pin.
  - No source diff detected (rebuild only).
- **PaperJamZero** v1.0.19 - PingMeMaybe icon: redraw as thin orange LINE-ART outline (hollow teardrop + hollow center ring + ping signal arcs) to match the SIPPICOM brand outline style of the other tool icons, instead of the previous bold solid-filled pin.
  - No source diff detected (rebuild only).
- **TurnKey** v1.0.18 - PingMeMaybe icon: redraw as thin orange LINE-ART outline (hollow teardrop + hollow center ring + ping signal arcs) to match the SIPPICOM brand outline style of the other tool icons, instead of the previous bold solid-filled pin.
  - No source diff detected (rebuild only).

## 2026-09-16 16:21:30
- **RootOfTrust** v1.0.18 - Redesign the other 4 tool icons in the PingMeMaybe line-art style (higher quality, smooth beziers/round strokes): RootOfTrust = shield + checkmark, CtrlAltPass = padlock, PaperJamZero = desktop printer, and AutoDeploy changed from a key to a MONITOR + install/download arrow so it clearly reads as 'deploy software to a PC'. All the tool icons now share one consistent orange outline style.
  - No source diff detected (rebuild only).
- **PingMeMaybe** v1.0.37 - Redesign the other 4 tool icons in the PingMeMaybe line-art style (higher quality, smooth beziers/round strokes): RootOfTrust = shield + checkmark, CtrlAltPass = padlock, PaperJamZero = desktop printer, and AutoDeploy changed from a key to a MONITOR + install/download arrow so it clearly reads as 'deploy software to a PC'. All the tool icons now share one consistent orange outline style.
  - No source diff detected (rebuild only).
- **CtrlAltPass** v1.0.22 - Redesign the other 4 tool icons in the PingMeMaybe line-art style (higher quality, smooth beziers/round strokes): RootOfTrust = shield + checkmark, CtrlAltPass = padlock, PaperJamZero = desktop printer, and AutoDeploy changed from a key to a MONITOR + install/download arrow so it clearly reads as 'deploy software to a PC'. All the tool icons now share one consistent orange outline style.
  - No source diff detected (rebuild only).
- **PaperJamZero** v1.0.20 - Redesign the other 4 tool icons in the PingMeMaybe line-art style (higher quality, smooth beziers/round strokes): RootOfTrust = shield + checkmark, CtrlAltPass = padlock, PaperJamZero = desktop printer, and AutoDeploy changed from a key to a MONITOR + install/download arrow so it clearly reads as 'deploy software to a PC'. All the tool icons now share one consistent orange outline style.
  - No source diff detected (rebuild only).
- **TurnKey** v1.0.19 - Redesign the other 4 tool icons in the PingMeMaybe line-art style (higher quality, smooth beziers/round strokes): RootOfTrust = shield + checkmark, CtrlAltPass = padlock, PaperJamZero = desktop printer, and AutoDeploy changed from a key to a MONITOR + install/download arrow so it clearly reads as 'deploy software to a PC'. All the tool icons now share one consistent orange outline style.
  - No source diff detected (rebuild only).

## 2026-09-16 16:35:36
- **PingMeMaybe** v1.0.38 - PingMeMaybe: add the SIPPICOM logo to the sidebar (replaces the plain SIPPICOM text with the embedded logo image), and fix auto-selection of the scanned adapter. GetLocalIp/AutoPopulateSubnet no longer just take the first Up adapter (which on machines with VirtualBox/Hyper-V/VPN could pick a virtual 192.168.56.x subnet) - they now score every adapter and pick the primary: default-gateway present (strongest), then physical Ethernet/Wi-Fi type, then non-virtual name.
  - PingMeMaybe.cs (+80/-32 lines) - near: InitializeModernUI, AutoPopulateSubnet, ExportTopologyMap, GetLocalIp

## 2026-09-16 16:48:03
- **PingMeMaybe** v1.0.39 - PingMeMaybe: fix slow startup. DiscoverEdgeAndVpnSubnets ran an Active Directory computer enumeration (up to 3000 hosts, a DNS lookup each) plus a route.exe process synchronously while building the scanner tab - blocking the window from appearing (an LDAP bind alone stalls for seconds, worse on a domain). Now startup lists only the fast local-adapter subnets; the slow AD/routing discovery runs on a background thread after the window is shown and appends its results to the dropdown when ready (full discovery still runs at actual scan time). Measured ~1000ms to ~400ms to window here, more on a domain machine.
  - PingMeMaybe.cs (+47/-3 lines) - near: GetHostCpuDescription, BuildView1_SubnetScanner, GenerateIpRange

## 2026-11-05
- Landing page, README and hub menu: text now matches what the tools actually do.
  - The one-liners download the .exe to %TEMP% and start it; the page no longer claims they run in memory and leave nothing on disk.
  - Removed claims the binaries did not back up: "signed" (they are not code-signed), "native" and "zero runtime dependencies" (they are .NET programs on the .NET Framework that ships with Windows), and the stats row.
  - PingMeMaybe no longer advertises the SSL/TLS inspector, which was removed in v1.0.29; it now lists the topology map, route tracing and exports instead.
  - CtrlAltPass is described from its changelog: random passwords, the German word mode, custom patterns, PINs.
  - TurnKeyPC and TurnKeyFast share one card; Office is listed as Microsoft 365 Apps for Enterprise, as installed since TurnKey v1.0.15.
- Landing page: a Menu button on phones (the nav links used to disappear), 44px tap targets, a <main> landmark, visible focus, a skip link, copy buttons with their own names and a visible error state, image sizes, and no motion when the system asks for reduced motion. Gray text on the tool cards now meets WCAG AA contrast.
- main.ps1: "Download All" saves to the PowerShell folder you are in and reports how many downloads failed instead of always saying all succeeded.
- Replaced the em dashes in this changelog.

## 2026-12-22
- **SipShot** v1.1.0 - New tool: records mouse actions with screenshots and saves them as a report for step-by-step guides.
  - Added to the hub menu (option 7, "Download All" is now 8), the landing page, the README and the CI check.
  - Built from its own private repository and not obfuscated.

## 2026-12-22
- **SipShot** v1.1.1 - Typed text from web editors, links and table cells no longer appears as an element name in reports.

## 2026-12-22
- **SipShot** v1.1.2 - Reports are now saved to C:\SippicomInstall\SipShot. Typed text inside table, list and tree entries no longer appears as an element name.

## 2026-12-22
- **SipShot** v1.1.3 - Unnamed elements no longer take a substitute name from a group that contains an input field.
