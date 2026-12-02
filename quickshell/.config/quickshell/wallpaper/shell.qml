import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import QtQuick
import Qt.labs.folderlistmodel

PanelWindow {
    id: win

    readonly property string wallDir: Quickshell.env("HOME") + "/Imagens/wallpaper"

    readonly property int previewLimit: 16 * 1024 * 1024

    anchors { top: true; bottom: true; left: true; right: true }
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    WlrLayershell.namespace: "quickshell-wallpaper"
    color: Qt.rgba(0, 0, 0, 0)

    function apply(path) {
        if (!path)
            return
        Quickshell.execDetached(["waypaper", "--wallpaper", path])
        Qt.quit()
    }

    function applyCurrent() {
        if (grid.currentIndex >= 0)
            win.apply(grid.model.get(grid.currentIndex, "filePath"))
    }

    MouseArea {
        anchors.fill: parent
        onClicked: Qt.quit()
    }

    Rectangle {
        id: dialog
        readonly property int pad: 28
        anchors.centerIn: parent
        width: Math.min(parent.width - 80, 980)
        height: Math.min(parent.height - 80, 620)
        radius: 30
        color: Qt.rgba(0, 0, 0, 0.85)
        border.width: 3
		border.color: Qt.rgba(255,255,255)

        MouseArea { anchors.fill: parent }

        GridView {
            id: grid
            x: dialog.pad
            y: dialog.pad
            width: parent.width - dialog.pad * 2
            height: parent.height - y - dialog.pad

            clip: true
            focus: true
            keyNavigationEnabled: true
            currentIndex: 0
            boundsBehavior: Flickable.StopAtBounds
            cellWidth: Math.floor(width / 3)
            cellHeight: Math.round(cellWidth * 9 / 16)

            Component.onCompleted: forceActiveFocus()

            model: FolderListModel {
                folder: "file://" + win.wallDir
                nameFilters: [
                    "*.jpg", "*.jpeg", "*.png", "*.webp",
                    "*.JPG", "*.JPEG", "*.PNG", "*.WEBP"
                ]
                showDirs: false
                showHidden: false
                sortField: FolderListModel.Name
            }

            delegate: Item {
                id: cell
                required property string fileName
                required property string filePath
                required property url fileUrl
                required property var fileSize
                required property int index

                width: grid.cellWidth
                height: grid.cellHeight

                readonly property bool current: GridView.isCurrentItem
                readonly property bool big: fileSize > win.previewLimit
                readonly property int thumbRadius: 14

                ClippingRectangle {
                    id: thumb
                    anchors.fill: parent
                    anchors.margins: 6
                    radius: cell.thumbRadius
                    color: "transparent"

                    Image {
                        id: img
                        anchors.fill: parent
                        source: cell.big ? "" : cell.fileUrl
                        sourceSize: Qt.size(grid.cellWidth, grid.cellHeight)
                        fillMode: Image.PreserveAspectCrop
                        asynchronous: true
                    }
                }

                Rectangle {
                    anchors.fill: thumb
                    radius: cell.thumbRadius
                    visible: cell.big || img.status === Image.Error
                    color: Qt.rgba(1, 1, 1, 0.06)

                    Text {
                        anchors.centerIn: parent
                        width: parent.width - 20
                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                        color: Qt.rgba(1, 1, 1, 0.7)
                        font.pixelSize: 12
                        text: "Prévia indisponível\n" + cell.fileName
                    }
                }

                Rectangle {
                    anchors.fill: thumb
                    radius: cell.thumbRadius
                    color: "transparent"
                    border.width: cell.current ? 3 : 1
                    border.color: cell.current ? "#ffffff"
                        : (mouse.containsMouse ? Qt.rgba(1, 1, 1, 0.6)
                                               : Qt.rgba(1, 1, 1, 0.12))
                }

                MouseArea {
                    id: mouse
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        grid.currentIndex = cell.index
                        win.apply(cell.filePath)
                    }
                }
            }

            Keys.onReturnPressed: win.applyCurrent()
            Keys.onEnterPressed: win.applyCurrent()
            Keys.onEscapePressed: Qt.quit()
        }
    }
}
