# ipwnder42

Android/Termux port of [iPwnder32](https://github.com/LukeZGD/iPwnder32). 
Used as a fallback pwned DFU tool for the **andra1n** project when `gaster` fails.

## What it does
Puts Apple devices into pwned DFU mode using `limera1n`, `SHAtter`, or `checkm8`.

Supported chips:
- A3/A4 (`limera1n`, `SHAtter`)
- A5 (`checkm8`)
- A6 (`checkm8`)
- A7 (`checkm8`)

## Credits
- Original `iPwnder32` by **[dora2ios](https://github.com/dora2ios/iPwnder32)**.
- Android port, static build, and `PWND:[andra1n]` patches by **deeptypeflow**.

## Usage
Requires root access and a USB OTG adapter.

Put the device into pwned DFU mode:

    ./ipwnder42 -p

Other flags:
- `-s` — use SHAtter instead of limera1n (A4 only)
- `-d` — demote device to enable JTAG
- `-f` — enter soft DFU mode

## Build
To build from source in Termux:

    make clean && make

## License
This project is licensed under the **GPL-3.0** License. See the [LICENSE](LICENSE) file for details.
