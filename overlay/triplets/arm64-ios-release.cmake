set(VCPKG_TARGET_ARCHITECTURE arm64)
set(VCPKG_CRT_LINKAGE dynamic)
set(VCPKG_LIBRARY_LINKAGE static)
set(VCPKG_CMAKE_SYSTEM_NAME iOS)

set(VCPKG_OSX_DEPLOYMENT_TARGET 16.0)

set(VCPKG_BUILD_TYPE release)

if(PORT STREQUAL "mp3lame")
    # Its config.sub is too old to know iOS. The name must also differ from any
    # build machine, or configure tries to run iOS programs.
    set(VCPKG_MAKE_BUILD_TRIPLET "--host=arm-apple-darwin")
elseif(PORT STREQUAL "icu")
    # Its configure only knows Apple platforms as darwin
    set(VCPKG_MAKE_CONFIGURE_OPTIONS "icu_cv_host_frag=mh-darwin")
elseif(PORT MATCHES "^(serd|sord|sratom)$")
    # Otherwise built when the host happens to have doxygen, which then fails
    set(VCPKG_MESON_CONFIGURE_OPTIONS "-Ddocs=disabled")
elseif(PORT STREQUAL "qtbase" AND CMAKE_HOST_APPLE)
    # Otherwise built for both devices and the simulator, unlike everything else
    set(VCPKG_CMAKE_CONFIGURE_OPTIONS "-DQT_APPLE_SDK=iphoneos")
endif()

# Cross-compiling from a host without Xcode: the caller provides a toolchain
# file, which has to include vcpkg's own ios.cmake, and the path of an SDK.
if(NOT CMAKE_HOST_APPLE AND DEFINED ENV{VCPKG_IOS_CROSS_TOOLCHAIN_FILE})
    set(VCPKG_CHAINLOAD_TOOLCHAIN_FILE "$ENV{VCPKG_IOS_CROSS_TOOLCHAIN_FILE}")
    set(VCPKG_OSX_SYSROOT "$ENV{VCPKG_IOS_CROSS_SDK}")
endif()
