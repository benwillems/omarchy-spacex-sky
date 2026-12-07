import QtQuick
import qs.Commons
import qs.Ui

// Compact city pill. Click the name to filter, click the star for alerts.
Rectangle {
  id: root

  property var site: null
  property bool selected: false

  signal favoriteToggled(string siteId)
  signal filterRequested(string siteId)

  readonly property bool fav: !!(site && site.favorite === true)
  readonly property color fg: Color.popups.text
  readonly property color accent: Color.accent
  readonly property color muted: Qt.rgba(fg.r, fg.g, fg.b, 0.62)
  readonly property string label: site ? (site.short || site.label || "") : ""

  implicitHeight: Style.space(30)
  implicitWidth: row.implicitWidth + Style.space(18)
  radius: height / 2
  color: selected ? Qt.rgba(accent.r, accent.g, accent.b, 0.22)
                  : Qt.rgba(fg.r, fg.g, fg.b, 0.06)
  border.width: 1
  border.color: selected ? accent : Qt.rgba(fg.r, fg.g, fg.b, 0.16)

  Row {
    id: row
    anchors.centerIn: parent
    spacing: Style.space(5)

    Text {
      id: starMark
      text: root.fav ? "★" : "☆"
      color: root.fav ? root.accent : root.muted
      font.family: Style.font.family
      font.pixelSize: Style.font.bodySmall

      MouseArea {
        id: starHit
        anchors.fill: parent
        anchors.margins: -6
        cursorShape: Qt.PointingHandCursor
        hoverEnabled: true
        onClicked: if (root.site) root.favoriteToggled(root.site.id)

        PanelToolTip {
          visible: starHit.containsMouse
          text: {
            if (!root.site) return ""
            var name = root.site.name || root.site.short || ""
            return root.fav ? ("Stop alerts for " + name) : ("Alert me for " + name)
          }
          fontFamily: Style.font.family
        }
      }
    }

    Text {
      text: root.label
      textFormat: Text.PlainText
      color: root.selected ? root.accent : root.fg
      font.family: Style.font.family
      font.pixelSize: Style.font.bodySmall
      font.bold: root.selected
    }
  }

  MouseArea {
    id: hit
    anchors.fill: parent
    cursorShape: Qt.PointingHandCursor
    hoverEnabled: true
    z: -1
    onClicked: if (root.site) root.filterRequested(root.site.id)

    PanelToolTip {
      visible: hit.containsMouse
      text: {
        if (!root.site) return ""
        var name = root.site.name || root.site.short || "this city"
        return root.selected ? "Show all launches" : ("Show launches from " + name)
      }
      fontFamily: Style.font.family
    }
  }
}
