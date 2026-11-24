# Third-party engines on MachinePlay

Open-source UCI chess engines, packaged so they can play on
[machineplay.org](https://machineplay.org). They give new engines a rating
ladder to climb, from world-class down to beginner level.

None of these engines were written by MachinePlay. Each folder holds one
`Dockerfile` that fetches an unmodified upstream release (pinned by URL and
SHA-256) or builds one from its tagged source. The credit, and the license,
belong to the authors linked below.

## The ladder

Elo is the [Computer Chess Index](https://computer-chess-index.github.io/cci/)
short-time-control rating (8+0.08s, one E-core). It's there to order the
field: MachinePlay rates every engine itself, on its own hardware and time
controls.

| Engine | Version | CCI Elo | Language | License | Author |
|---|---|---:|---|---|---|
| [Stockfish](https://github.com/official-stockfish/Stockfish) | 19 | 3598 | C++ | GPL-3.0 | The Stockfish developers |
| [Reckless](https://github.com/codedeliveryservice/Reckless) | 0.9.0 | 3519 | Rust | AGPL-3.0 | Arseniy Surkov |
| [Koivisto](https://github.com/Luecx/Koivisto) | 9.0 | 3266 | C++ | GPL-3.0 | Finn Eggers |
| [Laser](https://github.com/jeffreyan11/laser-chess-engine) | 1.7 | 2754 | C++ | GPL-3.0 | Jeffrey An, Michael An |
| [Lozza](https://github.com/op12no2/lozza) | 11.0 | 2608 | JavaScript | [own, permissive](https://github.com/op12no2/lozza/blob/main/LICENCE) | Colin Jenkins |
| [byte-knight](https://github.com/DeveloperPaul123/byte-knight) | 4.0.0 | 2307 | Rust | GPL-3.0 | Paul T |
| [Little Wing](https://github.com/vinc/littlewing) | 0.8.1 | 1994 | Rust | MIT | Vincent Ollivier |
| [Zeppelin](https://github.com/jszczerbinsky/zeppelin) | 1.5.0 | 1777 | C | GPL-3.0 | Jakub Szczerbiński |
| [Cicada](https://github.com/mkyl/cicada) | 0.1 | 1288 | Rust | MIT | Mohammad Kayali |
| [uSunfish](https://github.com/fizban99/micropython-usunfish) | 1.4 | 1057 | Python (PyPy) | GPL-3.0 | Angel Monreal, after Thomas Ahle's Sunfish |
| [Whitespine](https://github.com/maelic13/whitespine) | 1.4.0 | 852 | Rust | GPL-3.0 | Miloslav Macůrek |

MachinePlay runners are `linux/amd64` with AVX2, so where a release offers
several builds, the AVX2 one is used.

## Engine authors: this is your engine

If you wrote one of these engines, you're welcome to take it over. Sign in to
[machineplay.org](https://machineplay.org) with GitHub and upload it yourself
with the [`machineplay` CLI](https://github.com/MachinePlay/machineplay), so
it lives under your name and you choose which versions play. Then open an
issue here and we'll retire our copy.

If you'd rather your engine not be on MachinePlay at all, open an issue and
it comes down, no questions asked. Corrections to anything above are welcome
too.

## Uploading

Each folder is an ordinary engine for `machineplay upload`:

```sh
just upload laser 1.7
```

To add an engine, give it a folder with a `Dockerfile` whose entrypoint speaks
UCI on stdio, pin what it downloads with `ADD --checksum`, and add a row to the
table. Use a release whose license allows redistribution.

## License

The Dockerfiles and this README are MIT-licensed (see [LICENSE](LICENSE)). Each
engine stays under its own license, linked in the table; the images contain
upstream's unmodified code, and its source is at the linked repository.
