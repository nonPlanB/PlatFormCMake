// Copyright (C) 2019 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR BSD-3-Clause

#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QtQuick3D/qquick3d.h>
#include "servicewidget.h"
#include "clientwidget.h"
#include <QNetworkInterface>
#include <QQmlContext>

//获取自身ip
QString getLocalIpAddress() {
    foreach (const QHostAddress &address, QNetworkInterface::allAddresses()) {
        if (address.protocol() == QAbstractSocket::IPv4Protocol && address != QHostAddress(QHostAddress::LocalHost)) {
            return address.toString();
        }
    }
    return QString();
}

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QSurfaceFormat::setDefaultFormat(QQuick3D::idealSurfaceFormat(4));
    qputenv("QT_QUICK_CONTROLS_STYLE", "Basic");

    QQmlApplicationEngine engine;

    ServiceWidget sw;
    ClientWidget cw;

    // 暴露给QML
    engine.rootContext()->setContextProperty("serviceWidget", &sw);
    engine.rootContext()->setContextProperty("clientWidget", &cw);
    engine.rootContext()->setContextProperty("localIpAddress", getLocalIpAddress());

    engine.load(QUrl(QStringLiteral("qrc:/main.qml")));
    if (engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}
