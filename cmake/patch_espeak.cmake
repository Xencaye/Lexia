# Run by CMake as the patch step of espeak_ng_external, the nested ExternalProject that piper1-gpl's
# libpiper CMakeLists builds (patch_libpiper.cmake inserts the PATCH_COMMAND that runs this script).
#   -DSRC=<espeak-ng source dir>
#
# espeak-ng (pinned commit 212928b) has three compatibility shim headers in src/include/compat/
# (endian.h, unistd.h, getopt.h). Each starts with `#if __has_include_next(<...>)`. MSVC 19.52
# (Visual Studio 2026 toolset 14.52) does not define __has_include_next in C mode and rejects the
# line (C7780, then C1017), so espeak-ng no longer builds. Windows has no system header to
# include_next, so the answer is always 0: the patch defines the macro as 0 when the compiler has
# none, in front of the shim's own code.
# Every file is checked on its own and the patch is idempotent (the marker below), so a re-run of
# the patch step is safe. A missing file, or a file without __has_include_next, is an error: espeak-ng
# changed and the patch must be looked at again.
# Delete this script (and the PATCH_COMMAND insertion in patch_libpiper.cmake) when the pinned
# espeak-ng commit moves to one that builds with MSVC 19.52 without it.
set(shim_files endian.h unistd.h getopt.h)
set(marker "Lexia (cmake/patch_espeak.cmake)")
set(prefix "/* ${marker}: MSVC 19.52 rejects __has_include_next in #if (C7780).
   Windows has no system header to include_next, so it is 0 there. */
#ifndef __has_include_next
#define __has_include_next(x) 0
#endif
")

foreach(name IN LISTS shim_files)
    set(path "${SRC}/src/include/compat/${name}")
    if(NOT EXISTS "${path}")
        message(FATAL_ERROR "patch_espeak.cmake: ${path} is missing; espeak-ng changed?")
    endif()
    file(READ "${path}" text)
    string(FIND "${text}" "${marker}" patched)
    if(NOT patched EQUAL -1)
        continue()  # already patched
    endif()
    string(FIND "${text}" "__has_include_next" at)
    if(at EQUAL -1)
        message(FATAL_ERROR "patch_espeak.cmake: ${name} has no __has_include_next; espeak-ng changed?")
    endif()
    # Written only here, when the text really changed, so the file's timestamp stays put otherwise.
    file(WRITE "${path}" "${prefix}${text}")
endforeach()
