docker build -t trevorld/font-fallback .
id=$(docker create trevorld/font-fallback)
docker cp $id:textGrob_ragg.png .
docker cp $id:textGrob_cairo.pdf .
docker cp $id:marquee_grob_ragg.png .
docker cp $id:marquee_grob_ragg_span.png .
docker rm -v $id
