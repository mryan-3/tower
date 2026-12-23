# tower

A city at night where every building is a program running on your computer with a port open. Click one to open it or turn its lights off. Written in [Blood](https://github.com/anomalyco/blood).

![A street of lit buildings with neon signs under a full moon, with people, cars and two stacks of shipping containers](docs/tower.png)

- **Buildings:** taller ones use more memory, and more windows light up as they work harder. A red beacon means a program is using most of a processor core. One with a crane started in the last 10 minutes.
- **People:** someone walks in when something connects to a program, and out when it disconnects. The rest are just out for a stroll.
- **Hold to stop:** the lights go out floor by floor while you hold the button, and come back if you let go. If a program refuses to stop, you can send the UFO.
- **Docks:** Docker containers are stacks of shipping containers.
- **Weather:** a quiet night when the computer is idle, then clouds and rain, and a storm that names what is causing it. The moon is in its real phase.
- **The cat** sleeps on whatever has been running longest, once that's over an hour.
- **Search:** type 3000 to see what is using that port. The arrow keys walk along the street.
- **Warnings:** when a project is running twice, or something you stopped starts again.

![A flying saucer lifting a building off the street in a beam of green light](docs/ufo.png)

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
