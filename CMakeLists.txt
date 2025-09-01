# Copyright (C) 2022 The Qt Company Ltd.
# SPDX-License-Identifier: BSD-3-Clause

cmake_minimum_required(VERSION 3.16)
project(custommaterial LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)

find_package(Qt6 REQUIRED COMPONENTS Core Gui Quick Quick3D Network)

qt_add_executable(custommaterial
    main.cpp
)

set_target_properties(custommaterial PROPERTIES
    WIN32_EXECUTABLE TRUE
    MACOSX_BUNDLE TRUE
)

target_link_libraries(custommaterial PUBLIC
    Qt::Core
    Qt::Gui
    Qt::Quick
    Qt::Quick3D
    Qt::Network
)

qt_add_qml_module(custommaterial
    URI Example
    VERSION 1.0
    QML_FILES
        main.qml
        CameraControl.qml
        LeftControl.qml
        RightControl.qml
        Connection.qml
        CustomModel.qml
        Transformations.js
    RESOURCES
        maps/OpenfootageNET_lowerAustria01-1024.hdr
        material_metallic.frag
    NO_RESOURCE_TARGET_PATH
    RESOURCES meshes/B1.mesh meshes/P1.mesh meshes/R11.mesh meshes/R12.mesh
    SOURCES clientwidget.h clientwidget.cpp
    SOURCES servicewidget.h servicewidget.cpp
    RESOURCES meshes/R21.mesh meshes/R22.mesh
    RESOURCES meshes/R31.mesh meshes/R32.mesh meshes/R41.mesh meshes/R42.mesh meshes/R51.mesh meshes/R52.mesh meshes/R61.mesh meshes/R62.mesh
    RESOURCES meshes/BT.mesh
)

install(TARGETS custommaterial
    RUNTIME DESTINATION "${INSTALL_EXAMPLEDIR}"
    BUNDLE DESTINATION "${INSTALL_EXAMPLEDIR}"
    LIBRARY DESTINATION "${INSTALL_EXAMPLEDIR}"
)
