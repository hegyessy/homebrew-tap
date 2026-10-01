# Ze'ev for Homebrew

Install the `zev` command on macOS. Homebrew also installs Erlang and rebar3.

## 1. Install Ze'ev

Install [Homebrew](https://brew.sh/) if you do not already have it.
Your GitHub account needs access to both private repositories:
`hegyessy/homebrew-tap` and `hegyessy/zev`.
[Set up an SSH key for GitHub](https://docs.github.com/en/authentication/connecting-to-github-with-ssh)
if needed.

Run these commands in your terminal. The first is a one-time setup:

```sh
brew tap hegyessy/tap git@github.com:hegyessy/homebrew-tap.git
brew install hegyessy/tap/zev
zev --version
```

The last command should print the installed version.

## 2. Create an app

From the folder where you keep your projects:

```sh
zev new fieldnotes
```

## 3. Enter its folder

```sh
cd fieldnotes
```

## 4. Start the app

```sh
zev server --port 4000
```

The first run downloads your app's libraries. Open http://127.0.0.1:4000/
when the terminal prints the startup URL. Keep the terminal open while using
the app. Type `q().` (including the final full stop) to stop it.

## Update the command

```sh
brew update
brew upgrade hegyessy/tap/zev
```

Existing apps keep their chosen versions. Inside an app, the installed command
uses that project's own CLI. See [upgrading an app](https://github.com/hegyessy/zev#upgrade-an-app)
to update a project too.

## Remove the command

```sh
brew uninstall zev
brew untap hegyessy/tap
```

Your projects remain on disk.

## Maintaining this package

`Formula/zev.rb` fetches a tagged Ze'ev release over SSH and pins its exact Git
commit. It installs only the CLI source, templates, and launchers. Published
release tags must not be moved.

For a release, update the formula's version, tag, and revision together. Verify
with `brew install --build-from-source hegyessy/tap/zev` (or `brew reinstall`
if already installed), followed by `brew test hegyessy/tap/zev`.
