cmake_minimum_required(VERSION 3.15)
project(generated_service VERSION {{ cookiecutter.version }} LANGUAGES CXX)

include(CTest)

add_executable(service_app src/main.cpp)
target_compile_features(service_app PRIVATE cxx_std_17)

if(BUILD_TESTING)
    add_test(NAME service_app_runs COMMAND service_app)
endif()

install(TARGETS service_app RUNTIME DESTINATION bin)
