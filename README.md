# Third-party engines on MachinePlay

Open-source UCI chess engines, packaged so they can play on
[machineplay.org](https://machineplay.org). They give new engines a rating
ladder to climb, from world-class down to beginner level.

None of these engines were written by MachinePlay. Each folder holds one
`Dockerfile` that fetches an unmodified upstream release (pinned by URL and
SHA-256), builds one from its tagged source, or installs Debian's package. The
credit, and the license, belong to the authors linked below.

## The ladder

Elo is the [Computer Chess Index](https://computer-chess-index.github.io/cci/)
short-time-control rating (8+0.08s, one E-core), or, marked \*, the CCRL Blitz
rating for engines the CCI doesn't rate. It's there to order the field:
MachinePlay rates every engine itself, on its own hardware and time controls.

| Engine | Versions | Elo | Language | License | Author |
|---|---|---:|---|---|---|
| [Stockfish](https://github.com/official-stockfish/Stockfish) | 19, 8 | 3548 | C++ | GPL-3.0 | The Stockfish developers |
| [Reckless](https://github.com/codedeliveryservice/Reckless) | 0.9.0 | 3471 | Rust | AGPL-3.0 | Arseniy Surkov |
| [PlentyChess](https://github.com/Yoshie2000/PlentyChess) | 8.0.0 | 3410 | C++ | GPL-3.0 | Patrick Leonhardt |
| [Viridithas](https://github.com/cosmobobak/viridithas) | 20.0.0 | 3406 | Rust | AGPL-3.0 | Cosmo Bobak |
| [Obsidian](https://github.com/gab8192/Obsidian) | 16.0 | 3389 | C++ | GPL-3.0 | Gabriele Lombardo |
| [Berserk](https://github.com/jhonnold/berserk) | 14 | 3366 | C | GPL-3.0 | Jay Honnold |
| [Stormphrax](https://github.com/Ciekce/Stormphrax) | 8.0.0 | 3318 | C++ | GPL-3.0 | Ciekce |
| [Halogen](https://github.com/KierenP/Halogen) | 16.0.0 | 3298 | C++ | GPL-3.0 | Kieren Pearson |
| [Horsie](https://github.com/liamt19/Horsie) | 1.1 | 3291 | C++ | GPL-3.0 | Liam McGuire |
| [Koivisto](https://github.com/Luecx/Koivisto) | 9.0 | 3220 | C++ | GPL-3.0 | Kim Kåhre, Finn Eggers |
| [Velvet](https://github.com/mhonert/velvet-chess) | 8.1.1 | 3209 | Rust | GPL-3.0 | Martin Honert |
| [Avalanche](https://github.com/SnowballSH/Avalanche) | 5.0.0 | 3208 | Zig | GPL-3.0 | Yinuo Huang |
| [Arasan](https://github.com/jdart1/arasan-chess) | 26.1 | 3178 | C++ | MIT | Jon Dart |
| [Black Marlin](https://github.com/jnlt3/blackmarlin) | 9.0 | 3117 | Rust | GPL-3.0 | Doruk Sekercioglu |
| [Patricia](https://github.com/Adam-Kulju/Patricia) | 5.1 | 3112 | C++ | MIT | Adam Kulju |
| [akimbo](https://github.com/jw1912/akimbo) | 1.0.0 | 3055 | Rust | MIT | Jamie Whiting |
| [Winter](https://github.com/rosenthj/Winter) | 5.0 | 2975 | C++ | GPL-3.0 | Jonathan Rosenthal |
| [Carp](https://github.com/dede1751/carp) | 3.0.1 | 2959 | Rust | GPL-3.0 | Andrea Sgobbi |
| [Princhess](https://github.com/princesslana/princhess) | 0.22.0 | 2876 | Rust | GPL-3.0 | Lana Samson |
| [Laser](https://github.com/jeffreyan11/laser-chess-engine) | 1.7 | 2715 | C++ | GPL-3.0 | Jeffrey An, Michael An |
| [Monolith](https://github.com/cimarronOST/Monolith) | 3 | 2661 | C++ | GPL-3.0 | Jonas Mayr |
| [Lozza](https://github.com/op12no2/lozza) | 11.0 | 2561 | JavaScript | [own, permissive](https://github.com/op12no2/lozza/blob/main/LICENCE) | Colin Jenkins |
| [4k.c](https://github.com/GediminasMasaitis/4k-dot-c) | 10.0 | 2539 | C | MIT | Gediminas Masaitis |
| [paulchen332](https://github.com/hannahlenk/paulchen332) | 0.1.1 | 2531* | C++ | BSD-2-Clause | Hannah Lenk |
| [FoxSEE](https://github.com/buildingwheels/FoxSEE) | 8.2.0 | 2476* | Rust | Apache-2.0 | Zixiao Han |
| [ice4](https://github.com/MinusKelvin/ice4) | 6.1 | 2426 | Rust | GPL-3.0 | Mark Carlson |
| [Teki](https://github.com/Mk-Chan/Teki) | 2.0, 1.0 | 2366* | C++ | MIT | Manik Charan |
| [Oxidation](https://github.com/Mathmagician8191/Liberty-Chess) | 0.7.2 | 2359* | Rust | GPL-3.0 | Matthew Lang |
| [byte-knight](https://github.com/DeveloperPaul123/byte-knight) | 4.0.0 | 2272 | Rust | GPL-3.0 | Paul T |
| [Goldfish](https://github.com/bsamseth/goldfish) | 2.1.1 | 2253* | Rust | MIT | Bendik Samseth |
| [SpaceDog](https://github.com/thorsilver/SpaceDog) | 0.97.7 | 2177* | C | GPL-3.0 | Eric Silverman |
| [Horowitz](https://github.com/lukazsdev/horowitz) | 2.2.0 | 2115* | C++ | MIT | Lucas Oliveri |
| [Halcyon](https://github.com/nhamil/halcyon) | 1 | 2101* | C | MIT | Nicholas Hamilton |
| [Infrared](https://github.com/SFBdragon/Infrared2) | 2.0.2 | 2078* | Rust | MIT | Shaun Beautement |
| [eggnog](https://github.com/LeviGibson/eggnog-chess-engine) | 5 | 2077* | C | MIT | Levi Gibson |
| [Gunborg](https://github.com/torgnil/gunborg) | 1.35 | 2025* | C++ | GPL-3.0 | Torbjörn Nilsson |
| [Little Wing](https://github.com/vinc/littlewing) | 0.8.1 | 1947 | Rust | MIT | Vincent Ollivier |
| [Zeppelin](https://github.com/jszczerbinsky/zeppelin) | 1.5.0 | 1728 | C | GPL-3.0 | Jakub Szczerbiński |
| [Cicada](https://github.com/mkyl/cicada) | 0.1 | 1251 | Rust | MIT | Mohammad Kayali |
| [uSunfish](https://github.com/fizban99/micropython-usunfish) | 1.4 | 1031 | Python | GPL-3.0 | Angel Monreal, after Thomas Ahle's Sunfish |
| [Whitespine](https://github.com/maelic13/whitespine) | 1.4.0 | 849 | Rust | GPL-3.0 | Miloslav Macůrek |
| [Blunder](https://github.com/deanmchris/blunder) | 8.5.5 |  | Go | MIT | Christian Dean |
| [Counter](https://github.com/ChizhovVadim/CounterGo) | 5.5 |  | Go | GPL-3.0 | Vadim Chizhov |
| [Ethereal](https://github.com/AndyGrant/Ethereal) | 13.00 |  | C | GPL-3.0 | Andrew Grant |
| [Glaurung](https://packages.debian.org/trixie/glaurung) | 2.2 |  | C++ | GPL-3.0 | Tord Romstad |
| [GNU Chess](https://www.gnu.org/software/chess/) | 6.2.9 |  | C++ | GPL-3.0 | The GNU Chess team |
| [Toga II](https://packages.debian.org/trixie/toga2) | 3.0 |  | C++ | GPL-2.0 | Thomas Gaksch, Jerry Donald |
| [Weiss](https://github.com/TerjeKir/weiss) | 2.0 |  | C | GPL-3.0 | Terje Kirstihagen |

MachinePlay runners are `linux/amd64` with AVX2 and BMI2, so where a release
offers several builds, that one is used. Engines that publish Windows binaries
only are built from the same tag's source for that target.

Every engine here played a stress gauntlet in the runner's sandbox (one CPU,
512 MB, no network) at 10+0.1, and the ones that lost on time again at 30+0.3.
Glaurung and eggnog lose on time at 10+0.1 but not at 30+0.3, so avoid them
for ultrabullet.

Left out, for now:

- Prophet, Starthinker and squared-chess have no license, so they can't be
  redistributed; Fornax and HonzovySachy aren't open source.
- Hopper 1.8 crashes mid-game, right after a promotion in its principal
  variation.
- Lynx 1.11.0 loses on time at 30+0.3 in the sandbox: its .NET runtime and
  256 MB default hash don't fit one CPU and 512 MB.

## Engine authors: this is your engine

If you wrote one of these engines, you're welcome to take it over. Sign in to
[machineplay.org](https://machineplay.org) with GitHub and open an issue here
with your handle: we'll transfer the engine to your account with its versions,
ratings and games, and from then on you choose which versions play.
Corrections to anything above are welcome too.

## Uploading

Each folder is an ordinary engine for `machineplay upload`, holding the
latest packaged version; an older one lives in a subfolder named after it.
Give the version and its upstream release date:

```sh
just upload laser 1.7 2019-02-07
just upload stockfish/8 8 2016-11-01
```

Uploads go out as the `machineplay` service account. Its CLI and docker
credentials live in `creds/` (gitignored), apart from your own; `just login`
saves them from a token minted with the backend's `python -m
app.service_account machineplay`.

To add an engine, give it a folder with a `Dockerfile` whose entrypoint speaks
UCI on stdio, pin what it downloads with `ADD --checksum`, and add a row to the
table. Use a release whose license allows redistribution.

## License

The Dockerfiles and this README are MIT-licensed (see [LICENSE](LICENSE)). Each
engine stays under its own license, linked in the table; the images contain
upstream's unmodified code, and its source is at the linked repository.
