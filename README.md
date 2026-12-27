# Homebrew tap

Mac apps by [Brijesh Bhakta](https://brijeshbhakta.com).

| App | Install |
| --- | --- |
| [Couchlight](https://brijeshbhakta.com/couchlight/): a library and player for local shows and movies | `brew install --cask brijeshbhakta30/tap/couchlight` |
| [DevTools Hub](https://github.com/brijeshbhakta30/DevToolsHub): everyday developer utilities in the menu bar | `brew install --cask brijeshbhakta30/tap/devtoolshub` |

Or trust the tap once, and use the short names from then on:

```sh
brew tap brijeshbhakta30/tap
brew trust brijeshbhakta30/tap
brew install --cask couchlight devtoolshub
```

The apps are not notarised by Apple, so macOS blocks them the first time you open them. Go to **System Settings > Privacy & Security** and choose **Open Anyway**.

A workflow looks for new releases once a day. To update a cask straight away, run **Update** under **Actions**.
