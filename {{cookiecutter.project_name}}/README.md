# {{ cookiecutter.project_name }}

{{ cookiecutter.description }}

This generated project is a dependency-free C++17 console service skeleton with a deterministic smoke test.

## Build and test

    cmake -S . -B build
    cmake --build build --config Release
    cd build
    ctest -C Release --output-on-failure
    cd ..

Run on Windows with a Visual Studio generator:

    .\build\Release\service_app.exe

Run with a single-configuration generator:

    ./build/service_app

Expected output:

    {{ cookiecutter.project_name }} ready
