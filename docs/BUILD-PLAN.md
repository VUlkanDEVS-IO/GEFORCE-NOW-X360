# Build plan — GEFORCE NOW X360

This plan separates what can be built now from features that depend on a supported GeForce NOW integration path. A successful GitHub Actions build proves compilation and packaging only; it does not prove that the XEX boots on a console or that streaming works.

## Build 0 — Native XEX preview (current build)

**Target:** `0.1.0-preview`

- Compile the native XEX with the pinned XSDK toolchain.
- Generate the Aurora-ready ZIP, cover, background, icon, banner and metadata.
- Validate the XEX magic/header and confirm that both expected artifacts are uploaded.
- Keep the on-screen message explicit: no NVIDIA login and no streaming yet.

**Acceptance:** Actions succeeds; the ZIP and standalone XEX artifacts exist; package contents and XEX header pass validation.

## Build 1 — Console shell and visual interface

**Target:** `0.2.0-shell`

- Test the current XEX on a real Xbox 360 RGH/JTAG.
- Fix boot, display, frame presentation, clean exit and controller input issues found on hardware.
- Replace the technical preview screen with a polished dark interface and green accent.
- Add home navigation: **Jogar**, **Entrar**, **Controles**, **Sobre**.
- Show **DARKZZ** in the About/credits area and a discreet developer credit on the home screen.
- Show honest states such as "Login ainda não integrado" and "Streaming indisponível" where applicable. The Play action must not pretend to start a cloud session.

**Acceptance:** boots from Aurora on the real console, menu navigation works with the controller, no false online status, and the interface remains stable during a 30-minute menu test.

## Build 2 — Controls and preferences

**Target:** `0.3.0-controls`

- Create a controller test screen that shows buttons and analog movement live.
- Add configurable button mapping where supported by the XSDK input APIs.
- Add sensitivity/dead-zone options only where the hardware input API exposes reliable values.
- Add invert-axis options if the streaming input model requires them.
- Save and reload preferences from the application's own configuration file.
- Provide defaults and a reset-to-defaults action.

**Acceptance:** every supported input is detected consistently; settings survive an application restart; defaults can be restored; no controls are advertised unless tested on-console.

## Build 3 — Network and local media lab

**Target:** `0.4.0-media-lab`

- Add a diagnostic page for network availability, DNS resolution and measured latency to a permitted test endpoint.
- Verify the actual network interfaces available on the user's Xbox 360 setup; do not assume every USB Wi-Fi adapter is supported.
- Test a legally usable local H.264 sample and measure resolution, frame rate, dropped frames, CPU/memory use and playback stability.
- Test audio output and synchronization; evaluate Opus support against the available, license-compatible implementation.
- Keep these tests clearly labelled as local diagnostics, not GeForce NOW streaming.

**Acceptance:** repeatable console-side diagnostic report with measurements and known limitations. Do not proceed based on a PC-only benchmark.

## Build 4 — Account and service-integration gate

**Target:** `0.5.0-account` (conditional)

- First confirm a public, documented or expressly authorized GeForce NOW authentication and session interface that can be used by an independent Xbox 360 client.
- Only after that confirmation, implement the corresponding sign-in flow and session-state UI.
- Do not collect the NVIDIA password in a custom form, extract browser/app cookies, reuse another client's tokens, or invent private endpoints.
- Do not store reusable credentials in plain text. Select a storage design only after the supported authentication flow is known.

**Acceptance:** the user can authenticate through a verified permitted flow and the application can report signed-in/signed-out state without exposing credentials. If no permitted interface is available, this build remains blocked and the UI explains why; no fake login is shipped.

## Build 5 — Play/session integration

**Target:** `0.6.0-streaming` (conditional)

- Establish a real cloud session only through the verified permitted interface from Build 4.
- Integrate the supported transport, video and audio paths after confirming protocol and codec requirements.
- Connect the tested Xbox 360 controller mapping to the session input path.
- Add connecting, playing, reconnecting and error states, plus useful diagnostics.
- Measure end-to-end latency, frame pacing, dropped frames, audio sync and session stability on the real console.

**Acceptance:** a real GeForce NOW session launches from **Jogar**, with video, audio and controller input on the Xbox 360, without a PC relay. A local video demo or mock screen does not satisfy this criterion.

## Build 6 — Release candidate and Aurora polish

**Target:** `1.0.0-rc1`, then `1.0.0`

- Produce a reproducible GitHub Actions build and versioned Aurora ZIP.
- Include the XEX, Aurora import artwork, metadata, licenses and a short installation guide.
- Verify Aurora scanning, imported art, launch/exit, saved preferences and recovery after a failed connection.
- Publish a compatibility report, known issues and exact tested console/network configuration.

**Acceptance:** release artifacts pass CI and are tested on the target RGH/JTAG console. Claims in the README must match what was actually tested.

## Build rules

1. Keep each build small enough to identify regressions.
2. Upload the Aurora ZIP and standalone XEX for each console-facing milestone.
3. Keep the XEX toolchain pinned and record its revision.
4. Require real-console evidence before marking boot, graphics, input, decoding or streaming as complete.
5. Keep the login and streaming milestones conditional on a permitted service interface.
6. Preserve the credit **DARKZZ** in the interface and release metadata.

## Immediate next sequence

1. Finish Build 0 and inspect both artifacts.
2. Install and test that XEX on the Xbox 360.
3. Fix hardware issues before adding more features.
4. Build the polished shell and DARKZZ credits.
5. Add the controller test/configuration screen.
6. Continue the local network/media feasibility work while the service-integration gate is researched.
