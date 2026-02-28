cmake_minimum_required(VERSION 3.16)
project(text-from-file VERSION 1.0.0)

set(CMAKE_C_STANDARD 11)

find_package(PkgConfig REQUIRED)
pkg_check_modules(FREETYPE REQUIRED freetype2)

# --- Locate OBS headers and library ---
# Prefer system-installed libobs-dev (apt install libobs-dev).
# Fall back to a local OBS source+build tree if the system package is absent.

pkg_check_modules(LIBOBS libobs)

if(LIBOBS_FOUND)
  message(STATUS "Using system libobs: ${LIBOBS_INCLUDE_DIRS}")
  set(OBS_INCLUDE_DIRS ${LIBOBS_INCLUDE_DIRS})
  set(OBS_LIBRARIES    ${LIBOBS_LIBRARIES})
  set(OBS_LINK_DIRS    ${LIBOBS_LIBRARY_DIRS})
endif()

# --- Plugin target ---

add_library(text-from-file MODULE
  find-font-unix.c
  obs-convenience.c
  text-freetype2.c
  text-functionality.c
)

target_include_directories(text-from-file PRIVATE
  ${OBS_INCLUDE_DIRS}
  ${FREETYPE_INCLUDE_DIRS}
)

target_link_directories(text-from-file PRIVATE ${OBS_LINK_DIRS})

target_link_libraries(text-from-file PRIVATE
  ${OBS_LIBRARIES}
  ${FREETYPE_LIBRARIES}
  fontconfig
)

target_compile_definitions(text-from-file PRIVATE
  ${FREETYPE_CFLAGS_OTHER}
)

set_target_properties(text-from-file PROPERTIES PREFIX "")

install(TARGETS text-from-file DESTINATION .)
install(DIRECTORY data/ DESTINATION data)
