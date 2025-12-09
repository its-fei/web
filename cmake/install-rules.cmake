if(PROJECT_IS_TOP_LEVEL)
  set(
      CMAKE_INSTALL_INCLUDEDIR "include/web-${PROJECT_VERSION}"
      CACHE STRING ""
  )
  set_property(CACHE CMAKE_INSTALL_INCLUDEDIR PROPERTY TYPE PATH)
endif()

include(CMakePackageConfigHelpers)
include(GNUInstallDirs)

# find_package(<package>) call for consumers to find this project
# should match the name of variable set in the install-config.cmake script
set(package web)

install(
    DIRECTORY
    include/
    "${PROJECT_BINARY_DIR}/export/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
    COMPONENT web_Development
)

install(
    TARGETS web_web
    EXPORT webTargets
    RUNTIME #
    COMPONENT web_Runtime
    LIBRARY #
    COMPONENT web_Runtime
    NAMELINK_COMPONENT web_Development
    ARCHIVE #
    COMPONENT web_Development
    INCLUDES #
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
)

write_basic_package_version_file(
    "${package}ConfigVersion.cmake"
    COMPATIBILITY SameMajorVersion
)

# Allow package maintainers to freely override the path for the configs
set(
    web_INSTALL_CMAKEDIR "${CMAKE_INSTALL_LIBDIR}/cmake/${package}"
    CACHE STRING "CMake package config location relative to the install prefix"
)
set_property(CACHE web_INSTALL_CMAKEDIR PROPERTY TYPE PATH)
mark_as_advanced(web_INSTALL_CMAKEDIR)

install(
    FILES cmake/install-config.cmake
    DESTINATION "${web_INSTALL_CMAKEDIR}"
    RENAME "${package}Config.cmake"
    COMPONENT web_Development
)

install(
    FILES "${PROJECT_BINARY_DIR}/${package}ConfigVersion.cmake"
    DESTINATION "${web_INSTALL_CMAKEDIR}"
    COMPONENT web_Development
)

install(
    EXPORT webTargets
    NAMESPACE web::
    DESTINATION "${web_INSTALL_CMAKEDIR}"
    COMPONENT web_Development
)

if(PROJECT_IS_TOP_LEVEL)
  include(CPack)
endif()
