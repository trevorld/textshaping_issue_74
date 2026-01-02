# docker build -t trevorld/font-fallback .
# docker run --rm -ti trevorld/font-fallback
FROM rocker/r-base:4.5.2

RUN apt-get update && apt-get install -y  \
	fonts-crosextra-carlito \
	fonts-dejavu-core \
	fonts-noto-color-emoji \
	libfontconfig1-dev \
	libfreetype6-dev \
	libfribidi-dev \
	libharfbuzz-dev \
	libjpeg-dev \
	libpng-dev \
	libtiff5-dev \
	libwebp-dev

RUN Rscript -e 'install.packages(c("marquee", "remotes", "ragg"))'
RUN Rscript -e 'remotes::install_github("r-lib/systemfonts")'
RUN Rscript -e 'remotes::install_github("r-lib/textshaping")'

COPY example.R .
RUN Rscript example.R
