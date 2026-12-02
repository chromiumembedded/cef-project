The [Chromium Embedded Framework](https://github.com/chromiumembedded/cef/) (CEF) is a simple framework for embedding Chromium-based browsers in other applications. This repository hosts a sample project called "cef-project" that can be used as the starting point for third-party applications built using CEF.

# Quick Links

* Project Page - https://github.com/chromiumembedded/cef-project
* Tutorial - https://chromiumembedded.github.io/cef/tutorial
* Questions - https://github.com/chromiumembedded/cef/issues/new?template=question.md
* [Contributor Guides](docs/README.md) - Contribution standards, AI policy, planning, review and testing.

# Setup

First install some necessary tools and download the cef-project source code.

1\. Install [Python](https://www.python.org/downloads/). Version 3.9 to 3.14 is required.

2\. Install platform-specific build tools with C++20 support.

* Linux: Currently supported distributions include Debian 12 (Bookworm), Ubuntu 22.04 (Jammy Jellyfish), and related. Ubuntu 22.04 64-bit with GCC 10+ is recommended. Newer versions will likely also work but may not have been tested. Required packages include: build-essential, libgtk-3-dev.
* MacOS: Xcode 16 to 27 building on MacOS 14.5 (Sonoma) or newer, using a macOS version supported by the selected Xcode release. See Apple's [Xcode system requirements](https://developer.apple.com/xcode/system-requirements/). The Xcode command-line tools must also be installed.
* Windows: Visual Studio 2022 building on Windows 10 or newer. Windows 10/11 64-bit is recommended.

3\. Download the cef-project source code from the [Downloads page](https://bitbucket.org/chromiumembedded/cef-project/downloads) or by using [Git](https://git-scm.com/) command-line tools:

```
git clone https://github.com/chromiumembedded/cef-project.git
```

# Build

The CEF examples included in this project can be built using either [CMake](https://cmake.org/) or [Bazel](https://bazel.build/).
These are both highly regarded cross-platform open-source build systems.

## Using CMake

[CMake](https://cmake.org/) can be used to generate project files in many different formats.

To build the cef-project example applications using CMake:

1\. Install [CMake](https://cmake.org/download/). Version 3.21 or newer is required.

2\. Set the `PYTHON_EXECUTABLE` environment variable if required (watch for errors during the CMake generation step below).

3\. Run CMake to download the CEF binary distribution from the [Spotify automated builder](https://cef-builds.spotifycdn.com/index.html) and generate build files for your platform. 

4\. Build using platform build tools. For example, using the most recent tool versions on each platform:

```
cd /path/to/cef-project

# Create and enter the build directory.
mkdir build
cd build

# To perform a Linux build using a CEF binary distribution matching the host
# architecture (x64, ARM or ARM64):
cmake -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release ..
make -j4

# To perform a MacOS build using a 64-bit CEF binary distribution:
cmake -G "Xcode" -DPROJECT_ARCH="x86_64" ..
# Then, open build\cef.xcodeproj in Xcode and select Product > Build.

# To perform a MacOS build using an ARM64 CEF binary distribution:
cmake -G "Xcode" -DPROJECT_ARCH="arm64" ..
# Then, open build\cef.xcodeproj in Xcode and select Product > Build.

# To perform a Windows build using a 32-bit CEF binary distribution:
cmake -G "Visual Studio 17" -A Win32 ..
# Then, open build\cef.sln in Visual Studio 2022 and select Build > Build Solution.

# To perform a Windows build using a 64-bit CEF binary distribution:
cmake -G "Visual Studio 17" -A x64 ..
# Then, open build\cef.sln in Visual Studio 2022 and select Build > Build Solution.

# To perform a Windows build using an ARM64 CEF binary distribution:
cmake -G "Visual Studio 17" -A arm64 ..
# Then, open build\cef.sln in Visual Studio 2022 and select Build > Build Solution.
```

CMake supports different generators on each platform. Run `cmake --help` to list all supported generators. Generators that have been tested with CEF include:

* Linux: Ninja, GCC 10+, Unix Makefiles
* MacOS: Ninja, Xcode 16 to 27
* Windows: Ninja, Visual Studio 2022+

Ninja is a cross-platform open-source tool for running fast builds using pre-installed platform toolchains (GNU, clang, Xcode or MSVC). See comments in the "third_party/cef/cef_binary_*/CMakeLists.txt" file for Ninja usage instructions.

## Using Bazel

CEF support for [Bazel](https://bazel.build/) is considered experimental. For current development status see
https://github.com/chromiumembedded/cef/issues/3757.

To build the cef-project example applications using Bazel:

1\. Install [Bazelisk](https://github.com/bazelbuild/bazelisk/blob/master/README.md).

2\. (Linux only) Install the patchelf package:
```
sudo apt install patchelf
```

3\. Configure the CEF platform (see command output for details):
```
cd /path/to/cef-project
python3 ./tools/bazel/platform_updater.py
```
4\. Build using Bazel:
```
bazel build //examples/minimal
```
This will perform the following actions:

* Download/install Bazel at the required [version](.bazelversion) (if necessary).
* Download the CEF binary distribution at the required [version](bazel/cef/version.bzl) from the
[Spotify automated builder](https://cef-builds.spotifycdn.com/index.html) (if necessary).
* Build using the default platform toolchain.

5\. Run using Bazel:
```
# On Linux/MacOS:
bazel run //examples/minimal

# On Windows:
bazel run //examples/minimal/win:minimal.exe
```

To build other cef-project example applications replace `minimal` with the name of
the other application. To build CEF sample applications from the binary distribution
(cefsimple, cefclient, ceftests) use the `@cef//tests/cefsimple` target syntax.

Additional notes:

* To generate a Debug build add `-c dbg` (both `build` and `run`
  command-line).
* To pass arguments using the `run` command add `-- [...]` at the end.
* See `platform_updater.py` output for additional instructions when cross-compiling.

# Examples

CEF provides a number of examples that you can use as a starting point or reference for your own CEF-based development.

* By default all example targets will be included in the project files generated using CMake.
* The CEF binary distribution includes cefsimple and cefclient sample applications.
    * The cefsimple application demonstrates the minimal implementation required for a standalone executable target and is described on the [Tutorial](https://chromiumembedded.github.io/cef/tutorial) Wiki page.
    * The cefclient application demonstrates a wide range of CEF functionality most of which is documented on the [General Usage](https://chromiumembedded.github.io/cef/general_usage) Wiki page.
* The [examples directory](examples) contains example targets that demonstrate specific aspects of CEF functionality.
    * See the [examples README.md file](examples/README.md) for information about the examples targets.
    * Using CMake: Add `-DWITH_EXAMPLES=Off` to the CMake command-line if you do not wish to build the examples targets.

# Next Steps

Here are some activities you might want to try next to gain a better understanding of CEF:

1\. Update the CEF version used to build your local copy of cef-project:

* Follow the [CEF update guide](docs/cef-update.md) when preparing a repository update, including both build-system pins, compatibility changes and validation.
* Visit the [Spotify automated builder](https://cef-builds.spotifycdn.com/index.html) page to see what CEF versions are available.
* Using CMake:
    * Change the "CEF_VERSION" value near the top of the [top-level CMakeLists.txt file](https://github.com/chromiumembedded/cef-project/blob/master/CMakeLists.txt).
    * Re-run the CMake and build commands. Add `-DWITH_EXAMPLES=Off` to the CMake command-line to disable targets from the [examples directory](examples) because they may not build successfully with the new CEF version.
* Using Bazel:
    * Run the `./tools/bazel/version_updater.py` script to update the CEF version (see command output for details).
    * Build and run the `@cef//tests/cefsimple` target. See instructions above.

2\. Add your own project source code:

* Create a new "myproject" directory in the root cef-project directory (e.g. "/path/to/cef-project/myproject").
* Copy the contents of the "third_party/cef/cef_binary_*/tests/cefsimple" directory to "myproject" as a starting point.
* Replace all instances of "cefsimple" with "myproject" and "tests" with "examples" in file names and file contents.
* Using CMake:
    * Add a new `add_subdirectory(myproject)` command near the end of [top-level CMakeLists.txt file](https://github.com/chromiumembedded/cef-project/blob/master/CMakeLists.txt) after the existing add_subdirectory commands.
    * Re-run the cmake and build commands.
* Using Bazel:
    * In all copied `BUILD.bazel` files change `load("//bazel...` to `load("@cef//bazel...`
    * Build and run the `//examples/myproject` target. See instructions above.

3\. Gain a better understanding of the cefsimple application by reading the [Tutorial](https://chromiumembedded.github.io/cef/tutorial) Wiki page.

4\. Fork the cef-project repository using GitHub and Git to store the source code for your own CEF-based project. See the [Contributing With Git](https://chromiumembedded.github.io/cef/contributing_with_git) Wiki page for details (replace all instances of "cef" with "cef-project" in those instructions).

5\. Review the [General Usage](https://chromiumembedded.github.io/cef/general_usage) Wiki page for additional details on CEF implementation and usage.

# Support and Contributions

If you have any questions about CEF or cef-project please use the [question issue template](https://github.com/chromiumembedded/cef/issues/new?template=question.md). To contribute, start with [CONTRIBUTING.md](CONTRIBUTING.md) and the [AI policy](AI_POLICY.md). See the [contributor guides](docs/README.md) for planning, review and validation, and the "Helping Out" section of the [CEF Main Page](https://github.com/chromiumembedded/cef/) for other ways to help.
