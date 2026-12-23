# tower

Air traffic control for your computer: a radar of everything with a port open, under a sky that shows how hard the computer is working. Written in [Blood](https://github.com/anomalyco/blood).

![A radar with seven programs on it beside a rack of flight strips, under a cloudy daytime sky](docs/tower.png)

- **Radar:** each dot is a program with a port open. The longer it has been running, the further out it is. Bigger dots use more memory, and red ones are using most of a processor core.
- **Weather:** clear skies when the computer is idle, clouds and rain as it gets busy, and a storm that names what is causing it.
- **Flight strips:** search by port or project, open a site, or stop it.
- **Warnings:** when a project is running twice, or something you stopped starts again.

## Run it

You need Linux and an Intel or AMD computer from about 2013 or later (or 64-bit ARM).

1. Install Clang 16 or newer. On Ubuntu 24.04, Debian 13 or later:

   ```sh
   sudo apt install git curl clang
   ```

2. Install [Blood](https://github.com/anomalyco/blood#get-started). It is pre-alpha and changes often, so use the version this was written for:

   ```sh
   curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh
   sh install.sh --version 0.0.19
   export PATH="$HOME/.blood/bin:$HOME/.local/bin:$PATH"
   ```

3. Build and install tower:

   ```sh
   git clone https://github.com/mryan-3/tower && cd tower
   ./install.sh
   tower
   ```

`tower --list` prints the same list in the terminal.

## Safety

- The page is served to this computer only, and needs a key that changes every run.
- It runs only while the page is open, and sends nothing anywhere.
- It asks before stopping anything, and asks the program to finish before offering to force it.
- It only stops programs you started and Docker containers you can already control. It won't stop anything while running as root.

## Good to know

- Linux keeps other users' programs private, so system services show their port but few details.
- Memory is a little high for programs with many processes, because they share some of it.
- Only TCP ports are shown. Docker containers appear if you can run `docker ps` without `sudo`.

## License

[MIT](LICENSE). The embedded font, [B612](https://github.com/polarsys/b612), is under the SIL Open Font License (`FONT-LICENSE.txt`).
