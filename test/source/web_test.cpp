#include <string>

#include "web/web.hpp"

#include <catch2/catch_test_macros.hpp>

TEST_CASE("Name is web", "[library]")
{
  auto const exported = exported_class {};
  REQUIRE(std::string("web") == exported.name());
}
