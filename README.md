# ci-nix

[ClassIsland](https://github.com/ClasssIsland/ClassIsland) 的 nix 打包

## 本包含有：

### 暴力 patch

```bash
# mock git
sed -i 's|ThisAssembly.Git.BaseTag|"${version}"|g' AssemblyInfo.cs
sed -i "s|$\"{ThisAssembly.Git.BaseTag}+{ThisAssembly.Git.Sha}\"|${version}+$(git rev-parse HEAD)|g" AssemblyInfo.cs
sed -i "s|$\"{AppVersion}-{AppCodeName}-{ThisAssembly.Git.Commit}({ThisAssembly.Git.Branch}) (Core {IAppHost.CoreVersion})\";|$\"{AppVersion}-{AppCodeName}-$(git rev-parse --short HEAD)(dev) (Core {IAppHost.CoreVersion})\";|g" ClassIsland.Core/AppBase.cs
```

### 手动修改程序生成的 json

在 [`deps.json`](./deps.json) 删掉多余的 dotnet runtime

### 压根开不起来的报错

```log
Unhandled exception. System.ComponentModel.Win32Exception (13): Permission denied
    at System.Diagnostics.Process.set_PriorityClassCore(ProcessPriorityClass value)
    at System.Diagnostics.Process.set_PriorityClass(ProcessPriorityClass value)
    at ClassIsland.Program.SetProcessPriority(UInt32 priority) in /build/source/ClassIsland/Program.cs:line 172
    at ClassIsland.Program.AppEntry(String[] args, Action postInit) in /build/source/ClassIsland/Program.cs:line 104
    at ClassIsland.Desktop.Program.Main(String[] args) in /build/source/ClassIsland.Desktop/Program.cs:line 29
    at ClassIsland.Desktop.Program.<Main>(String[] args)
fish: Job 1, './result/bin/ClassIsland.Desktop' terminated by signal SIGABRT (Abort)
```

~~SO HELLOWRC FUCK YOU~~
