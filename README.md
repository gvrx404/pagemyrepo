# PageMyRepo ⚡

**Turn any GitHub README into a beautiful landing page in 10 seconds. Free, no login, one HTML file.**

![License](https://img.shields.io/badge/license-MIT-green) ![Made with HTML](https://img.shields.io/badge/made%20with-HTML%20%2B%20JS-orange) ![No backend](https://img.shields.io/badge/backend-none-blue)

[**Live demo →**](https://gvrx404.github.io/pagemyrepo)

<!-- Add a demo GIF here: ![demo](demo.gif) -->

## Why?
Most developers can write a README, but not everyone can design a landing page. PageMyRepo reads your README and repository data and turns them into a polished, shareable site you can host for free on GitHub Pages.

## Features
- **Auto theme:** a unique color palette generated from the repository name
- **9 built-in themes** plus a custom color picker, with dark and light modes
- **Screenshots:** images from your README are picked up automatically and shown in a browser-window frame
- **Generated cover art:** repos without images still get a clean SVG hero
- **Tech stack bar:** language breakdown pulled from the GitHub API
- **Social preview:** one-click OG image (1200×630) for Twitter, LinkedIn and Slack
- **Zero backend:** a single `index.html`, no build step, no dependencies to install

## How to use
1. Open the [live demo](https://gvrx404.github.io/pagemyrepo)
2. Paste a repository link (for example `owner/repo`)
3. Choose a theme, colors, background and font
4. Click **Download index.html**
5. Add it to your repository and enable **Settings → Pages**

## Run locally
Open `index.html` in your browser. There is nothing to install.

## Deploy your own copy
1. Fork this repository
2. Go to **Settings → Pages**
3. Select **Deploy from a branch**, branch `main`, folder `/ (root)`
4. Your site will be live at `https://<your-username>.github.io/pagemyrepo`

## Limitations
- Unauthenticated GitHub API requests are limited to 60 per hour per IP address.
- Only public repositories are supported.

## Contributing
Contributions are welcome. You can add themes, improve layouts or fix bugs. Please open an issue or submit a pull request.

## License
[MIT](LICENSE)
