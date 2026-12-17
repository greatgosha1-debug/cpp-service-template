# cpp-service-template

A small Cookiecutter template that generates a dependency-free C++17 console service skeleton. Rendering the template does not access the network, initialize a Git repository, or publish anything.

## What it generates

- A CMake-based C++17 executable
- A deterministic synthetic example
- One smoke test registered with CTest
- A local build helper and project README

## Prerequisites

- Python 3.9 or newer
- Cookiecutter 2.x
- CMake 3.15 or newer
- A C++17 compiler

## Generate a project

    cookiecutter . --no-input project_name=sample-service
    cd sample-service

The render step is local-only. It does not download dependencies, create remotes, or send credentials.

## Build and test

    cmake -S . -B build
    cmake --build build --config Release
    cd build
    ctest -C Release --output-on-failure
    cd ..

### Windows build-path note

On Windows, keep the build directory path short (for example, `C:\Projects\cc-template-b`). Deeply nested paths can make MSBuild's generated `TryCompile` and `.tlog` paths exceed Windows' legacy 260-character limit.

Run the example on Windows with a Visual Studio generator:

    .\build\Release\service_app.exe

On a single-configuration generator:

    ./build/service_app

Expected output:

    sample-service ready

## Safety scope

The template contains no publishing hook, CI workflow, private package dependency, network endpoint, or bundled credential. Generated values are synthetic defaults intended for local experimentation.

## License

Licensed under the MIT License. See `LICENSE`.
