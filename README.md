# UPM - helloworld

Example and initial package for building to UPM.
To work with that, you will need [`upm-build`](https://github.com/OpenspaceOS/upm-build) package.

# Short tutorial

There is some very important files:
- [`METADATA.json`](./METADATA.json) * - has main metadata like name, version, filemap and other
- [`PREINSTALL.sh`](./PREINSTALL.sh) and [`POSTINSTALL.sh`](./POSTINSTALL.sh) - files that run before and after installing a package
- [`PREREMOVE.sh`](./PREREMOVE.sh) and [`POSTREMOVE.sh`](./POSTREMOVE.sh) - files that run before and after removing a package
- [`REINSTALL.sh`](./REINSTALL.sh) - runs on upgrade or reinstall, useful if breaks stability of package
- [`BUILD.sh`](./BUILD.sh) - creates and builds the root files, then puts that in `ROOT.tar.zstd`

> \![NOTE]
> * - Don't rename this file, that will break your package

# First steps

1. Clone repo - install and run `$ upm-build init` or `$ git clone https://github.com/OpenspaceOS/helloworld.git my-project`;
2. Edit main scripts - they're listed in [short tutorial](#short-tutorial);
3. Put your program here - src files or libraries;
4. Run build - `$ ./BUILD.sh`;
5. Create .upf file - put main scripts, `METADATA.json` and `ROOT.tar.zstd` in `upf/` directory, then, run `$ upm-build sha sign tar`;
6. Distribute - publish your new `.upf` file anywhere: official repositories or your site.
