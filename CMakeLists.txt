cmake_minimum_required(VERSION 3.14)

include(cmake/prelude.cmake)

project(
    web
    VERSION 1.0.0
    DESCRIPTION "This is a web server project."
    HOMEPAGE_URL "https://example.com/"
    LANGUAGES CXX
)

include(cmake/project-is-top-level.cmake)
include(cmake/variables.cmake)

# ---- Declare library ----

add_library(
    web_web
    source/web.cpp
)
add_library(web::web ALIAS web_web)

include(GenerateExportHeader)
generate_export_header(
    web_web
    BASE_NAME web
    EXPORT_FILE_NAME export/web/web_export.hpp
    CUSTOM_CONTENT_FROM_VARIABLE pragma_suppress_c4251
)

if(NOT BUILD_SHARED_LIBS)
  target_compile_definitions(web_web PUBLIC WEB_STATIC_DEFINE)
endif()

set_target_properties(
    web_web PROPERTIES
    CXX_VISIBILITY_PRESET hidden
    VISIBILITY_INLINES_HIDDEN YES
    VERSION "${PROJECT_VERSION}"
    SOVERSION "${PROJECT_VERSION_MAJOR}"
    EXPORT_NAME web
    OUTPUT_NAME web
)

target_include_directories(
    web_web ${warning_guard}
    PUBLIC
    "\$<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/include>"
)

target_include_directories(
    web_web SYSTEM
    PUBLIC
    "\$<BUILD_INTERFACE:${PROJECT_BINARY_DIR}/export>"
)

target_compile_features(web_web PUBLIC cxx_std_20)

find_package(fmt REQUIRED)
target_link_libraries(web_web PRIVATE fmt::fmt)

# ---- Install rules ----

if(NOT CMAKE_SKIP_INSTALL_RULES)
  include(cmake/install-rules.cmake)
endif()

# ---- Developer mode ----

if(NOT web_DEVELOPER_MODE)
  return()
elseif(NOT PROJECT_IS_TOP_LEVEL)
  message(
      AUTHOR_WARNING
      "Developer mode is intended for developers of web"
  )
endif()

include(cmake/dev-mode.cmake)
