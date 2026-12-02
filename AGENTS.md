# Repository guidance

Read [CONTRIBUTING.md](CONTRIBUTING.md) and [AI_POLICY.md](AI_POLICY.md) before
changing code or documentation. CONTRIBUTING.md owns coding standards, public
contract approval and commit conventions. Follow the [testing guide](docs/testing.md)
for validation, [plan guidance](docs/plan-guidance.md) for execution plans and
[review guidance](docs/review-guidance.md) for reviews.

Preserve unrelated working-tree changes and stage explicit paths.

## Build orientation

cef-project builds C++ example applications against a downloaded CEF binary
distribution; it does not build Chromium or CEF from source. Follow the
[README](README.md#setup) for prerequisites and platform commands. Keep build
instructions there rather than duplicating toolchain version requirements.

- **CMake:** Use an out-of-source build directory, conventionally `build/`.
  [CMakeLists.txt](CMakeLists.txt) selects `CEF_VERSION` and `CEF_CHANNEL`,
  downloads CEF into `third_party/cef/` and downloads clang-format into
  `tools/buildtools/`. Examples are enabled by default with `WITH_EXAMPLES`.
  Outputs go under `build/<config>/`, including macOS app and Helper bundles.
- **Bazel:** Support is experimental. Run
  `python3 tools/bazel/platform_updater.py` before the first build or when
  changing target architecture; follow its cross-compilation instructions.
  [Bazelisk](README.md#using-bazel) uses [.bazelversion](.bazelversion).
  [version.bzl](bazel/cef/version.bzl) selects the CEF distribution and hashes;
  regenerate it with `python3 tools/bazel/version_updater.py --version=<version>`.
  CMake and Bazel have separate version pins; review both for version updates.
- **Targets:** Build an example with `bazel build //examples/minimal` or use
  the matching CMake target. Bazel can also build binary-distribution targets
  such as `@cef//tests/cefsimple` and `@cef//tests/cefclient`.
  See the [README](README.md#using-bazel) for platform-specific run commands
  and Debug configuration.
- **Formatting:** Use `python3 tools/fix_style.py <path>...` for source files;
  it also accepts `unstaged`, `staged` and commit hashes. Inspect the resulting
  diff. Markdown is checked manually under the contribution guidance.

## Source map

- [examples/README.md](examples/README.md) indexes `minimal`, `message_router`,
  `resource_manager` and `scheme_handler`; their READMEs explain each example.
- [examples/shared/](examples/shared/README.md) implements common browser,
  client, resource and process utilities. Keep reusable behavior here.
- Executables call the entrypoints in `examples/shared/main.h`, implement the
  process-specific factories in `examples/shared/app_factory.h` and supply
  a `CefClient` for callbacks. macOS uses separate Helper executables.
- Each example has CMake and Bazel definitions, plus platform-specific resources.
  Update affected source lists and runtime resources in both build systems.
- [cmake/DownloadCEF.cmake](cmake/DownloadCEF.cmake) downloads CEF for CMake;
  [bazel/](bazel) and [tools/bazel/](tools/bazel) configure Bazel integration.
  Treat downloaded CEF files and generated build outputs as dependencies,
  not maintained project sources.
