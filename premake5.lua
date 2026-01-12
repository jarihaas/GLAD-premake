workspace "glad"
  configurations { "Debug", "Release" }
  location "./build"

project "glad"
  kind "StaticLib"
  language "C"
  architecture "x64"
  location "./build/glad"
  targetdir "./bin/%{cfg.buildcfg}"
    includedirs { "./inc/" }

  files { "./src/**.c" }
  
  filter { "configurations:Debug" }
    symbols "On"
  
  filter { "configurations:Release" }
    symbols "Off"

  filter { "system:windows" }
    defines { "_WIN32", "BUILD_DLL", "NDEBUG" }
  
  filter { "toolset:msc-v143" }
    links { "gdi32", "opengl32" }