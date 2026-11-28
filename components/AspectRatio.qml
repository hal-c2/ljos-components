// Something kept to a shape, as shadcn/ui's aspect-ratio: its height
// follows its width at `ratio`, width over height, so a picture, a video or
// a map keeps its shape as the layout gives it more or less room. What is
// in it fills it and is cut at its edges.
//
//     AspectRatio {
//         width: parent.width
//         ratio: 16 / 9
//         Image { anchors.fill: parent; source: url("photo.jpg"); fillMode: Image.PreserveAspectCrop }
//     }
//
// Setting `height` yourself lets go of the shape; a layout that sizes it by
// width (a Column, a Flow) keeps it.
//
// DECISION: no rounded corners: a clip is square, so a radius here would
// round nothing that is in it.
import Ljos.Ui

Item {
    id: frame

    // Width over height: 16 / 9, 4 / 3, 1 for a square.
    property real ratio: 1
    default property alias content: inside.data

    // A ratio of nothing or less is taken as a square, so the height is
    // never infinite or negative.
    readonly property real shape: ratio > 0 ? ratio : 1

    implicitWidth: 240
    implicitHeight: width / shape
    height: width / shape
    clip: true

    Item {
        id: inside
        anchors.fill: parent
    }
}
