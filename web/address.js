.pragma library
// The theme the page's address names, `?theme=dark` or `#theme=dark`, so a
// link or a screenshot picks one; none is Ljós's own look. The address is
// the browser's, so this is plain JavaScript reading `globalThis.location`;
// natively there is none, and the gallery starts in Ljós's own look.
function theme() {
    const page = globalThis.location
    const said = page ? `${page.search}&${page.hash.replace(/^#/, "")}` : ""
    const found = /(?:^|[?&])theme=([^&]*)/.exec(said)
    return found === null ? "" : decodeURIComponent(found[1].replace(/\+/g, " "))
}
