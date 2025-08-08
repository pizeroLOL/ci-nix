{
  buildDotnetModule,
  fetchFromGitHub,
  dotnetCorePackages,
  git,
}:

buildDotnetModule rec {
  pname = "classisland";
  version = "1.7.104.0";
  src = fetchFromGitHub {
    owner = "ClassIsland";
    repo = "ClassIsland";
    hash = "sha256-5CD/+hNr6al+asKIQ9M/WXUGNpYS9VLJLehxNwl23pw=";
    # hash = "sha256-KMcPwGIrznKmpOOXJChxReJoNn/lwFkzI0fyLcNcCgg=";
    fetchSubmodules = false;
    leaveDotGit = true;
    tag = "${version}";
    postFetch = ''
      cd $out
      git reset # magic
      
      # replace ssh link
      sed -i 's|git@github.com:|https://github.com/|g' .gitmodules
      
      git submodule status
      git submodule update --init --depth 1
      
      # mock git
      sed -i 's|ThisAssembly.Git.BaseTag|"${version}"|g' AssemblyInfo.cs
      sed -i "s|$\"{ThisAssembly.Git.BaseTag}+{ThisAssembly.Git.Sha}\"|${version}+$(git rev-parse HEAD)|g" AssemblyInfo.cs
      sed -i "s|$\"{AppVersion}-{AppCodeName}-{ThisAssembly.Git.Commit}({ThisAssembly.Git.Branch}) (Core {IAppHost.CoreVersion})\";|$\"{AppVersion}-{AppCodeName}-$(git rev-parse --short HEAD)(dev) (Core {IAppHost.CoreVersion})\";|g" ClassIsland.Core/AppBase.cs
      
      rm -rf .git
    '';
  };
  projectFile = "ClassIsland.Desktop/ClassIsland.Desktop.csproj";
  nugetDeps = ./deps.json;
  dotnet-sdk = dotnetCorePackages.sdk_8_0_1xx-bin;
  dotnet-runtime = dotnetCorePackages.sdk_8_0_1xx-bin;
  executables = [ "ClassIsland.Desktop" ];
  buildInputs = [ git ];
  packNupkg = false;
}
