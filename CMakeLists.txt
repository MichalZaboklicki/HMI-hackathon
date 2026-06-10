cmake_minimum_required(VERSION 3.21)

project(HelloWorldQml VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.9 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.9)

qt_add_executable(HelloWorldQml
    src/main.cpp
)

qt_add_qml_module(HelloWorldQml
    URI HelloWorld
    VERSION 1.0
    QML_FILES
        qml/Main.qml
)

set_target_properties(HelloWorldQml PROPERTIES
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(HelloWorldQml
    PRIVATE Qt6::Quick
)
