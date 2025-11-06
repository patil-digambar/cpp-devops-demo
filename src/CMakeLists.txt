add_library(hello STATIC lib/hello.cpp)
add_executable(app main.cpp)


target_include_directories(hello PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/lib)
target_link_libraries(app PRIVATE hello)


install(TARGETS app RUNTIME DESTINATION bin)