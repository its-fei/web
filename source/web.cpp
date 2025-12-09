#include <string>

#include "web/web.hpp"

#include <fmt/core.h>

exported_class::exported_class()
    : m_name {fmt::format("{}", "web")}
{
}

auto exported_class::name() const -> char const*
{
  return m_name.c_str();
}
