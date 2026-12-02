# Testing cef-project

Build using the [README instructions](../README.md#build). This repository
provides example applications rather than a dedicated automated test suite.
Select validation based on the affected behavior and build paths.
For version changes, also follow the [CEF update guide](cef-update.md).

## Choose test coverage

- **Inspect existing coverage first.** Read the affected
  [example](../examples/README.md), shared implementation and build definitions.
  CEF's binary distribution also supplies `cefsimple`, `cefclient` and
  `ceftests`; they exercise CEF and do not replace checks of cef-project's
  example behavior.
- **Use focused checks.** Extend an existing check when it owns the behavior.
  Add automated coverage for a distinct regression where useful, with a
  documented invocation. Prefer deterministic readiness signals over sleeps.
  Weigh runtime, compute and peak disk costs against coverage gained; avoid
  redundant tests and unjustified platform or build matrices.
- **Separate validation levels.** Syntax checks, configuration, compilation,
  runtime smoke checks and distribution layout checks establish different
  things. Documentation-only changes need link, anchor and whitespace checks,
  without a native rebuild.

## Run tests

- **Build affected targets.** Use the configured platform and configuration
  from the [CMake](../README.md#using-cmake) or
  [Bazel](../README.md#using-bazel) instructions. For changes shared by both
  build systems, validate both affected paths or record the remaining gap.
  Check tool exit statuses and confirm that outputs belong to the edited
  source snapshot. Formatting does not compile code.
- **Exercise example behavior.** In a native desktop session with the
  required libraries, launch the affected example and check browser creation,
  rendering, the feature described in its README and clean shutdown. Exercise
  relevant failure and cleanup paths. Shared lifecycle changes can affect
  every example and Chromium child process.
- **Preserve runtime layout.** CMake places examples under `build/<config>/`
  when using the conventional build directory. Launch the executable with its
  adjacent CEF libraries and resources; on macOS use the generated app bundle
  with its framework and Helper apps. For Bazel, use the documented `bazel run`
  command so the configured runtime layout is used.
- **Check tooling changes directly.** Exercise the affected script's options,
  error handling and generated output, plus the build path that consumes it.
  A simulated target or mocked download does not establish native platform
  support. Verify that added automated checks actually execute their cases.
- **Keep runs isolated.** Coordinate shared outputs and caches with active
  work. Use task-owned runtime profiles where needed and remove them after
  their last consumer. Check space before large downloads or additional builds.

## Report results

Record commands, exit statuses, source/build identity, CEF version, operating
system, architecture, build system and toolchain. State observed behavior and
test counts where applicable. Distinguish passed, failed, skipped, blocked and
not-run checks. Recheck sandbox or display failures in the required host
environment before treating them as product defects. Compilation does not
establish runtime behavior, and success on one platform does not qualify others.
