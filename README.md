# maukago

"mauka go" is makassar-dialect bahasa for "i want go, now". thats the whole idea.

man im tired of installing go each time i distrohop. lol. why did i create this script? because the fucking distro packages are always a few versions behind, and doing the go.dev tarball dance by hand gets old fast. so this is one script that grabs the official release straight from go.dev, checks it, and puts it where you want.

![maukago demo](demo/maukago.gif)

## what it does

- asks go.dev for the latest stable version (or uses the one you give it)
- picks the right tarball for your os and cpu (linux, macos, freebsd; amd64, arm64, 386, armv6l, riscv64, ppc64le, s390x, loong64)
- checks the sha256 against go.dev's own release list, no `jq` needed
- unpacks the new version first and only then swaps it in, so a failed download wont break the go you already have
- skips the download if that version is already installed
- tells you exactly what to add to your PATH for fish, zsh or bash, without touching your shell config

## prerequisites

- `curl` or `wget`, `tar` and `sha256sum` (or `shasum` on macos). a fresh install of pretty much any distro has those.
- bash, zsh or fish, for the PATH step below.
- write access to where go goes. the official location (`/usr/local/go`) needs sudo.

## usage

```sh
./maukago              # install or update to the latest stable go
./maukago 1.26.2       # install a specific version (go1.26.2 works too)
./maukago -f           # reinstall even if that version is already there
./maukago -u           # uninstall
./maukago -h           # help
```

after a distrohop, copy the script over and run it. thats it.

## headsup

if you have install go but cant run it, its probably because of the PATH have yet to be added.

user only, everything in `~/.local` (replace `<your-user>` with your username):

```fish
fish_add_path /home/<your-user>/.local/bin                                      # fish
```

```sh
echo 'export PATH="/home/<your-user>/.local/bin:$PATH"' >> ~/.zshrc             # zsh
echo 'export PATH="/home/<your-user>/.local/bin:$PATH"' >> ~/.bashrc            # bash
```

system-wide, go in `/usr/local` and your packages in your home folder:

```fish
fish_add_path /usr/local/go/bin ~/go/bin                                        # fish
```

```sh
echo 'export PATH="/usr/local/go/bin:$HOME/go/bin:$PATH"' >> ~/.zshrc           # zsh
echo 'export PATH="/usr/local/go/bin:$HOME/go/bin:$PATH"' >> ~/.bashrc          # bash
```

## where go goes

the first time you run it, it asks:

```
Where should Go live?
  1) official  /usr/local/go   workspace ~/go               (go.dev/doc/install, needs sudo)
  2) local     ~/.local/go     workspace ~/.local/share/go  (all in ~/.local, no sudo)
  3) custom    pick a directory
Choice [1]:
```

or skip the question with a flag:

| flag | go lives in | workspace | sudo |
| --- | --- | --- | --- |
| `-o`, `--official` | `/usr/local/go` | `~/go` | yes |
| `-l`, `--local` | `~/.local/go` | `~/.local/share/go` | no |
| `-p DIR`, `--prefix DIR` | `DIR/go` | `~/go` | only if you cant write to `DIR` |

official is the default because thats what the go.dev install guide does. its also what you get when theres no terminal to ask on (like `curl ... | sh`).

your choice gets saved in `~/.config/maukago/config`, so later runs just update go in the same place and `./maukago -u` knows what to remove. pass a different flag any time to move it. itll warn you that the old install is still there and give you the command to remove it.

## uninstalling

```sh
./maukago -u           # removes whatevers saved in the config
./maukago -u -l        # or say which one: -o, -l or -p DIR
```

this removes go itself. your workspace (downloaded modules, tools you `go install`ed) is left alone, so delete that yourself if you want it gone.

## license

do whatever you want with it.
