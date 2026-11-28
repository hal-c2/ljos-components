// The shared vocabulary of the components: their sizes and colour variants,
// as daisyUI names them, and the measures each size stands for. Pure data
// and pure functions, so a component's QML only reads them.

// Five sizes, as daisyUI has them; `md` is every component's default.
export type Size = "xs" | "sm" | "md" | "lg" | "xl"

// The semantic colours a component can be drawn in. `base` is the plain
// one: the surface and its text.
export type Color =
    | "base"
    | "neutral"
    | "primary"
    | "secondary"
    | "accent"
    | "info"
    | "success"
    | "warning"
    | "error"

// How a coloured component is drawn: daisyUI's styles, which also cover
// shadcn's button variants (`default` is solid, `outline`, `ghost`,
// `link`; `secondary` is the colour `secondary`; `destructive` is `error`).
// daisyUI's `dash` needs a dashed border, which Ljós's Rectangle does not
// draw yet (docs/DESIGN.md).
export type Variant = "solid" | "soft" | "outline" | "ghost" | "link"

export const sizes: readonly Size[] = ["xs", "sm", "md", "lg", "xl"]
export const colors: readonly Color[] = [
    "base", "neutral", "primary", "secondary", "accent", "info", "success", "warning", "error",
]
export const variants: readonly Variant[] = ["solid", "soft", "outline", "ghost", "link"]

function step(size: Size): number {
    return sizes.indexOf(size)
}

// A field's or a button's height. Every size from `sm` up is at least
// 32 px, and `md` and up meet a 40 px touch target on a phone; `xs` is for
// dense desktop tables only.
export function fieldHeight(size: Size): number {
    return [24, 32, 40, 48, 56][step(size)] ?? 40
}

// The text size that goes with a field of that size.
export function fontSize(size: Size): number {
    return [11, 12, 14, 18, 22][step(size)] ?? 14
}

// Space between a field's edge and its text.
export function padding(size: Size): number {
    return [8, 12, 16, 20, 24][step(size)] ?? 16
}

// The side of a selector (check box, radio, switch's knob).
export function selectorSize(size: Size): number {
    return [16, 20, 24, 28, 32][step(size)] ?? 24
}

// An icon beside text of that size.
export function iconSize(size: Size): number {
    return [12, 14, 16, 20, 24][step(size)] ?? 16
}

// A badge's height, smaller than a field's.
export function badgeHeight(size: Size): number {
    return [16, 20, 24, 28, 32][step(size)] ?? 24
}
