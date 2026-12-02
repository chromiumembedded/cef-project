# Copyright (c) 2024 The Chromium Embedded Framework Authors. All rights
# reserved. Use of this source code is governed by a BSD-style license that
# can be found in the LICENSE file.

#
# THIS FILE IS AUTO-GENERATED. DO NOT EDIT BY HAND.
#
# Use the following command to update version information:
# % python3 ./tools/bazel/version_updater.py --version=<version> [--channel=<channel>] [--url=<url>]
#
# Specify a fully-qualified CEF version. Optionally override the default
# download URL.
#
# CEF binary distribution file names are expected to take the form
# "cef_binary_<version>_<platform>[_<channel>].tar.bz2". These files must
# exist for each supported platform at the download URL location. Sha256
# hashes must also exist for each file at "<file_name>.sha256".
#

CEF_DOWNLOAD_URL = "https://cef-builds.spotifycdn.com/"

CEF_VERSION = "158.0.6+g23f1736+chromium-158.0.8127.89"
CEF_CHANNEL = ""

# Map of supported platform to sha256 for binary distribution download.
CEF_FILE_SHA256 = {
    "windows32": "4be46bd32f1d27cc2a81cba7d98419549a63ae327d00771ca8b7e54a57b0a03b",
    "windows64": "6395b6c0127389fc83cf65f415ea2eab30f9acc49f2f2f2e8ec693d7599943b7",
    "windowsarm64": "378c2bcf2dcc0acb6fff39e52ba487bf37b081c9170cb8ea7a7b7a8183f21169",
    "macosx64": "df39ae34b73ca58f54954fba0994e3bb21387bde15a0efdf921d95072d7eb9f8",
    "macosarm64": "f83ae2565102d22688066189cea4e323f8a13ce808e7304f2f7879a2f8d1a393",
    "linux64": "e93f6c91d50bc89b3e24da9af9793dbc954732f1d345f652540041b848e00527",
    "linuxarm64": "52bfd6f88fe9845f7f36a3d0ee48816942521d7adf960a0b87aa5a1f035971a9",
    "linuxarm": "1a8f3883b8fabbfcc03ad47faa261d2d370dd26ecc01418b0b9f6f0637b38e4d",
}
