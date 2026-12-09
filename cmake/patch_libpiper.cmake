# Run by CMake as the patch step of libpiper_external (see CMakeLists.txt).
#   -DSRC=<libpiper_external source dir>
#
# Two patches, each independent and idempotent (a re-run of the step is safe; one patch being
# done never skips the other):
#
# 1. piper.cpp: piper1-gpl v1.8.0 calls Ort::Session::GetOutputNames(), which ONNX Runtime added
#    in 1.22. Lexia ships 1.20.1, so the call is replaced by GetOutputNameAllocated(), which 1.20
#    has. When Lexia moves to ONNX Runtime 1.22 or later, delete this patch.
#
# 2. libpiper/CMakeLists.txt: the nested ExternalProject espeak_ng_external gets a PATCH_COMMAND
#    that runs cmake/patch_espeak.cmake on the cloned espeak-ng (MSVC 19.52 rejects the
#    __has_include_next lines of its compat shim headers). libpiper has no hook for this, so the
#    line is inserted into its CMakeLists. When the pinned espeak-ng commit builds with MSVC 19.52
#    as it is, delete this patch and patch_espeak.cmake.

# --- Patch 1: piper.cpp ------------------------------------------------------------------------
set(piper_cpp "${SRC}/libpiper/src/piper.cpp")
file(READ "${piper_cpp}" text)
string(FIND "${text}" "GetOutputNames()" at)
if(at EQUAL -1)
    string(FIND "${text}" "GetOutputNameAllocated" patched)
    if(patched EQUAL -1)
        message(FATAL_ERROR "patch_libpiper.cmake: piper.cpp has neither GetOutputNames() nor our patch; piper1-gpl changed?")
    endif()
    # Already patched: nothing to do (and no return(): patch 2 below still has to run).
else()
    string(REPLACE
        "std::vector<std::string> output_names_strs = synth->session->GetOutputNames();"
        "std::vector<std::string> output_names_strs;
  {
    Ort::AllocatorWithDefaultOptions names_allocator;
    for (size_t i = 0; i < synth->session->GetOutputCount(); ++i) {
      output_names_strs.emplace_back(
          synth->session->GetOutputNameAllocated(i, names_allocator).get());
    }
  }"
        text "${text}")
    string(FIND "${text}" "GetOutputNames()" still)
    if(NOT still EQUAL -1)
        message(FATAL_ERROR "patch_libpiper.cmake: GetOutputNames() not replaced; piper1-gpl changed?")
    endif()
    file(WRITE "${piper_cpp}" "${text}")
endif()

# --- Patch 2: espeak_ng_external gets a PATCH_COMMAND ------------------------------------------
set(piper_cmake "${SRC}/libpiper/CMakeLists.txt")
file(READ "${piper_cmake}" text)
string(FIND "${text}" "patch_espeak.cmake" inserted)
if(inserted EQUAL -1)
    # Both anchors are checked: the pinned espeak-ng commit (the patch is written for it) and the
    # PREFIX line of the espeak_ng_external block (where the line goes). A literal match, so the
    # ${...} below are bracket arguments and stay unexpanded.
    string(FIND "${text}" "GIT_TAG 212928b394a96e8fd2096616bfd54e17845c48f6" pin)
    string(FIND "${text}" [=[    PREFIX ${ESPEAKNG_BUILD_DIR}]=] anchor)
    if(pin EQUAL -1 OR anchor EQUAL -1)
        message(FATAL_ERROR "patch_libpiper.cmake: espeak_ng_external block not as expected (pinned commit or PREFIX line missing); piper1-gpl changed?")
    endif()
    # The script's own folder, with forward slashes (CMake accepts them on Windows, and a
    # backslash path would be read as escapes inside libpiper's quoted argument).
    cmake_path(SET patch_espeak NORMALIZE "${CMAKE_CURRENT_LIST_DIR}/patch_espeak.cmake")
    # ${CMAKE_COMMAND} stays literal: libpiper's own CMake expands it. <SOURCE_DIR> stays
    # literal too: ExternalProject replaces it with espeak-ng's source folder.
    set(patch_line [=[    PATCH_COMMAND "${CMAKE_COMMAND}" "-DSRC=<SOURCE_DIR>" -P "]=])
    string(APPEND patch_line "${patch_espeak}\"\n")
    string(REPLACE
        [=[    PREFIX ${ESPEAKNG_BUILD_DIR}]=]
        "${patch_line}    PREFIX \${ESPEAKNG_BUILD_DIR}"
        text "${text}")
    string(FIND "${text}" "patch_espeak.cmake" inserted)
    if(inserted EQUAL -1)
        message(FATAL_ERROR "patch_libpiper.cmake: PATCH_COMMAND not inserted into libpiper/CMakeLists.txt")
    endif()
    file(WRITE "${piper_cmake}" "${text}")
endif()
