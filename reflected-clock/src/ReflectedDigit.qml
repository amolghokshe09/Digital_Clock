import QtQuick

// Original polygon geometry; no bitmap skin or numeral font needed.
Canvas {
    id: tile
    required property string glyph
    readonly property bool colon: glyph === ":"
    width: colon ? 16 : 50; height: colon ? 69 : 89
    y: colon ? 8 : 0
    onGlyphChanged: requestPaint()
    onPaint: {
        const c = getContext("2d")
        c.reset()
        const segments = ["abcdef", "bc", "abdeg", "abcdg", "bcfg",
                          "acdfg", "acdefg", "abc", "abcdefg", "abcdfg"]
        const lit = segments[Number(glyph)] || ""
        function bar(x, y, length, vertical) {
            c.save(); c.translate(x, y)
            if (vertical) c.rotate(Math.PI / 2)
            c.beginPath(); c.moveTo(0, 0); c.lineTo(3, -3); c.lineTo(length-3, -3)
            c.lineTo(length, 0); c.lineTo(length-3, 3); c.lineTo(3, 3)
            c.closePath(); c.fill(); c.restore()
        }
        function draw() {
            if (tile.colon) { c.fillRect(5, 11, 6, 6); c.fillRect(5, 35, 6, 6); return }
            const bars = [[8,4,33,0],[42,5,25,1],[42,33,25,1],[8,59,33,0],
                          [7,33,25,1],[7,5,25,1],[8,31,33,0]]
            for (let i = 0; i < bars.length; ++i)
                if (lit.includes("abcdefg"[i])) bar(...bars[i])
        }
        c.fillStyle = "#f5f8fa"; draw()
        c.translate(0, tile.colon ? 71 : 91); c.scale(1, -0.42)
        const fade = c.createLinearGradient(0, 0, 0, tile.colon ? 42 : 62)
        fade.addColorStop(0, "rgba(216,229,237,0)")
        fade.addColorStop(1, "rgba(216,229,237,0.36)")
        c.fillStyle = fade; draw()
    }
}
