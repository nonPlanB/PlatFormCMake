#ifndef SERVICEWIDGET_H
#define SERVICEWIDGET_H

#include <QObject>
#include <QTcpServer>
#include <QTcpSocket>

class ServiceWidget : public QObject
{
    Q_OBJECT
public:
    explicit ServiceWidget(QObject *parent = nullptr);

signals:
    void otherIpAddressUpdated(const QString &ipAddress);
    void dataReceived(const QString &data);

private:
    QTcpServer *tcpServer;
    QTcpSocket *tcpSocket;
};

#endif // SERVICEWIDGET_H
