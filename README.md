# baoctx – Nix package

This branch is updated automatically by GoReleaser on every release of
[baoctx](https://github.com/adfinis/baoctx). Do not edit `package.nix` by hand.

```bash
nix run github:adfinis/baoctx/nix
```

As a flake input:

```nix
inputs.baoctx = {
  url = "github:adfinis/baoctx/nix";
  inputs.nixpkgs.follows = "nixpkgs";
};
# then: inputs.baoctx.packages.${system}.default  or  inputs.baoctx.overlays.default
```
