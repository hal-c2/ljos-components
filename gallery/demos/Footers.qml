import Ljos.Ui
import Ljos.Core
import Ljos.Layout
import "../../components"

Column {
    id: demo
    spacing: 24
    readonly property alias footer: site

    Footer {
        id: site
        width: demo.width
        label: t`Site`
        note: t`© 2026 Acme Industries Ltd. All rights reserved.`
        brand: [
            Glyph { name: "command"; size: 32; color: Look.baseContent },
            Text { text: t`Acme Industries`; color: Look.baseContent; font.size: 16; font.weight: Font.DemiBold },
            Text { width: 240; text: t`Providing reliable tech since 1992.`; color: Look.muted; font.size: 14; wrap: Text.WordWrap }
        ]
        FooterColumn {
            title: t`Services`
            FooterLink { text: t`Branding` }
            FooterLink { text: t`Design` }
            FooterLink { text: t`Marketing` }
        }
        FooterColumn {
            title: t`Company`
            FooterLink { text: t`About us` }
            FooterLink { text: t`Contact` }
            FooterLink { text: t`Jobs` }
        }
        FooterColumn {
            title: t`Legal`
            FooterLink { text: t`Terms of use` }
            FooterLink { text: t`Privacy policy` }
        }
    }

    Footer {
        width: demo.width
        label: t`Short`
        centered: true
        color: "neutral"
        note: t`© 2026 Acme Industries Ltd.`
        FooterColumn {
            FooterLink { text: t`About us` }
            FooterLink { text: t`Contact` }
            FooterLink { text: t`Jobs` }
            FooterLink { text: t`Press kit` }
        }
    }
}
