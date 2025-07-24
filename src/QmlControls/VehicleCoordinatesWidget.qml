/****************************************************************************
 *
 * (c) 2009-2020 QGROUNDCONTROL PROJECT <http://www.qgroundcontrol.org>
 *
 * QGroundControl is licensed according to the terms in the file
 * COPYING.md in the root of the source code directory.
 *
 ****************************************************************************/

import QtQuick
import QtQuick.Controls
import QtLocation
import QtPositioning
import QtQuick.Layouts

import QGroundControl
import QGroundControl.ScreenTools
import QGroundControl.Palette
import QGroundControl.Controls
import QGroundControl.FlightMap

Rectangle {
    id: root
    width: 300
    height: 80
    color: qgcPal.window
    border.color: qgcPal.text
    border.width: 1
    radius: 4

    property var activeVehicle: QGroundControl.multiVehicleManager.activeVehicle

    QGCPalette {
        id: qgcPal
        colorGroupEnabled: enabled
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 5

        Text {
            text: "Vehicle Coordinates"
            font.pointSize: ScreenTools.defaultFontPointSize
            font.bold: true
            color: qgcPal.text
            Layout.alignment: Qt.AlignHCenter
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 10

            Column {
                Layout.fillWidth: true
                Text {
                    text: "Latitude:"
                    font.pointSize: ScreenTools.smallFontPointSize
                    color: qgcPal.text
                }
                Text {
                    text: activeVehicle ? activeVehicle.coordinate.latitude.toFixed(7) : "N/A"
                    font.pointSize: ScreenTools.defaultFontPointSize
                    font.family: ScreenTools.fixedFontFamily
                    color: qgcPal.text
                }
            }

            Column {
                Layout.fillWidth: true
                Text {
                    text: "Longitude:"
                    font.pointSize: ScreenTools.smallFontPointSize
                    color: qgcPal.text
                }
                Text {
                    text: activeVehicle ? activeVehicle.coordinate.longitude.toFixed(7) : "N/A"
                    font.pointSize: ScreenTools.defaultFontPointSize
                    font.family: ScreenTools.fixedFontFamily
                    color: qgcPal.text
                }
            }
        }

        Text {
            text: activeVehicle ? "Connected" : "No Vehicle Connected"
            font.pointSize: ScreenTools.smallFontPointSize
            color: activeVehicle ? "green" : "red"
            Layout.alignment: Qt.AlignHCenter
        }
    }
}
