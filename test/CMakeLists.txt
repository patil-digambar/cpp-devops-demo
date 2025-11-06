# Enable fetchcontent
include(FetchContent)


FetchContent_Declare(
googletest
URL https://github.com/google/googletest/archive/refs/tags/release-1.12.1.zip
)
# turn off install for gtest
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(googletest)


add_executable(test_hello test_hello.cpp)


target_link_libraries(test_hello PRIVATE gtest_main hello)


include(GoogleTest)


gtest_discover_tests(test_hello)