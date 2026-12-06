{
  fetchFromGitHub,
  orca-slicer,
}:

orca-slicer.overrideAttrs (old: {
  pname = "orca-slicer-dev";
  version = "2.6.0-dev";

  src = fetchFromGitHub {
    owner = "OrcaSlicer";
    repo = "OrcaSlicer";
    rev = "f939e2b1eb0e2063873d3f60f62ddb4baf694255";
    hash = "sha256-g4AHrvXXOR9gP+0LfPw+80ESFWSzbsyof/elmhbi8lI=";
  };

  meta = old.meta // {
    changelog = "https://github.com/OrcaSlicer/OrcaSlicer/commits/master";
  };
})
