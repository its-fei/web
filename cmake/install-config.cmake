set(web_FOUND YES)

include(CMakeFindDependencyMacro)
find_dependency(fmt)

if(web_FOUND)
  include("${CMAKE_CURRENT_LIST_DIR}/webTargets.cmake")
endif()
