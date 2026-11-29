// Where short notices show: a stack of Toasts in a corner of the window,
// over everything, that takes no keyboard and leaves the page usable.
// shadcn's sonner, daisyUI's toast. Put one in the window and call
// `show()` from anywhere that can see it:
//
//     Toaster { id: toaster; position: "bottom-right" }
//     Button { text: t`Save`; onClicked: toaster.show(t`Saved`, t`Your note is safe.`, "success") }
//
// Each notice goes by itself after `duration`, and every one waits while
// the pointer is over the stack or the keyboard is on one of its buttons.
// A screen reader reads each politely, as a status, as it comes.
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls as C
import Ljos.Models
import Ljos.Layout

Item {
    id: toaster

    // The corner, or the middle of the top or bottom edge: "top-left",
    // "top-center", "top-right", "bottom-left", "bottom-center",
    // "bottom-right".
    property string position: "bottom-right"
    // How long a notice stays, in milliseconds, unless it is given its own.
    property int duration: 4000
    // How many show at once; older ones go to make room.
    property int limit: 3
    // Space between the stack and the window's edges.
    property real margin: 16

    // What each notice is made from. A using file gives its own Toast,
    // which takes the roles it needs (noticeKey, noticeTitle, noticeText,
    // noticeColor, noticeAction, noticeDuration, noticeLeaving), sets its
    // own width and `held`, and calls `drop(key)` once it has gone.
    property Component delegate: Toast {
        required property int noticeKey
        required property string noticeTitle
        required property string noticeText
        required property string noticeColor
        required property string noticeAction
        required property int noticeDuration
        required property bool noticeLeaving
        objectName: "toast" + noticeKey
        key: noticeKey
        title: noticeTitle
        description: noticeText
        color: noticeColor
        action: noticeAction
        duration: noticeDuration
        width: stack.width
        held: toaster.held
        onActed: toaster.acted(key, action)
        onGone: toaster.drop(key)
        onNoticeLeavingChanged: if (noticeLeaving) leave()
        Connections {
            target: toaster
            function onReachedChanged() {
                if (toaster.reached === noticeKey) {
                    reach()
                    toaster.reached = 0
                }
            }
        }
    }

    // An action on a notice was pressed: which notice, and what it said.
    signal acted(int key, string action)

    // The key that takes the keyboard to the newest notice, as sonner's
    // Alt+T: a notice takes no keyboard as it comes, so this is how one
    // gets to its buttons without a pointer.
    property string hotkey: "Alt+T"

    readonly property int count: notices.count
    readonly property bool held: hover.hovered
    readonly property bool atTop: position.startsWith("top")
    readonly property real roomWidth: stack.Window.width
    readonly property real roomHeight: stack.Window.height

    property int next: 1
    // The notice the hotkey asked to take the keyboard; 0 none.
    property int reached: 0

    Shortcut {
        sequence: toaster.hotkey
        enabled: notices.count > 0
        onActivated: {
            const row = notices.get(toaster.atTop ? 0 : notices.count - 1)
            if (typeof row === "object" && row !== null && "noticeKey" in row && typeof row.noticeKey === "number")
                toaster.reached = row.noticeKey
        }
    }

    // Shows a notice and gives back its key, for `dismiss()`. `color` is
    // `base`, `info`, `success`, `warning` or `error`; `duration` 0 keeps
    // it until it is closed, -1 takes the Toaster's.
    function show(title: string, description: string = "", color: string = "base", action: string = "", duration: int = -1): int {
        const key = next
        next = next + 1
        const row = {
            noticeKey: key,
            noticeTitle: title,
            noticeText: description,
            noticeColor: color,
            noticeAction: action,
            noticeDuration: duration < 0 ? toaster.duration : duration,
            noticeLeaving: false
        }
        // The newest is nearest the edge it stacks from.
        if (atTop)
            notices.insert(0, row)
        else
            notices.append(row)
        while (notices.count > limit)
            notices.remove(atTop ? notices.count - 1 : 0)
        if (!shelf.opened)
            shelf.open()
        return key
    }

    // Lets a notice go, as its close button does.
    function dismiss(key: int) {
        const i = find(key)
        if (i >= 0)
            notices.setProperty(i, "noticeLeaving", true)
    }

    // Where the notice with this key is in the stack, or -1.
    function find(key: int): int {
        for (let i = 0; i < notices.count; i++) {
            const row = notices.get(i)
            if (typeof row === "object" && row !== null && "noticeKey" in row && row.noticeKey === key)
                return i
        }
        return -1
    }

    function drop(key: int) {
        const i = find(key)
        if (i >= 0)
            notices.remove(i)
        if (notices.count === 0)
            shelf.close()
    }

    ListModel {
        id: notices
        ListElement { noticeKey: 0; noticeTitle: ""; noticeText: ""; noticeColor: "base"; noticeAction: ""; noticeDuration: 0; noticeLeaving: false }
        Component.onCompleted: clear()
    }

    C.Popup {
        id: shelf
        objectName: "shelf"
        parent: C.Overlay.overlay
        modal: false
        focus: false
        closePolicy: C.Popup.NoAutoClose
        padding: 0
        width: Math.min(356, toaster.roomWidth - 2 * toaster.margin)
        x: toaster.position.endsWith("left") ? toaster.margin
            : toaster.position.endsWith("right") ? toaster.roomWidth - width - toaster.margin
            : (toaster.roomWidth - width) / 2
        y: toaster.atTop ? toaster.margin : toaster.roomHeight - height - toaster.margin

        background: Item {}
        contentItem: Column {
            id: stack
            spacing: 8

            Hover { id: hover }

            Repeater {
                model: notices
                delegate: toaster.delegate
            }
        }
    }
}
