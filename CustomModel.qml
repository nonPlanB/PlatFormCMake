import QtQuick3D

Model {
    property url modelSource
    property real scaleValue: 1.0
    source: modelSource
    scale: Qt.vector3d(scaleValue, scaleValue, scaleValue)
    materials: [
        CustomMaterial {
            shadingMode: CustomMaterial.Shaded
            fragmentShader: "material_metallic.frag"
        }
    ]
}
