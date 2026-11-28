import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 12

    Text {
        width: demo.width
        text: picked.selected.length === 0 ? t`Click a row, or Space on it, to select it.`
            : t`${picked.selected.length} selected`
        color: Look.muted
        font.size: 13
        wrap: Text.WordWrap
    }
    Table {
        id: picked
        width: Math.min(720, demo.width)
        height: 248
        label: t`Invoices`
        selection: "multiple"
        zebra: true
        columns: [
            { key: "invoice", title: t`Invoice`, sortable: true },
            { key: "status", title: t`Status`, sortable: true },
            { key: "method", title: t`Method` },
            { key: "amount", title: t`Amount`, sortable: true, align: "end", width: 96 },
        ]
        rows: [
            { invoice: "INV001", status: t`Paid`, method: t`Card`, amount: 250 },
            { invoice: "INV002", status: t`Pending`, method: "PayPal", amount: 150 },
            { invoice: "INV003", status: t`Unpaid`, method: t`Transfer`, amount: 350 },
            { invoice: "INV004", status: t`Paid`, method: t`Card`, amount: 450 },
            { invoice: "INV005", status: t`Paid`, method: "PayPal", amount: 550 },
            { invoice: "INV006", status: t`Pending`, method: t`Transfer`, amount: 200 },
            { invoice: "INV007", status: t`Unpaid`, method: t`Card`, amount: 300 },
            { invoice: "INV008", status: t`Paid`, method: t`Card`, amount: 125 },
        ]
    }
    Table {
        width: Math.min(480, demo.width)
        label: t`Shortcuts`
        size: "sm"
        pinned: false
        columns: [{ key: "action", title: t`Action` }, { key: "keys", title: t`Keys`, align: "end" }]
        rows: [
            { action: t`Command palette`, keys: "Ctrl K" },
            { action: t`Search`, keys: "/" },
            { action: t`New file`, keys: "Ctrl N" },
        ]
    }
}
