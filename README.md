# reproducible example for textshaping issue 76

This repo contains a reproducible example for a [textshaping issue](https://github.com/r-lib/textshaping/issues/76) involving font fallback with {textshaping} and/or {systemfonts} for a glyph with both emoji and non-emoji forms (e.g. the Spades card suit glyph).

Files:

* `Dockerfile`
* `example.R`
* `run_example.sh`

Usage:

In a terminal run

```
bash run_example.sh
```

to build the Docker container from the `Dockerfile` and then copy the example image files out.
