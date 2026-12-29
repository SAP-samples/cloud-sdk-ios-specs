# Releasing

To create new podspecs, based on previous podspecs, you can make use of the commands in `Makefile`.

To create new release folders for all SDK framework folders and copying `.podspec` files 

```bash
make copy_specs OLD_VERSION=6.0.2 NEW_VERSION=6.1.0
```

To replace the release version number in all `.podspec` files which were just created

```bash
make replace_in_specs OLD=6.0.2 NEW=6.1.0 IN_VERSION=6.1.0
```

To replace the iOS release version information in all `.podspec` files which were just created (Optional)

```bash
make replace_in_specs OLD=14.0 NEW=13.0 IN_VERSION=6.1.0
```

To add `:sha256` integrity digests to the new podspecs (**required; requires netrc**)

```bash
make add_sha256 VERSION=6.1.0 ROOT_URL=https://rbsc.repositories.cloud.sap/nexus3/repository/<nexus-repo-id>/ios
```

This downloads each xcframework zip, computes its SHA256, and patches `spec.source` in-place so CocoaPods can verify the download. The command is implemented in `scripts/add_sha256.sh`. It is idempotent (an existing `:sha256` is replaced, never duplicated) and all-or-nothing (if any download fails, no podspec is modified). The `ROOT_URL` must point to the Nexus repository that hosts the release artifacts for the given version — check the existing podspecs for the correct repo ID.

To download the zip files (for verification; **requires netrc**)

```bash
make download_zips VERSION=6.1.0
```

To test podspecs you can adjust `Podfile` in `.testing` folder and generate a project using those specs. See [here](./.testing/README.md) for more details
