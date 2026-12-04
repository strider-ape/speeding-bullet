import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

// Hover card for the panel widget: today's data usage from vnStat.
Item {
    id: tip

    // ── Inputs ────────────────────────────────────────────────────────────
    property bool  available:     false   // vnStat returned usable data
    property real  uploadBytes:   0
    property real  downloadBytes: 0
    property real  updatedMs:     0       // when vnStat last saved, epoch ms
    property var   formatBytes:   function(b) { return b + " B" }
    property string numberFont:   ""

    readonly property int pad: Kirigami.Units.largeSpacing

    implicitWidth:  Math.max(Kirigami.Units.gridUnit * 13, layout.implicitWidth) + pad * 2
    implicitHeight: layout.implicitHeight + pad * 2

    ColumnLayout {
        id: layout
        anchors.fill: parent
        anchors.margins: tip.pad
        spacing: Kirigami.Units.smallSpacing

        // ── Header ───────────────────────────────────────────────────────
        Kirigami.Heading {
            text: "Today's Usage"
            level: 4
            font.weight: Font.DemiBold
        }

        Kirigami.Separator {
            Layout.fillWidth: true
            Layout.topMargin: Kirigami.Units.smallSpacing
            Layout.bottomMargin: Kirigami.Units.smallSpacing
        }

        // ── Usage rows (same order as the panel: upload, then download) ──
        GridLayout {
            visible: tip.available
            Layout.fillWidth: true
            columns: 3
            columnSpacing: Kirigami.Units.smallSpacing
            rowSpacing: Kirigami.Units.smallSpacing

            Text {
                text: "↑"
                color: Kirigami.Theme.positiveTextColor
                font.pixelSize: valueSize.font.pixelSize
            }
            Text {
                text: "Upload"
                color: Kirigami.Theme.disabledTextColor
                font: Kirigami.Theme.defaultFont
                Layout.fillWidth: true
            }
            Text {
                text: tip.formatBytes(tip.uploadBytes)
                color: Kirigami.Theme.textColor
                font.family: tip.numberFont
                font.pixelSize: valueSize.font.pixelSize
                font.weight: Font.Medium
                font.features: { "tnum": 1 }
                Layout.alignment: Qt.AlignRight
            }

            Text {
                text: "↓"
                color: Kirigami.Theme.positiveTextColor
                font.pixelSize: valueSize.font.pixelSize
            }
            Text {
                text: "Download"
                color: Kirigami.Theme.disabledTextColor
                font: Kirigami.Theme.defaultFont
                Layout.fillWidth: true
            }
            Text {
                id: valueSize
                text: tip.formatBytes(tip.downloadBytes)
                color: Kirigami.Theme.textColor
                font.family: tip.numberFont
                font.pixelSize: Kirigami.Theme.defaultFont.pixelSize > 0
                                ? Kirigami.Theme.defaultFont.pixelSize
                                : Math.round(Kirigami.Theme.defaultFont.pointSize * 4 / 3)
                font.weight: Font.Medium
                font.features: { "tnum": 1 }
                Layout.alignment: Qt.AlignRight
            }

            // Total, set apart by a hairline
            Kirigami.Separator {
                Layout.columnSpan: 3
                Layout.fillWidth: true
                opacity: 0.5
            }

            Item { implicitWidth: 1 }
            Text {
                text: "Total"
                color: Kirigami.Theme.textColor
                font: Kirigami.Theme.defaultFont
                Layout.fillWidth: true
            }
            Text {
                text: tip.formatBytes(tip.uploadBytes + tip.downloadBytes)
                color: Kirigami.Theme.textColor
                font.family: tip.numberFont
                font.pixelSize: valueSize.font.pixelSize
                font.weight: Font.DemiBold
                font.features: { "tnum": 1 }
                Layout.alignment: Qt.AlignRight
            }
        }

        // ── Empty state ──────────────────────────────────────────────────
        Text {
            visible: !tip.available
            Layout.fillWidth: true
            Layout.maximumWidth: Kirigami.Units.gridUnit * 13
            wrapMode: Text.Wrap
            text: "No usage data yet. Daily totals need vnStat installed and its service running."
            color: Kirigami.Theme.disabledTextColor
            font: Kirigami.Theme.defaultFont
        }

        // ── Footer: data freshness ───────────────────────────────────────
        Text {
            visible: tip.available && tip.updatedMs > 0
            Layout.topMargin: Kirigami.Units.smallSpacing
            text: "Updated " + new Date(tip.updatedMs).toLocaleTimeString(Qt.locale(), Locale.ShortFormat) + " · vnStat"
            color: Kirigami.Theme.disabledTextColor
            font: Kirigami.Theme.smallFont
        }
    }
}
