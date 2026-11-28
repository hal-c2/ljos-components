// A month of days to pick one from: the month's name between Previous and
// Next, the days of the week in the locale's order, and six weeks of days
// (calendar.ts does the date math). Tab reaches the days; the arrows move
// by a day or a week, Page Up and Down by a month (with Shift a year),
// Home and End to the ends of the week, and Return or Space picks. Right
// to left, the week runs from the right, Previous is at the right pointing
// right, and Left goes on a day, as the grid is drawn. A screen reader hears a table named for the month, each day a button
// named by its full date, the picked one selected and today described so.
//
//     Calendar {
//         selected: ({ year: 2026, month: 3, day: 15 })
//         onPicked: (date: C.PlainDate) => selected = date
//     }
import Ljos.Ui
import Ljos.Core
import Ljos.Design
import Ljos.Controls
import Ljos.Layout
import "look.ts" as L
import "calendar.ts" as C

Column {
    id: calendar

    property C.PlainDate selected: C.none
    // Ljós has no clock to read today from: the app gives it, and the
    // calendar marks it and opens on its month.
    property C.PlainDate today: C.none
    // The month shown: the picked day's, else today's.
    property int year: !C.isNone(selected) ? selected.year : !C.isNone(today) ? today.year : 2026
    property int month: !C.isNone(selected) ? selected.month : !C.isNone(today) ? today.month : 1
    property L.Size size: "md"
    // Laid out right to left. A child that inherits LayoutMirroring reads
    // its own `enabled` as false, so whoever holds the calendar (DatePicker)
    // passes its own mirroring in.
    property bool mirrored: LayoutMirroring.enabled
    // A click, Return or Space on a day.
    signal picked(date: C.PlainDate)

    // The day the keyboard is on; the month shown follows it.
    property C.PlainDate cursor: C.none
    onCursorChanged: {
        if (!C.isNone(cursor) && (cursor.year !== year || cursor.month !== month)) {
            year = cursor.year
            month = cursor.month
        }
    }

    readonly property int firstDay: Locale.current.firstDayOfWeek % 7
    readonly property C.Names names: ({
        months: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11].map((i: number) => Locale.current.monthName(i, Locale.LongFormat)),
        shortMonths: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11].map((i: number) => Locale.current.monthName(i, Locale.ShortFormat)),
        days: [0, 1, 2, 3, 4, 5, 6].map((i: number) => Locale.current.dayName(i, Locale.LongFormat)),
        shortDays: [0, 1, 2, 3, 4, 5, 6].map((i: number) => Locale.current.dayName(i, Locale.ShortFormat)),
    })
    readonly property string pattern: Locale.current.dateFormat(Locale.LongFormat)
    readonly property string title: `${Locale.current.standaloneMonthName(month - 1, Locale.LongFormat)} ${year}`
    readonly property list<C.PlainDate> days: C.grid(year, month, firstDay)
    readonly property real cell: L.fieldHeight(size) - 4

    // Where the column `i` of the week (0 the week's first day) is drawn.
    function column(i: int): real {
        return (calendar.mirrored ? 6 - i : i) * calendar.cell
    }

    // The keyboard onto the days: the picked day when it shows, else
    // today's when it shows, else the month's first.
    function focusDays(): void {
        const shown = (d: C.PlainDate): boolean => d.year === calendar.year && d.month === calendar.month
        calendar.cursor = shown(calendar.selected) ? calendar.selected
            : shown(calendar.today) ? calendar.today
            : { year: calendar.year, month: calendar.month, day: 1 }
        grid.forceActiveFocus()
    }

    function turn(by: int): void {
        const to = C.addMonths({ year: calendar.year, month: calendar.month, day: 1 }, by)
        calendar.year = to.year
        calendar.month = to.month
        if (!C.isNone(calendar.cursor))
            calendar.cursor = C.addMonths(calendar.cursor, by)
    }

    function pick(date: C.PlainDate): void {
        calendar.cursor = date
        calendar.picked(date)
    }

    spacing: 8
    width: 7 * cell

    Item {
        width: calendar.width
        height: calendar.cell

        AbstractButton {
            id: previous
            objectName: "previous month"
            x: calendar.mirrored ? parent.width - width : 0
            width: calendar.cell
            height: calendar.cell
            focusPolicy: FocusPolicy.Strong
            hoverEnabled: true
            onClicked: calendar.turn(-1)
            Keys.onReturnPressed: previous.clicked()
            Accessible.role: Accessible.Button
            Accessible.name: t`Previous month`
            background: Rectangle {
                radius: Look.radiusField
                fill: previous.hovered ? Look.base200 : Look.base100
                border.width: previous.visualFocus ? 2 : Look.border
                border.color: previous.visualFocus ? Look.focusRing : Look.base300
            }
            contentItem: Item {
                Glyph { objectName: "previous month mark"; anchors.centerIn: parent; name: calendar.mirrored ? "chevron-right" : "chevron-left"; size: L.iconSize(calendar.size); color: Look.baseContent }
            }
        }

        Text {
            anchors.centerIn: parent
            text: calendar.title
            color: Look.baseContent
            font.size: L.fontSize(calendar.size)
            font.weight: Font.DemiBold
            Accessible.role: Accessible.StaticText
            Accessible.name: text
        }

        AbstractButton {
            id: next
            objectName: "next month"
            x: calendar.mirrored ? 0 : parent.width - width
            width: calendar.cell
            height: calendar.cell
            focusPolicy: FocusPolicy.Strong
            hoverEnabled: true
            onClicked: calendar.turn(1)
            Keys.onReturnPressed: next.clicked()
            Accessible.role: Accessible.Button
            Accessible.name: t`Next month`
            background: Rectangle {
                radius: Look.radiusField
                fill: next.hovered ? Look.base200 : Look.base100
                border.width: next.visualFocus ? 2 : Look.border
                border.color: next.visualFocus ? Look.focusRing : Look.base300
            }
            contentItem: Item {
                Glyph { objectName: "next month mark"; anchors.centerIn: parent; name: calendar.mirrored ? "chevron-left" : "chevron-right"; size: L.iconSize(calendar.size); color: Look.baseContent }
            }
        }
    }

    Item {
        id: grid
        objectName: "days"
        width: calendar.width
        height: calendar.cell * 7
        activeFocusOnTab: true
        onActiveFocusChanged: if (activeFocus && C.isNone(calendar.cursor)) calendar.focusDays()

        Accessible.role: Accessible.Table
        Accessible.name: calendar.title

        Keys.onPressed: (event: KeyEvent) => {
            const shift = (event.modifiers & Modifier.Shift) !== 0
            const how: C.Move | "" = event.key === Key.Left ? "left"
                : event.key === Key.Right ? "right"
                : event.key === Key.Up ? "up"
                : event.key === Key.Down ? "down"
                : event.key === Key.PageUp ? (shift ? "yearUp" : "pageUp")
                : event.key === Key.PageDown ? (shift ? "yearDown" : "pageDown")
                : event.key === Key.Home ? "home"
                : event.key === Key.End ? "end"
                : ""
            if (how !== "") {
                const from = C.isNone(calendar.cursor) ? { year: calendar.year, month: calendar.month, day: 1 } : calendar.cursor
                calendar.cursor = C.move(from, how, calendar.firstDay, calendar.mirrored)
            } else if ((event.key === Key.Return || event.key === Key.Enter || event.key === Key.Space)
                       && !C.isNone(calendar.cursor)) {
                calendar.pick(calendar.cursor)
            } else {
                return
            }
            event.accepted = true
        }

        Repeater {
            model: C.weekdays(calendar.firstDay)

            Text {
                required property int modelData
                required property int index
                x: calendar.column(index)
                width: calendar.cell
                height: calendar.cell
                align: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: calendar.names.shortDays[modelData] ?? ""
                color: Look.muted
                font.size: L.fontSize("sm") - 1
                elide: Text.ElideRight
                Accessible.role: Accessible.ColumnHeader
                Accessible.name: calendar.names.days[modelData] ?? ""
            }
        }

        Repeater {
            model: calendar.days

            AbstractButton {
                id: day
                required property C.PlainDate modelData
                required property int index
                readonly property bool inMonth: modelData.month === calendar.month
                readonly property bool chosen: C.same(modelData, calendar.selected)
                readonly property bool isToday: C.same(modelData, calendar.today)
                readonly property bool current: grid.activeFocus && C.same(modelData, calendar.cursor)

                x: calendar.column(index % 7)
                y: (Math.floor(index / 7) + 1) * calendar.cell
                width: calendar.cell
                height: calendar.cell
                hoverEnabled: true
                focusPolicy: FocusPolicy.None
                onClicked: {
                    grid.forceActiveFocus()
                    calendar.pick(modelData)
                }

                Accessible.role: Accessible.Button
                Accessible.name: C.format(modelData, calendar.pattern, calendar.names)
                Accessible.description: isToday ? t`Today` : ""
                Accessible.selectable: true
                Accessible.selected: chosen

                background: Rectangle {
                    anchors.fill: parent
                    anchors.margins: 1
                    radius: Look.radiusField
                    fill: day.chosen ? Look.primary
                        : day.hovered || day.current ? Look.base200
                        : Look.base100
                    border.width: day.current ? 2 : day.isToday && !day.chosen ? Look.border : 0
                    border.color: day.current ? Look.focusRing : Look.base300
                    Behavior on fill { ColorAnimation { duration: Motion.enterSmallFrequent; easing.type: Easing.OutCubic } }
                }
                contentItem: Text {
                    align: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    text: `${day.modelData.day}`
                    color: day.chosen ? Look.primaryContent : day.inMonth ? Look.baseContent : Look.muted
                    opacity: day.inMonth || day.chosen ? 1 : 0.6
                    font.size: L.fontSize(calendar.size)
                    font.weight: day.isToday || day.chosen ? Font.DemiBold : Font.Normal
                    font.features: ({ "tnum": 1 })
                    Accessible.ignored: true
                }
            }
        }
    }
}
