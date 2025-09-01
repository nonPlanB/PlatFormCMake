.pragma library
// var d1,d2,d3,d4,d5,d6,p;
//上杆位置
function translatePR(p, ax, ay, az, dx, dy, dz) {
    // 创建齐次变换矩阵t
    var t = Qt.matrix4x4();
    t.translate(Qt.vector3d(dx, dy, dz));
    t.rotate(ay, Qt.vector3d(0, 1, 0));
    t.rotate(ax, Qt.vector3d(1, 0, 0));
    t.rotate(az, Qt.vector3d(0, 0, 1));
    // P变换后的位置
    var a = t.times(p);
    var p1 = a.toVector3d();
    return p1;
}
//杆姿态
function rotatePR(b, p, pp, ax, ay, az, dx, dy, dz) {
    var t = Qt.matrix4x4();
    var t1 = Qt.matrix4x4();
    t.translate(Qt.vector3d(dx, dy, dz));//Qt6有所改变
    t.rotate(ay, Qt.vector3d(0, 1, 0));
    t.rotate(ax, Qt.vector3d(1, 0, 0));
    t.rotate(az, Qt.vector3d(0, 0, 1));
    t1.rotate(ay, Qt.vector3d(0, 1, 0));
    t1.rotate(ax, Qt.vector3d(1, 0, 0));
    t1.rotate(az, Qt.vector3d(0, 0, 1));
    var a = t.times(p);
    var pp1 = t1.times(pp)
    var d = a.plus(pp)
    var c = d.minus(pp1);
    var p1 = c.toVector3d();
    var a1 = b.minus(p1);
    var a2 = a1.normalized();
    var ja = Math.atan(a2.x/a2.z);
    var jb = Math.atan(-a2.y*Math.cos(ja)/a2.z);
    var jc = 0
    var a3 = Qt.vector3d(jb* (180 / Math.PI),ja* (180 / Math.PI),jc* (180 / Math.PI));
    return a3;
}
//姿态2
function rotateP2R(b, p, pp, ax, ay, az, dx, dy, dz) {
    var t = Qt.matrix4x4();
    var t1 = Qt.matrix4x4();
    t.translate(Qt.vector3d(dx, dy, dz));//Qt6有所改变
    t.rotate(ay, Qt.vector3d(0, 1, 0));
    t.rotate(ax, Qt.vector3d(1, 0, 0));
    t.rotate(az, Qt.vector3d(0, 0, 1));
    t1.rotate(ay, Qt.vector3d(0, 1, 0));
    t1.rotate(ax, Qt.vector3d(1, 0, 0));
    t1.rotate(az, Qt.vector3d(0, 0, 1));
    var a = t.times(p);
    var pp1 = t1.times(pp)
    var d = a.plus(pp)
    var c = d.minus(pp1);
    // var c = a.minus(pp1);
    var p1 = c.toVector3d();
    var a1 = b.minus(p1);
    var a2 = a1.normalized();
    var ja = Math.atan(a2.x/a2.z);
    var jb = Math.atan(-a2.y*Math.cos(ja)/a2.z);
    var jc = 0
    var a3 = Qt.vector3d(-jb* (180 / Math.PI),180+ja* (180 / Math.PI),jc* (180 / Math.PI));
    return a3;
}

function translateP(pp, ax, ay, az, dx, dy, dz) {
    var t = Qt.matrix4x4();
    t.rotate(ay, Qt.vector3d(0, 1, 0));
    t.rotate(ax, Qt.vector3d(1, 0, 0));
    t.rotate(az, Qt.vector3d(0, 0, 1));
    var a = t.times(pp);
    var d = Qt.vector3d(dx, dy, dz).plus(pp).minus(a)
    return d;
}
