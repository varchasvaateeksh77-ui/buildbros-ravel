# Ravel

A Build Bros portfolio concept for a fictional knitwear label. The single HTML page has embedded fonts, CSS, and JavaScript. Scroll to scrub the yarn film, then discover the two jumpers.

## Run

The original HEVC film and images are referenced at their provided CDN URLs. Exact copies of the seven supplied images in `media/` keep the page usable when the original host is slow. On browsers without the HEVC decoder, or on devices missing frames during capture, the page uses the same 361 frames encoded as AVC. To produce that web-compatible media file, run `sh prepare-media.sh` (requires curl and FFmpeg). Then serve the repository root using any static server, for example `python3 -m http.server 8000`.

## Deployment

Upload `index.html`, `media/`, and the generated `ravel-avc.mp4` to a static host as siblings at the site root. No JavaScript framework, build server, credentials, or database are required. In reduced-motion mode and when requestVideoFrameCallback isn't supported, neither film is requested.
