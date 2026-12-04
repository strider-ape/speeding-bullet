import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.kcmutils as KCMUtils
import org.kde.kirigami as Kirigami

KCMUtils.SimpleKCM {
    id: page

    property alias cfg_fontSizeScale: sizeSlider.value
    property real cfg_fontSizeScaleDefault: 1.0

    // Same sizing math as the compact representation in main.qml,
    // so the preview matches what the panel will show.
    readonly property int previewPixelSize: Math.round(Kirigami.Units.gridUnit * 0.68 * sizeSlider.value)

    FontLoader {
        id: interFont
        source: Qt.resolvedUrl("../fonts/Inter-Regular.ttf")
    }

    Kirigami.FormLayout {

        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: "Panel Text"
        }

        // ── Text size ────────────────────────────────────────────────────
        ColumnLayout {
            Kirigami.FormData.label: "Size:"
            spacing: 0

            RowLayout {
                spacing: Kirigami.Units.smallSpacing

                QQC2.Slider {
                    id: sizeSlider
                    Layout.preferredWidth: Kirigami.Units.gridUnit * 14
                    from: 0.5
                    to: 2.0
                    stepSize: 0.1
                    snapMode: QQC2.Slider.SnapAlways
                    Accessible.name: "Panel text size"
                }

                QQC2.Label {
                    // Fixed width so the row doesn't shift as the value changes
                    Layout.preferredWidth: valueMetrics.advanceWidth
                    horizontalAlignment: Text.AlignRight
                    text: Math.round(sizeSlider.value * 100) + "%"
                    font.features: { "tnum": 1 }

                    TextMetrics {
                        id: valueMetrics
                        text: "200%"
                    }
                }

                QQC2.ToolButton {
                    icon.name: "edit-undo"
                    display: QQC2.AbstractButton.IconOnly
                    text: "Reset to default size"
                    // Always takes up space; just greys out at the default
                    enabled: Math.abs(sizeSlider.value - page.cfg_fontSizeScaleDefault) > 0.001
                    onClicked: sizeSlider.value = page.cfg_fontSizeScaleDefault

                    QQC2.ToolTip.text: text + " (100%)"
                    QQC2.ToolTip.visible: hovered
                    QQC2.ToolTip.delay: Kirigami.Units.toolTipDelay
                }
            }

            // Scale hints under the slider track
            RowLayout {
                Layout.preferredWidth: sizeSlider.width
                Layout.maximumWidth: sizeSlider.width
                QQC2.Label {
                    text: "Smaller"
                    font: Kirigami.Theme.smallFont
                    color: Kirigami.Theme.disabledTextColor
                }
                Item { Layout.fillWidth: true }
                QQC2.Label {
                    text: "Larger"
                    font: Kirigami.Theme.smallFont
                    color: Kirigami.Theme.disabledTextColor
                }
            }
        }

        // ── Live preview ─────────────────────────────────────────────────
        Rectangle {
            id: preview
            Kirigami.FormData.label: "Preview:"

            readonly property color lineColor: Qt.rgba(Kirigami.Theme.textColor.r,
                                                       Kirigami.Theme.textColor.g,
                                                       Kirigami.Theme.textColor.b, 0.15)

            // A strip roughly the shape of a panel, sized to the slider above it
            implicitWidth: Math.max(sizeSlider.width, previewGrid.implicitWidth + Kirigami.Units.largeSpacing * 4)
            implicitHeight: Math.max(Kirigami.Units.gridUnit * 3.5,
                                     previewGrid.implicitHeight + Kirigami.Units.largeSpacing * 3)
            radius: Kirigami.Units.cornerRadius
            color: Kirigami.Theme.alternateBackgroundColor
            border.color: lineColor
            border.width: 1

            Kirigami.Theme.colorSet: Kirigami.Theme.View
            Kirigami.Theme.inherit: false

            GridLayout {
                id: previewGrid
                anchors.centerIn: parent
                columns: 2
                columnSpacing: Kirigami.Units.smallSpacing / 2
                rowSpacing: 0

                QQC2.Label {
                    text: "↑"
                    font.pixelSize: page.previewPixelSize
                    color: Kirigami.Theme.positiveTextColor
                }
                QQC2.Label {
                    Layout.fillWidth: true
                    horizontalAlignment: Text.AlignRight
                    text: "1.24 MB/s"
                    font.family: interFont.name
                    font.pixelSize: page.previewPixelSize
                }

                QQC2.Label {
                    text: "↓"
                    font.pixelSize: page.previewPixelSize
                    color: Kirigami.Theme.positiveTextColor
                }
                QQC2.Label {
                    Layout.fillWidth: true
                    horizontalAlignment: Text.AlignRight
                    text: "18.6 MB/s"
                    font.family: interFont.name
                    font.pixelSize: page.previewPixelSize
                }
            }
        }

        QQC2.Label {
            Layout.maximumWidth: preview.width
            wrapMode: Text.Wrap
            text: "Changes the upload and download speeds shown in the panel. The usage popup keeps its own size."
            font: Kirigami.Theme.smallFont
            color: Kirigami.Theme.disabledTextColor
        }
    }
}
