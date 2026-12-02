# Updating CEF in cef-project

A CEF update changes the binary distribution pins and adapts the examples,
shared code and build integration to that version. Some updates need only the
pins; compilation alone does not establish API or runtime compatibility.
Follow [contribution guidance](../CONTRIBUTING.md#code-changes) for public
contract approval and source formatting.

## Select and update the pins

1. Record the current cef-project revision and both CEF pins, then select the
   target release. Confirm that its distributions cover the required platforms
   and architectures using the distribution index referenced by
   [DownloadCEF.cmake](../cmake/DownloadCEF.cmake).
2. Update `CEF_VERSION` and, when changing channels, `CEF_CHANNEL` in
   [CMakeLists.txt](../CMakeLists.txt). Preserve the full version, including the
   CEF revision and Chromium version:
   `<cef-version>+g<cef-revision>+chromium-<chromium-version>`.
3. Regenerate [bazel/cef/version.bzl](../bazel/cef/version.bzl) from the root:

   ```sh
   python3 tools/bazel/version_updater.py --version='<full-cef-version>'
   ```

   For beta, also pass `--channel=beta`. The updater fetches `.sha256` sidecars
   for every platform in its `CEF_PLATFORMS` list, then writes the version,
   channel, URL and hashes using
   [version.bzl.in](../bazel/cef/version.bzl.in). Do not edit generated hashes
   by hand. An unavailable platform is a release-selection or compatibility
   decision to resolve, rather than a reason to silently drop its checksum.
4. Reconfigure and build following the [README](../README.md#build), preserving
   the intended generator, architecture and configuration. Verify that the
   selected distribution is the target version in both build systems. CMake
   resets its internal `CEF_ROOT` cache entry to the selected distribution;
   confirm that path and the configuration output before building. Use a
   separate build directory when changing generators or architectures.
   For Bazel, check for a local distribution override in
   [WORKSPACE](../WORKSPACE) before assuming that the generated pin is in use.

CMake downloads and extracts the distribution into `third_party/cef/` and
imports its CMake support. Its downloader verifies a new archive download
against a `.sha1` sidecar; it has no checked-in archive checksum pin. Existing
archives and extracted directories are reused. Bazel uses the checked-in
SHA-256 map for its repository download. Keep the full version and selected
channel consistent across both configurations; CMake uses `beta`, while the
Bazel updater generates the `_beta` filename suffix.

The clang-format hashes under `tools/buildtools/` are separate tool pins;
CEF updates do not change them automatically. Update them only when needed,
with consistent platform coverage and provenance. Do not replace vendored
dependencies, Bazel rules or tooling merely because CEF changed. Keep downloaded
distributions and generated build outputs untracked.

## Adapt the integration

Compare the old and target distributions' public headers, CMake and Bazel
support, sample implementations and runtime requirements. Review intervening
changes when skipping releases. Use compiler errors to find changed
declarations, then inspect related callbacks, ownership and example behavior
for changes compilation cannot detect.

| Area | What to check |
| --- | --- |
| Callbacks, methods and value types | Update declarations, overrides, callers, settings, enums and defaults in the examples and shared code against the target headers. Check thread requirements and object lifetimes. |
| Browser and process behavior | Check entrypoints, process factories, browser creation, navigation, popups, resource handling, cache paths and shutdown. Preserve macOS Helper process behavior. |
| Example features | Exercise JavaScript bindings in `message_router`, resource loading in `resource_manager`, custom schemes in `scheme_handler` and basic lifecycle in `minimal`. Keep their READMEs aligned with observable behavior. |
| CMake integration | Review downloaded CEF macros, linked libraries, sandbox support, source lists, resources and app bundle layout against the project's CMake files. |
| Bazel integration | Review CEF repository loading, platform selection, imported rules, per-platform `BUILD.bazel` targets and runtime resources. Check toolchain requirements against the target distribution. |

Keep the integration distribution-based; the normal build must not require a
Chromium source checkout. Record intentional API, build contract or behavior
changes and obtain the approval required by the contribution guide. Updating
the dependency does not itself authorize unrelated feature work.

## Build and validate

Use the existing [build workflow](../README.md#build) and
[test coverage guidance](testing.md#choose-test-coverage). For a CEF update,
the validation record must cover:

1. **CMake and Bazel builds against the target.** Configure and build all four
   examples, including shared code and platform helpers, through each build
   system. Re-run the Bazel platform updater when changing architecture and
   follow its additional instructions. Disabling examples does not validate
   their compatibility.
2. **API and callback checks.** Compare changed declarations, settings and
   numeric values against target headers and trace affected consumers.
   Exercise changed behavior with focused checks; add automated coverage for
   distinct regression gaps where useful.
3. **Example smoke tests.** Launch the examples in a native desktop session.
   Confirm browser creation, navigation, rendering, their documented features
   and orderly shutdown. Exercise affected failure paths and features such as
   popups or DevTools. Verify the loaded CEF/Chromium version using runtime
   version information, such as `chrome://version` where available, rather
   than relying solely on the configured pin.
4. **CEF reference checks.** Build and launch relevant binary-distribution
   samples such as `@cef//tests/cefsimple` or `@cef//tests/cefclient` through
   Bazel when needed to distinguish upstream behavior from example integration
   failures. Select focused `ceftests` coverage when it addresses the change;
   it does not replace example smoke checks.
5. **Runtime layout checks.** Verify that the built applications include the
   required CEF libraries, resources and helpers. For a standalone CMake
   output check, copy the configuration output directory to a separate
   task-owned location and launch from there without relying on the original
   build directory. On macOS preserve the complete app bundles. Bazel runs
   use their configured runtime layout; a successful `bazel run` alone does
   not establish that a copied executable is redistributable.

Record the cef-project revision, full CEF version, OS/architecture, build
system, compiler, configuration, commands and outcomes. Validate Windows,
Linux and macOS for a cross-platform update; mark unavailable platforms,
architectures or build paths as untested and identify outstanding qualification
before claiming support. Consumer-application testing is useful evidence when
its scope is stated.

Before submission, format changed source files, check whitespace and review
the complete diff under [review guidance](review-guidance.md). Include only
the pins, required compatibility changes, tests and documentation.

## Commit message

Follow the [commit-message guidance](../CONTRIBUTING.md#commit-messages).
Suggested format:

```text
Update to CEF <full-cef-version>

<Required integration changes and compatibility decisions, if any.>

<Completed validation checks and results.>
```
