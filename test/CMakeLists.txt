cmake_minimum_required(VERSION 3.14)

project(webTests LANGUAGES CXX)

include(../cmake/project-is-top-level.cmake)
include(../cmake/folders.cmake)

# ---- Dependencies ----

if(PROJECT_IS_TOP_LEVEL)
  find_package(web REQUIRED)
  enable_testing()
endif()

find_package(Catch2 REQUIRED)
include(Catch)

# ---- Tests ----

add_executable(web_test source/web_test.cpp)
target_link_libraries(
    web_test PRIVATE
    web::web
    Catch2::Catch2WithMain
)
target_compile_features(web_test PRIVATE cxx_std_20)

catch_discover_tests(web_test)

# ---- End-of-file commands ----

add_folders(Test)
