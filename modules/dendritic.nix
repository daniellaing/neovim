{inputs, ...}: {
  imports = with inputs.flake-file.flakeModules; [
    default
    auto-follow
    import-tree
    dendritic
  ];
}
