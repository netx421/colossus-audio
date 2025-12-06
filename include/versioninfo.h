#ifndef COLOSSUS_VERSION_INFO_H
#define COLOSSUS_VERSION_INFO_H

#include "ColossusCommonMacros.h"

#if defined(__GNUC__)
constexpr const char* COLOSSUS_BUILDCONF_COMPILER_VERSION = "GCC " __VERSION__;
#elif defined(__clang__)
constexpr const char* COLOSSUS_BUILDCONF_COMPILER_VERSION = "Clang " __clang_version__;
#elif defined(_MSC_VER)
constexpr const char* COLOSSUS_BUILDCONF_COMPILER_VERSION = "MSVC " COLOSSUS_STRINGIFY(_MSC_FULL_VER);
#else
constexpr const char* COLOSSUS_BUILDCONF_COMPILER_VERSION = "unknown compiler";
#endif

#if defined(COLOSSUS_HOST_X86)
constexpr const char* COLOSSUS_BUILDCONF_MACHINE = "i386";
#elif defined(COLOSSUS_HOST_X86_64)
constexpr const char* COLOSSUS_BUILDCONF_MACHINE = "x86_64";
#elif defined(COLOSSUS_HOST_ARM32)
constexpr const char* COLOSSUS_BUILDCONF_MACHINE = "arm32";
#elif defined(COLOSSUS_HOST_ARM64)
constexpr const char* COLOSSUS_BUILDCONF_MACHINE = "arm64";
#elif defined(COLOSSUS_HOST_RISCV32)
constexpr const char* COLOSSUS_BUILDCONF_MACHINE = "riscv32";
#elif defined(COLOSSUS_HOST_RISCV64)
constexpr const char* COLOSSUS_BUILDCONF_MACHINE = "riscv64";
#elif defined(COLOSSUS_HOST_PPC32)
constexpr const char* COLOSSUS_BUILDCONF_MACHINE = "ppc";
#elif defined(COLOSSUS_HOST_PPC64)
constexpr const char* COLOSSUS_BUILDCONF_MACHINE = "ppc64";
#else
constexpr const char* COLOSSUS_BUILDCONF_MACHINE = "unknown processor";
#endif

#if defined(COLOSSUS_BUILD_LINUX)
constexpr const char* COLOSSUS_BUILDCONF_PLATFORM = "Linux";
#elif defined(COLOSSUS_BUILD_APPLE)
constexpr const char* COLOSSUS_BUILDCONF_PLATFORM = "OS X";
#elif defined(COLOSSUS_BUILD_OPENBSD)
constexpr const char* COLOSSUS_BUILDCONF_PLATFORM = "OpenBSD";
#elif defined(COLOSSUS_BUILD_FREEBSD)
constexpr const char* COLOSSUS_BUILDCONF_PLATFORM = "FreeBSD";
#elif defined(COLOSSUS_BUILD_WIN32)
constexpr const char* COLOSSUS_BUILDCONF_PLATFORM = "win32";
#elif defined(COLOSSUS_BUILD_HAIKU)
constexpr const char* COLOSSUS_BUILDCONF_PLATFORM = "Haiku";
#else
constexpr const char* COLOSSUS_BUILDCONF_PLATFORM = "unknown platform";
#endif

#endif // COLOSSUS_VERSION_INFO_H
