# Ze'ev for Homebrew

Install the `zev` command on macOS. The Homebrew launcher uses Erlang/OTP 28 and rebar3.
OTP 29 flags deprecated syntax in this release and can stop a generated
app from compiling. To use the same runtime for direct `bin/zev` and
`rebar3` commands, run this in the terminal where you work on the app.

```sh
export PATH="$(brew --prefix erlang@28)/bin:$PATH"
```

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

## 5. Stop the server

Go back to the terminal where `zev server` is running. At the Erlang prompt
(such as `1>`), type this and press Enter:

```erlang
q().
```

Include the final full stop. The server stops and your normal terminal prompt
returns. You can now run commands such as `zev test` or close the terminal.
To start the app again, run `zev server --port 4000` from the project folder.

## 6. Find your way around the project

Open the **whole project folder** in your editor. Everyday development includes
Erlang code in `src/`, HTML templates in `priv/views/`, and styles and browser
JavaScript in `priv/static/`.

```text
fieldnotes/
  src/                 Erlang code: routes, page handlers, and app logic
  priv/
    views/             HTML templates
      layouts/         Shared page HTML, such as the header and footer
    static/            CSS, browser JavaScript, images, and fonts
  test/                Automated checks for your app
  config/vm.args       Stable localhost identity for the packaged release
  bin/zev              This project's copy of the Ze'ev command
  rebar.config         Library versions and build settings
  rebar.lock           Exact downloaded versions; keep this in Git
  .zev                 Project name used by Ze'ev
  _build/              Downloaded libraries and built files; leave these alone
```

For example, to change the welcome page:

- Edit `priv/views/home.mustache` for its HTML.
- Edit `priv/static/site.css` for its appearance.
- Edit `src/fieldnotes_home_page.erl` for the data sent to the template.
- Edit `test/fieldnotes_home_page_tests.erl` for checks of its behavior.

`priv` is Erlang's conventional folder for supporting files. Files in
`priv/static/` are served to the browser; templates in `priv/views/` are used
by the server to produce HTML. You can add JavaScript, image, and font files
to `priv/static/` as you need them.

## Update the command

```sh
brew update
brew upgrade hegyessy/tap/zev
```

Existing apps keep their chosen versions. Inside an app, the installed command
uses that project's own CLI. See [upgrading an app](https://github.com/hegyessy/zev#upgrade-an-app)
to update a project too.

## Add optional libraries to an app

Sessions and data storage are installed per application. Updating Homebrew does
not add them to existing projects. Follow the guides for 0.9.0:

- [Sessions and form protection](https://github.com/hegyessy/zev/blob/v0.9.0/docs/sessions.md#1-install-the-libraries-in-your-app)
- [Data and the Mnesia adapter](https://github.com/hegyessy/zev/blob/v0.9.0/docs/data-contract.md#install-independently)

These explain which files to edit, how to build, and how to configure the libraries.
Alpha.8 adds optional Markdown, YAML front matter, published content collections,
and explicit component inputs. Framework checkouts and Markdown require Erlang/OTP 28+.
It also changes Mustache escaping: ordinary strings are escaped in all variable
syntaxes, and only tagged rendered fragments bypass escaping. See the
[0.9.0 release notes](https://github.com/hegyessy/zev/blob/v0.9.0/docs/releases/v0.9.0.md)
before upgrading an existing app.

Optional durable sessions, experimental SSE updates, generators, and database
maintenance remain available.
The [durable-session design](https://github.com/hegyessy/zev/blob/v0.9.0/docs/design/durable-sessions.md)
links to the installation guide. Memory remains the default session store.

Alpha.6 and later give new packaged apps a stable localhost identity for ordinary release
RPC and shutdown. Existing apps need the VM configuration described in the
[release notes](https://github.com/hegyessy/zev/blob/v0.1.0-alpha.6/docs/releases/v0.1.0-alpha.6.md).
Hostname-based Mnesia release stores require a fresh database for this alpha
change; they are not automatically migrated.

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

Prepare formula updates as draft PRs until the matching immutable release tag
exists. Resolve the revision from that tag, then validate installation before
merging the formula update. Updating Homebrew does not upgrade existing apps.
