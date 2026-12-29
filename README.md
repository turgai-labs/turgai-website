# Turgai's website

What builds [turg.ai](https://turg.ai), and what draws what moves on it.

- `Sources/Website` writes the site: `swift run Website`, from here, writes it into `Website`.
- `Website` is the site as it's published. A push to `main` that changes it deploys it to Cloudflare.
- `Motion` draws the stories of the pages and films Turgai, with [Blink](https://github.com/turgai-labs/blink):
  `swift run --package-path Motion ConceptMotion --help`. `Motion/Inspect` looks at a finished film for text that would
  trip whoever watches it.
- `dist` holds the films as they're made, and isn't kept here.

It takes Turgai's stylesheet and its mark from [Turgai](https://github.com/turgai-labs/turgai).
