import QtQuick
import QtQuick3D
import QtQuick.Controls
import QtQuick.Layouts
import Qt3D.Extras//视角移动
import "Transformations.js" as TF//必须大写开头

Window {
    id: window
    width: 1400
    height: 800
    visible: true
    title: "PlatForm"
    View3D {
        id: v3d
        anchors.fill: parent

        LeftControl{
            id: leftControl
        }
        RightControl{
            id: rightControl
        }

        camera: camera
        environment: SceneEnvironment {
            backgroundMode: SceneEnvironment.SkyBox
            probeExposure: 2
            lightProbe: Texture {
                source: "maps/OpenfootageNET_lowerAustria01-1024.hdr"
            }
        }
        PerspectiveCamera {
            id: camera
            position: Qt.vector3d(0, 0, 900)
        }
        CameraControl{
            id: cameraControl
        }

        property real s: 0.3//缩放大小
        Node {
            id: bt
            Model {
                source: "meshes/BT.mesh"
                scale: Qt.vector3d(0.7, 0.5, 0.5)
                position: Qt.vector3d(0, 25, 0)
                materials: [
                    CustomMaterial {
                        shadingMode: CustomMaterial.Shaded
                        fragmentShader: "material_metallic.frag"
                    }
                ]
            }
        }

        Node{
            eulerRotation: Qt.vector3d(0,leftControl.a,0)
            position: Qt.vector3d(leftControl.d,0,0)
            Node {
                id: b1
                CustomModel{
                    modelSource: "meshes/B1.mesh"
                    scaleValue: v3d.s
                }
            }
            Node {
                id: p1
                eulerRotation: Qt.vector3d(leftControl.ax, leftControl.ay, leftControl.az)
                position: TF.translateP(r12.pp,leftControl.ax,leftControl.ay,leftControl.az,leftControl.dx,leftControl.dy,leftControl.dz)
                CustomModel{
                    modelSource: "meshes/P1.mesh"
                    scaleValue: v3d.s
                }
            }

            Node {
                id: r11
                property var b: Qt.vector3d(x,y,z)
                eulerRotation: TF.rotatePR(b,r12.p,r12.pp,leftControl.ax,leftControl.ay,leftControl.az,leftControl.dx,leftControl.dy,leftControl.dz)
                x: (300*1.732-70)*v3d.s
                y: 0
                z: (300+70*1.732)*v3d.s
                CustomModel{
                    modelSource: "meshes/R11.mesh"
                    scaleValue: v3d.s
                }
            }

            Node {
                id: r12
                property var p: Qt.vector4d(150*v3d.s,0,600*v3d.s,1)
                property var pp: Qt.vector4d(rightControl.px,rightControl.py,rightControl.pz,1)
                property var pn: TF.translatePR(p,leftControl.ax,leftControl.ay,leftControl.az,p1.position.x,p1.position.y,p1.position.z)
                eulerRotation: TF.rotatePR(r11.b,p,pp,leftControl.ax,leftControl.ay,leftControl.az,leftControl.dx,leftControl.dy,leftControl.dz)
                z: pn.z
                x: pn.x
                y: pn.y
                CustomModel{
                    modelSource: "meshes/R12.mesh"
                    scaleValue: v3d.s
                }
            }
            Node {
                id: r21
                property var b: Qt.vector3d(x,y,z)
                eulerRotation: TF.rotateP2R(b,r22.p,r22.pp,leftControl.ax,leftControl.ay,leftControl.az,leftControl.dx,leftControl.dy,leftControl.dz)
                x: (300*1.732+70)*v3d.s
                y: 0
                z: (300-70*1.732)*v3d.s
                CustomModel{
                    modelSource: "meshes/R21.mesh"
                    scaleValue: v3d.s
                }
            }

            Node {
                id: r22
                property var p: Qt.vector4d((300*1.732+75)*v3d.s,0,(-300+75*1.732)*v3d.s,1)
                property var pp: Qt.vector4d(rightControl.px,rightControl.py,rightControl.pz,1)
                property var pn: TF.translatePR(p,leftControl.ax,leftControl.ay,leftControl.az,p1.position.x,p1.position.y,p1.position.z)
                eulerRotation: TF.rotateP2R(r21.b,p,pp,leftControl.ax,leftControl.ay,leftControl.az,leftControl.dx,leftControl.dy,leftControl.dz)
                z: pn.z
                x: pn.x
                y: pn.y
                CustomModel{
                    modelSource: "meshes/R22.mesh"
                    scaleValue: v3d.s
                }
            }
            Node {
                id: r31
                property var b: Qt.vector3d(x,y,z)
                eulerRotation: TF.rotatePR(b,r32.p,r32.pp,leftControl.ax,leftControl.ay,leftControl.az,leftControl.dx,leftControl.dy,leftControl.dz)
                x: 140*v3d.s
                y: 0
                z: -600*v3d.s
                CustomModel{
                    modelSource: "meshes/R31.mesh"
                    scaleValue: v3d.s
                }
            }

            Node {
                id: r32
                property var p: Qt.vector4d((300*1.732-75)*v3d.s,0,(-300-75*1.732)*v3d.s,1)
                property var pp: Qt.vector4d(rightControl.px,rightControl.py,rightControl.pz,1)
                property var pn: TF.translatePR(p,leftControl.ax,leftControl.ay,leftControl.az,p1.position.x,p1.position.y,p1.position.z)
                eulerRotation: TF.rotatePR(r31.b,p,pp,leftControl.ax,leftControl.ay,leftControl.az,leftControl.dx,leftControl.dy,leftControl.dz)
                z: pn.z
                x: pn.x
                y: pn.y
                CustomModel{
                    modelSource: "meshes/R32.mesh"
                    scaleValue: v3d.s
                }
            }
            Node {
                id: r41
                property var b: Qt.vector3d(x,y,z)
                eulerRotation: TF.rotatePR(b,r42.p,r42.pp,leftControl.ax,leftControl.ay,leftControl.az,leftControl.dx,leftControl.dy,leftControl.dz)
                x: -140*v3d.s
                y: 0
                z: -600*v3d.s
                CustomModel{
                    modelSource: "meshes/R41.mesh"
                    scaleValue: v3d.s
                }
            }

            Node {
                id: r42
                property var p: Qt.vector4d((-300-75*1.732)*v3d.s,0,(-300*1.732+75)*v3d.s,1)
                property var pp: Qt.vector4d(rightControl.px,rightControl.py,rightControl.pz,1)
                property var pn: TF.translatePR(p,leftControl.ax,leftControl.ay,leftControl.az,p1.position.x,p1.position.y,p1.position.z)
                eulerRotation: TF.rotatePR(r41.b,p,pp,leftControl.ax,leftControl.ay,leftControl.az,leftControl.dx,leftControl.dy,leftControl.dz)
                z: pn.z
                x: pn.x
                y: pn.y
                CustomModel{
                    modelSource: "meshes/R42.mesh"
                    scaleValue: v3d.s
                }
            }
            Node {
                id: r51
                property var b: Qt.vector3d(x,y,z)
                eulerRotation: TF.rotateP2R(b,r52.p,r52.pp,leftControl.ax,leftControl.ay,leftControl.az,leftControl.dx,leftControl.dy,leftControl.dz)
                x: (-300*1.732-70)*v3d.s
                y: 0
                z: (300-70*1.732)*v3d.s
                CustomModel{
                    modelSource: "meshes/R51.mesh"
                    scaleValue: v3d.s
                }
            }

            Node {
                id: r52
                property var p: Qt.vector4d((-300*1.732-75)*v3d.s,0,(-300+75*1.732)*v3d.s,1)
                property var pp: Qt.vector4d(rightControl.px,rightControl.py,rightControl.pz,1)
                property var pn: TF.translatePR(p,leftControl.ax,leftControl.ay,leftControl.az,p1.position.x,p1.position.y,p1.position.z)
                eulerRotation: TF.rotateP2R(r51.b,p,pp,leftControl.ax,leftControl.ay,leftControl.az,leftControl.dx,leftControl.dy,leftControl.dz)
                z: pn.z
                x: pn.x
                y: pn.y
                CustomModel{
                    modelSource: "meshes/R52.mesh"
                    scaleValue: v3d.s
                }
            }
            Node {
                id: r61
                property var b: Qt.vector3d(x,y,z)
                eulerRotation: TF.rotatePR(b,r62.p,r62.pp,leftControl.ax,leftControl.ay,leftControl.az,leftControl.dx,leftControl.dy,leftControl.dz)
                x: (-300*1.732+70)*v3d.s
                y: 0
                z: (300+70*1.732)*v3d.s
                CustomModel{
                    modelSource: "meshes/R61.mesh"
                    scaleValue: v3d.s
                }
            }

            Node {
                id: r62
                property var p: Qt.vector4d(-150*v3d.s,0,600*v3d.s,1)
                property var pp: Qt.vector4d(rightControl.px,rightControl.py,rightControl.pz,1)
                property var pn: TF.translatePR(p,leftControl.ax,leftControl.ay,leftControl.az,p1.position.x,p1.position.y,p1.position.z)
                eulerRotation: TF.rotatePR(r61.b,p,pp,leftControl.ax,leftControl.ay,leftControl.az,leftControl.dx,leftControl.dy,leftControl.dz)
                z: pn.z
                x: pn.x
                y: pn.y
                CustomModel{
                    modelSource: "meshes/R62.mesh"
                    scaleValue: v3d.s
                }
            }

            Node{
                id: xAxis
                eulerRotation: Qt.vector3d(0, 0, 90)
                position: Qt.vector3d(100, 0, 0)
                Model {
                    source: "#Cylinder"
                    scale: Qt.vector3d(0.03, 2, 0.03)
                    materials: PrincipledMaterial {
                        baseColor: "red"
                    }
                }
            }
            Node{
                id: yAxis
                position: Qt.vector3d(0, 100, 0)
                Model {
                    source: "#Cylinder"
                    scale: Qt.vector3d(0.03, 2, 0.03)
                    materials: PrincipledMaterial {
                        baseColor: "green"
                    }
                }
            }
            Node{
                id: zAxis
                eulerRotation: Qt.vector3d(90, 0, 0)
                position: Qt.vector3d(0, 0, 100)
                Model {
                    source: "#Cylinder"
                    scale: Qt.vector3d(0.03, 2, 0.03)
                    materials: PrincipledMaterial {
                        baseColor: "blue"
                    }
                }
            }
            Node{
                eulerRotation: Qt.vector3d(leftControl.ax, leftControl.ay, leftControl.az)
                position: Qt.vector3d(leftControl.dx+rightControl.px, leftControl.dy+rightControl.py+17, leftControl.dz+rightControl.pz)
                Node{
                    id: pxAxis
                    eulerRotation: Qt.vector3d(0, 0, 90)
                    position: Qt.vector3d(100, 0, 0)
                    Model {
                        source: "#Cylinder"
                        scale: Qt.vector3d(0.03, 2, 0.03)
                        materials: PrincipledMaterial {
                            baseColor: "red"
                        }
                    }
                }
                Node{
                    id: pyAxis
                    position: Qt.vector3d(0, 100, 0)
                    Model {
                        source: "#Cylinder"
                        scale: Qt.vector3d(0.03, 2, 0.03)
                        materials: PrincipledMaterial {
                            baseColor: "green"
                        }
                    }
                }
                Node{
                    id: pzAxis
                    eulerRotation: Qt.vector3d(90, 0, 0)
                    position: Qt.vector3d(0, 0, 100)
                    Model {
                        source: "#Cylinder"
                        scale: Qt.vector3d(0.03, 2, 0.03)
                        materials: PrincipledMaterial {
                            baseColor: "blue"
                        }
                    }
                }
            }
        }
    }
}
