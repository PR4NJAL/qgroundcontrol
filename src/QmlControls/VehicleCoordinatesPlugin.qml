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
import QtQuick.Layouts

import QGroundControl
import QGroundControl.ScreenTools
import QGroundControl.Palette
import QGroundControl.Controls
import QGroundControl.FlightMap

Item {
    property var customCommandWidgetList: [
        {
            "title": "Vehicle Coordinates",
            "qmlSource": "VehicleCoordinatesWidget.qml",
            "icon": "qrc:/qmlimages/Gps.svg"
        }
    ]
}
