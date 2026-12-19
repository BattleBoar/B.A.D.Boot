# BIOS Ain't Die Boot

## About of boot manager
A custom two-stage x86 bootloader (16 → 32 bit) loaded from MBR.
Educational / research project: A20, GDT, Protected Mode, VGA output.

## Dependencies
#### Arch-base (Cachy / Atrix / Endeavour / Manjaro)
```bash
sudo pacman -S base-devel nasm git
```

#### Debian-base (Kali / Mint / Ubuntu / Rasspbery)
```bash
sudo apt install build-essential nasm git
```

#### Red Hat-base (Fedora / CentOS Stream / RHEL / Rocky )
```bash
sudo dnf groupinstall "Development Tools" "Development Libraries"
sudo dnf install nasm git
```
## Download

```bash
mkdir badb
cd badb
git clone https://github.com/BattleBoar/B.A.D.Boot.git
```

## Build

```bash
./buildx86.sh
```

## License

This is free software. You may use, study, and redistribute it under the terms of the MIT License (B.A.D.Boot), Apache License 2.0 (EYKer), and BSD 2-Clause License (SUE). The full LICENSE text is available on the component pages and on the internet.

**Plagiarism warning:**
> The code is free, but do not claim other people's work as your own. When redistributing, include a link to the original project.
