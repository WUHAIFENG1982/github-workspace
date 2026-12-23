# GitHub 仓库工作区

本目录是本地 GitHub 工作区，已初始化为 Git 仓库，并关联 GitHub 账号 `WUHAIFENG1982`（https://github.com/WUHAIFENG1982）。

## 目录结构

```
D:\GitHub仓库\
├── README.md              本说明
├── .gitignore             忽略规则（projects/ 下内容默认不跟踪）
└── projects\              所有项目仓库代码放在这里
    └── <项目名>\          每个项目是一个独立的 Git 仓库
```

说明：

- 父仓库（本目录）只记录工作区级的说明与脚本。
- `projects\<项目名>` 下的每个目录都是单独 clone 或 init 的 Git 仓库，各自绑定自己的 GitHub 远程地址，互不干扰。
- 父仓库的 `.gitignore` 已忽略 `projects/*`，避免嵌套仓库互相污染。

## 本地 Git 配置

| 项 | 值 |
| --- | --- |
| Git 版本 | 2.56.1.windows.2（便携版，路径 `C:\Users\Wu\Git`） |
| user.name | WUHAIFENG1982 |
| user.email | 372534666+WUHAIFENG1982@users.noreply.github.com |
| 默认分支 | main |
| 认证方式 | SSH 密钥 `~/.ssh/id_ed25519_github`（已登记到 GitHub 账号） |
| 传输通道 | `ssh.github.com:443`（本机网络下 HTTPS git 地址会被重置，必须走 443 SSH） |

> 已设置 `url."git@github.com:".insteadOf "https://github.com/"`，因此从网页复制的 `https://github.com/...` 地址会被自动改写为 SSH，无需手工替换。

## 常用命令

克隆一个新项目到工作区：

```powershell
cd D:\GitHub仓库\projects
git clone https://github.com/<用户名>/<仓库名>.git
```

把已有本地代码纳入管理：

```powershell
cd D:\GitHub仓库\projects
mkdir <项目名>; cd <项目名>
git init -b main
git remote add origin https://github.com/WUHAIFENG1982/<仓库名>.git
```

在工作区内查看所有项目的状态：

```powershell
Get-ChildItem D:\GitHub仓库\projects -Directory | ForEach-Object {
    Push-Location $_.FullName
    if (Test-Path .git) { "== $($_.Name) =="; git status -sb }
    Pop-Location
}
```
