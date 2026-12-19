# Setup

How to get Monday Night Sports running on your own machine.

Do the section for your system once, then follow "Every system". If something goes wrong, check "Troubleshooting" at the bottom before asking: most problems people hit are already listed there.

## Contents

1. [What you need](#what-you-need)
2. [Mac](#mac)
3. [Windows](#windows)
4. [Linux](#linux)
5. [Every system](#every-system)
6. [Day to day](#day-to-day)
7. [Local vs hosted](#local-vs-hosted)
8. [Troubleshooting](#troubleshooting)

## What you need

| Tool | Why |
| --- | --- |
| Git | To clone the repo and push your work |
| Docker | Runs the local database and the rest of Supabase as containers |
| Supabase CLI | Starts, stops and manages the local Supabase stack |

Hardware:

- **Memory:** at least 4 GB free for Docker. 8 GB or more is smoother.
- **Disk:** about 5 GB free for the Supabase images, plus room for your data.
- **Internet:** the first start downloads about a dozen images. Do it on decent wifi, not a hotspot.

You do **not** need a Supabase account to work locally.

## Mac

### 1. Install the Xcode command line tools (gives you Git)

```bash
xcode-select --install
```

If it says they are already installed, move on.

### 2. Install Homebrew (skip if you have it)

Check first:

```bash
brew --version
```

If that says `command not found`, install it:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

**Apple Silicon (M1, M2, M3, M4) edge case:** Homebrew installs to `/opt/homebrew`, which is not on your PATH by default. At the end of the install it prints two "Next steps" commands. Run them, or run this:

```bash
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

Then `brew --version` should work. Intel Macs use `/usr/local` and need nothing extra.

### 3. Install Docker Desktop

1. Download [Docker Desktop](https://www.docker.com/products/docker-desktop/). Pick **Apple Silicon** or **Intel** to match your Mac (Apple menu > About This Mac > Chip).
2. Open it once from Applications and wait until the whale icon in the menu bar stops animating.
3. In Settings > Resources, give it at least 4 GB of memory.
4. Optional: Settings > General > "Start Docker Desktop when you sign in", so you never forget to open it.

Check it works:

```bash
docker ps
```

An empty table means it is running.

Alternatives: OrbStack or Colima also work if you prefer them. Only run **one** of them at a time.

### 4. Install the Supabase CLI

```bash
brew install supabase/tap/supabase
supabase --version
```

No Homebrew and don't want it? If you have Node 20 or newer, you can skip installing the CLI and put `npx` in front of every command instead (for example `npx supabase start`). It is slower, but it works.

Now go to [Every system](#every-system).

## Windows

Supabase runs inside **WSL** (Linux on Windows), not in plain Windows. Every command after step 1 runs in the Ubuntu terminal, not PowerShell.

### 1. Install WSL

Open **PowerShell as administrator** and run:

```powershell
wsl --install
```

Restart when it asks. After the restart, an Ubuntu window opens and asks you to create a Linux username and password. This password is what `sudo` asks for later, so remember it.

**Edge cases:**

- **"Virtualization is not enabled" or WSL won't start:** turn on virtualization in your BIOS/UEFI (called Intel VT-x, Intel Virtualization Technology, or AMD-V / SVM). Search "<your laptop model> enable virtualization" for the exact menu.
- **You already had WSL from before:** make sure it is version 2, not 1:
  ```powershell
  wsl -l -v
  ```
  If the VERSION column says 1, run `wsl --set-version Ubuntu 2`.
- **Windows Home** is fine. WSL 2 works on Home and Pro.

### 2. Install Docker Desktop

1. Download and install [Docker Desktop](https://www.docker.com/products/docker-desktop/). Leave "Use WSL 2 instead of Hyper-V" ticked.
2. Open Docker Desktop. In Settings > Resources > WSL Integration, turn on **Ubuntu**, then Apply & Restart.
3. Open the Ubuntu app and check:
   ```bash
   docker ps
   ```
   An empty table means it works.

**Important:** do **not** also install Docker inside Ubuntu (no `get.docker.com`, no `apt install docker`, no snap). Docker Desktop already provides it. Two Dockers fight each other.

### 3. Set up Git inside Ubuntu

```bash
sudo apt update && sudo apt install -y git
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global core.autocrlf input
```

`core.autocrlf input` stops Windows line endings from breaking shell scripts and showing every file as changed.

### 4. Install the Supabase CLI inside Ubuntu

Follow [Linux step 3](#3-install-the-supabase-cli). Skip Linux steps 1 and 2: Docker Desktop covers them.

### 5. Keep the repo inside WSL

Clone into your Linux home folder, for example:

```bash
mkdir -p ~/projects && cd ~/projects
```

Do **not** clone into `/mnt/c/...` (your C: drive). It works, but it is very slow and file watching breaks. To open the repo in VS Code, install the "WSL" extension and run `code .` from the Ubuntu terminal.

Now go to [Every system](#every-system).

## Linux

Written for Ubuntu and Debian. Other distros work too, with their own package manager.

### 1. Install Docker (official script, not snap)

**Do not install Docker with snap**, even if Ubuntu suggests `sudo snap install docker`. The snap version cannot look up addresses when pulling images, and Supabase fails to start.

Check whether you already have the snap version:

```bash
snap list docker
```

If it lists docker, remove it first:

```bash
sudo snap remove --purge docker
```

Then install Docker the official way:

```bash
curl -fsSL https://get.docker.com | sudo sh
sudo systemctl enable --now docker.socket docker
```

The script ends with a note about "rootless mode". You can ignore it.

### 2. Let your user run Docker without sudo

Supabase needs this.

```bash
sudo usermod -aG docker $USER
```

Then **log out and log back in** (or reboot). Opening a new terminal is not always enough.

Check:

```bash
docker ps
sudo docker run hello-world
```

`docker ps` (without sudo) should show an empty table, and `hello-world` should print a welcome message.

### 3. Install the Supabase CLI

Check your CPU type:

```bash
uname -m
```

`x86_64` means amd64. `aarch64` means arm64. Then install the matching build:

```bash
mkdir -p ~/.local/bin

# x86_64 (most laptops):
curl -sL https://github.com/supabase/cli/releases/latest/download/supabase_linux_amd64.tar.gz | tar -xz -C ~/.local/bin supabase

# aarch64 (ARM, for example a Raspberry Pi):
# curl -sL https://github.com/supabase/cli/releases/latest/download/supabase_linux_arm64.tar.gz | tar -xz -C ~/.local/bin supabase

supabase --version
```

**Edge case: `supabase: command not found`.** `~/.local/bin` isn't on your PATH yet. Add it:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

(Use `~/.zshrc` instead if your shell is zsh.)

Now go to [Every system](#every-system).

## Every system

### 1. Clone the repo

```bash
git clone https://github.com/bobosiband/Monday-Nights-Sports.git
cd Monday-Nights-Sports
```

If you have SSH keys set up with GitHub, you can use `git@github.com:bobosiband/Monday-Nights-Sports.git` instead.

### 2. Start Supabase

Make sure Docker is running first, then:

```bash
supabase start
```

What to expect:

- **First time:** it downloads about a dozen images. This takes 5 to 10 minutes, sometimes more on slow wifi. Lines saying `Retrying after 4s` are normal while it downloads. Let it finish.
- **Every time after:** under a minute.
- **When it finishes,** it prints your local URLs and keys. Run `supabase status` any time to see them again.

Warnings about deprecated settings (such as `auth.email.enable_signup is deprecated`) are harmless. Ignore them.

### 3. Check it works

Open Studio, the local dashboard: http://localhost:54323

It looks like the dashboard on supabase.com, but everything runs on your machine.

| Service | Address |
| --- | --- |
| Studio (dashboard) | http://localhost:54323 |
| API | http://localhost:54321 |
| Database | postgresql://postgres:postgres@localhost:54322/postgres |
| Email testing (Mailpit) | http://localhost:54324 |

Sign-up and magic-link emails do not really get sent locally. They show up in Mailpit instead.

## Day to day

| I want to | Run |
| --- | --- |
| Start working | `supabase start` |
| Stop when done (frees memory) | `supabase stop` |
| See URLs and keys again | `supabase status` |
| Rebuild the database from the migrations | `supabase db reset` |
| Make a new migration | `supabase migration new <name>` |
| Update the CLI | see below |

**`supabase db reset` wipes your local data.** It rebuilds the database from the migration files and `supabase/seed.sql`. That is usually what you want after pulling someone else's changes, but anything you only typed into Studio is lost.

**After pulling new changes from GitHub,** run `supabase db reset` so your local database picks up any new migrations.

### Updating the Supabase CLI

You'll sometimes see "A new version of Supabase CLI is available". It's safe to ignore for a while, but update every so often. Use the method you installed with:

| Installed with | Update with |
| --- | --- |
| Homebrew | `brew upgrade supabase` |
| Linux / WSL tarball | Run the same `curl ... \| tar ...` command from Linux step 3 again |
| npx | Nothing: `npx supabase` fetches the latest each time |

Not sure how you installed it? Run `which supabase`. A path in `/opt/homebrew` or `/usr/local/Cellar` means Homebrew. `~/.local/bin` means the tarball.

## Local vs hosted

- **Local** (what this guide sets up) runs only on your machine. Nobody else can see it, and your supabase.com account won't show it. Break things freely.
- **Hosted** is the real project on supabase.com, which the app and students use.

You don't change the hosted database by hand. You write migrations, test them locally, merge them, and then push them to hosted:

```bash
supabase login
supabase link --project-ref <project-ref>
supabase db push
```

`supabase db push` applies every migration the hosted database hasn't seen yet. Only one person needs to do this per change. Agree who before you merge.

Never run `supabase db reset --linked`. It wipes the **hosted** database.

## Troubleshooting

### Docker

**`Cannot connect to the Docker daemon` or `failed to connect to the docker API ... docker.sock: no such file or directory`**

Docker isn't running.

- Mac / Windows: open Docker Desktop and wait for it to finish starting.
- Linux: restart both the service and its socket:
  ```bash
  sudo systemctl restart docker.socket docker
  ```
  If that still fails, see why with `sudo journalctl -u docker --since today --no-pager | tail -20`.

**`permission denied while trying to connect to the Docker daemon socket`** (Linux)

You're not in the docker group yet. Run `sudo usermod -aG docker $USER`, then log out and back in. Check with `groups`: `docker` should be in the list.

**`lookup ... on 127.0.0.53:53 ... permission denied` while pulling images** (Linux)

You have the snap version of Docker. Remove it and reinstall the official way ([Linux step 1](#1-install-docker-official-script-not-snap)). If you had both installed, run `sudo systemctl restart docker.socket docker` afterwards.

**`toomanyrequests: You have reached your pull rate limit`**

Docker Hub limits anonymous downloads. Wait an hour, or sign in with a free Docker account: `docker login`.

**Downloads fail on uni, work or VPN networks**

Some networks block image registries. Try home wifi or a phone hotspot for the first `supabase start`. After that, images are cached locally.

**Running out of disk space**

Clear unused Docker data (only removes what isn't in use):

```bash
docker system prune
```

### Supabase

**`port is already allocated` or `address already in use`**

Something else is using a Supabase port (54321 to 54324). Usually it's another Supabase project still running. Stop it:

```bash
supabase stop --all
```

Still stuck? `docker ps` shows what's running. Stop the container with `docker stop <name>`.

**`supabase init` says the config already exists**

The repo already has `supabase/config.toml`. You don't need to run `init`: go straight to `supabase start`.

**Studio at localhost:54323 doesn't load**

Run `supabase status`. If it says Supabase isn't running, run `supabase start`. If it is running, give it 30 seconds after starting, then refresh.

**`supabase start` gets stuck or dies partway**

Reset it and try again:

```bash
supabase stop --no-backup
supabase start
```

`--no-backup` throws away your local data, which `supabase db reset` rebuilds anyway.

**A migration fails during `supabase start` or `supabase db reset`**

The error names the migration file and the line of SQL. Fix the SQL in that file and run `supabase db reset` again. If the migration came from someone else's merged change, pull the latest `main` first: it may already be fixed.

**Everything worked yesterday and today nothing does**

Docker probably isn't running after a reboot. Start Docker (Desktop on Mac/Windows, `sudo systemctl start docker` on Linux), then `supabase start`.

### Windows only

**`docker: command not found` inside Ubuntu**

Docker Desktop's WSL integration is off. Docker Desktop > Settings > Resources > WSL Integration > turn on Ubuntu > Apply & Restart. Then open a new Ubuntu window.

**Everything is extremely slow**

The repo is probably on your C: drive (`/mnt/c/...`). Clone it again inside your Linux home folder ([Windows step 5](#5-keep-the-repo-inside-wsl)).

**Every file shows as changed in Git**

That's line endings. Run `git config --global core.autocrlf input`, then `git checkout .` to reset them. (`git checkout .` throws away uncommitted changes, so commit or stash first.)

### Still stuck?

Post in the team chat with:

1. Your system (Mac / Windows / Linux) and chip (Intel, Apple Silicon, ARM)
2. The command you ran
3. The **last 15 lines** of the error, for example `supabase start 2>&1 | tail -n 15`s