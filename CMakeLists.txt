cmake_minimum_required(VERSION 3.0...3.31)
project(pom)

if (MSVC)
    add_compile_options(/W4)
else()
    add_compile_options(-Wall -Wextra -Wpedantic -Wshadow)
endif()


add_library(pom STATIC pom.c)
add_library(pom-shared SHARED pom.c)
set_target_properties(pom-shared PROPERTIES OUTPUT_NAME pom)
add_executable(tests tests/errors.c tests/location.c tests/parsing.c tests/interpretation.c tests/main.c)
target_include_directories(tests PRIVATE .)
target_link_libraries(tests pom)
add_executable(read_conf examples/read_conf.c)
target_include_directories(read_conf PRIVATE .)
target_link_libraries(read_conf pom)

install(TARGETS pom pom-shared DESTINATION lib)
install(FILES pom.pc DESTINATION lib)
install(FILES pom.h DESTINATION include)
