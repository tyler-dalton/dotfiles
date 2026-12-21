cmake_minimum_required(VERSION 3.22)
project(ZeusDockBlur LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 REQUIRED COMPONENTS Qml Quick)
find_package(KF6WindowSystem REQUIRED)

add_library(zeusdockblur MODULE blurplugin.cpp)

target_link_libraries(zeusdockblur PRIVATE
    Qt6::Qml
    Qt6::Quick
    KF6::WindowSystem
)

configure_file(qmldir qmldir COPYONLY)
