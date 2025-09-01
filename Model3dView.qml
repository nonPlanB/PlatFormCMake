import QtQuick
import QtQuick3D

Node {
    id: b1
    // eulerRotation.z: sliderZ.value
    // eulerRotation.y: sliderY.value
    // eulerRotation.x: sliderX.value
    // x: sliderDx.value
    // y: sliderDy.value
    // z: sliderDz.value
    // eulerRotation: Qt.vector3d(sliderX.value, sliderY.value, sliderZ.value)
    Model {
        source: "meshes/B1.mesh"
        scale: Qt.vector3d(v3d.s, v3d.s, v3d.s)
        materials: [
            CustomMaterial {
                shadingMode: CustomMaterial.Shaded
                fragmentShader: "material_metallic.frag"
            }
        ]
    }
}

Node {
    id: p1
    // x: sliderDx.value
    x: leftControl.dx
    y: leftControl.dy
    z: leftControl.dz
    // eulerRotation: Qt.vector3d(sliderX.value, sliderY.value, sliderZ.value)
    Model {
        source: "meshes/P1.mesh"
        scale: Qt.vector3d(v3d.s, v3d.s, v3d.s)
        materials: [
            CustomMaterial {
                shadingMode: CustomMaterial.Shaded
                fragmentShader: "material_metallic.frag"
            }
        ]
    }
}

Node {
    id: r11
    // x: sliderDx.value
    // y: sliderDy.value
    // z: sliderDz.value
    // eulerRotation: Qt.vector3d(sliderX.value, sliderY.value, sliderZ.value)
    x: (300*1.732-70)*v3d.s
    y: -30*v3d.s
    z: (300+70*1.732)*v3d.s
    Model {
        source: "meshes/R11.mesh"
        scale: Qt.vector3d(v3d.s, v3d.s, v3d.s)
        materials: [
            CustomMaterial {
                shadingMode: CustomMaterial.Shaded
                fragmentShader: "material_metallic.frag"
            }
        ]
    }
}

Node {
    id: r12
    // x: sliderDx.value
    // y: sliderDy.value
    // z: sliderDz.value
    // eulerRotation: Qt.vector3d(sliderX.value, sliderY.value, sliderZ.value)
    // x: (300*1.732-70)*v3d.s
    // y: -30*v3d.s
    // z: (300+70*1.732)*v3d.s
    Model {
        source: "meshes/R12.mesh"
        scale: Qt.vector3d(v3d.s, v3d.s, v3d.s)
        materials: [
            CustomMaterial {
                shadingMode: CustomMaterial.Shaded
                fragmentShader: "material_metallic.frag"
            }
        ]
    }
}

Node {
    id: r21
    eulerRotation: Qt.vector3d(leftControl.ax, leftControl.ay, leftControl.az)
    x: (300*1.732+70)*v3d.s
    y: -30*v3d.s
    z: (300-70*1.732)*v3d.s
    Model {
        source: "meshes/R21.mesh"
        scale: Qt.vector3d(v3d.s, v3d.s, v3d.s)
        materials: [
            CustomMaterial {
                shadingMode: CustomMaterial.Shaded
                fragmentShader: "material_metallic.frag"
            }
        ]
    }
}
