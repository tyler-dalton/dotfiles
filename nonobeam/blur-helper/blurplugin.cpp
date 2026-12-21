#include <QObject>
#include <QQuickItem>
#include <QQuickWindow>
#include <QRegion>
#include <QQmlExtensionPlugin>
#include <qqml.h>
#include <KWindowEffects>

class BlurHelper : public QObject
{
    Q_OBJECT

public:
    using QObject::QObject;

    Q_INVOKABLE void apply(QQuickItem *item)
    {
        if (!item || !item->window())
            return;

        const QRect rect =
            item->mapRectToScene(item->boundingRect()).toAlignedRect();

        if (rect.isEmpty())
            return;

        KWindowEffects::enableBlurBehind(
            item->window(), true, QRegion(rect));
    }

    Q_INVOKABLE void clear(QQuickItem *item)
    {
        if (item && item->window())
            KWindowEffects::enableBlurBehind(item->window(), false);
    }
};

class ZeusDockBlurPlugin : public QQmlExtensionPlugin
{
    Q_OBJECT
    Q_PLUGIN_METADATA(IID QQmlExtensionInterface_iid)

public:
    void registerTypes(const char *uri) override
    {
        qmlRegisterType<BlurHelper>(uri, 1, 0, "BlurHelper");
    }
};

#include "blurplugin.moc"
