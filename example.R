library("grDevices")
library("grid")

text_no_fallback <- "Double Pinochle (SQ,SQ,DJ,DJ) = 300"
text_yes_fallback <- "Double Pinochle (\u2660\ufe0eQ,\u2660\ufe0eQ,\u2662\ufe0eJ,\u2662\ufe0eJ) = 300"
font <- "Carlito"
gp <- gpar(fontfamily = font, fontsize = 18)

# `textGrob()`
ragg::agg_png("textGrob_ragg.png")
grid.text(text_yes_fallback, y = 0.75, gp = gp)
grid.text(text_no_fallback, y = 0.25, gp = gp)
dev.off() |> invisible()

cairo_pdf("textGrob_cairo.pdf", width = 6.67, height = 6.67)
grid.text(text_yes_fallback, y = 0.75, gp = gp)
grid.text(text_no_fallback, y = 0.25, gp = gp)
dev.off() |> invisible()

library("marquee")
style <- classic_style(body_font = "Carlito")

ragg::agg_png("marquee_grob_ragg.png")
grid.draw(marquee_grob(text_yes_fallback, style = style, y = 0.75))
grid.draw(marquee_grob(text_no_fallback, style = style, y = 0.25))
dev.off() |> invisible()

ragg::agg_png("marquee_grob_ragg_span.png")
text_yes_fallback <- "Double Pinochle ({.black \u2660\ufe0e}Q,{.black \u2660\ufe0e}Q,{.red \u2666\ufe0e}J,{.red \u2666\ufe0e}J) = 300"
grid.draw(marquee_grob(text_yes_fallback, style = style, y = 0.75))
grid.draw(marquee_grob(text_no_fallback, style = style, y = 0.25))
dev.off() |> invisible()
