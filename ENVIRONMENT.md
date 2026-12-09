# 环境安装清单（flask-learn）

> 生成时间：2026-12-09
> 原则：本文件所有版本号均来自实际命令输出，未使用任何推测值。
> 项目路径：`C:\Users\Administrator\Documents\flask-learn`

## 一、清单总表

| # | 软件 / 组件 | 版本要求 | 当前版本（实测） | 验证命令 | 状态 |
|---|---|---|---|---|---|
| 1 | Windows | Windows 11（Build ≥ 22000） | Windows 11 专业版 Build 26100 | `[Environment]::OSVersion.Version` | ✅ |
| 2 | PowerShell | ≥ 5.1 | 5.1.26100.7019 | `$PSVersionTable.PSVersion` | ✅ |
| 3 | Python（项目用） | 3.10 – 3.12（Flask 3.1 要求 ≥3.9；本项目锁定 3.12） | 3.12.10 | `python --version` | ✅ |
| 4 | py 启动器 | 任意（用于多版本切换） | 已装，可列出 3.11 / 3.12 / 3.13 | `py -0p` | ✅ |
| 5 | pip（项目 venv 内） | ≥ 24.0 | 26.3 | `.\.venv\Scripts\python.exe -m pip --version` | ✅ |
| 6 | venv 模块 | Python 标准库自带 | 可用，`Activate.ps1` 存在 | `Test-Path .\.venv\Scripts\Activate.ps1` | ✅ |
| 7 | Flask | == 3.1.3（见 `requirements.txt`） | 3.1.3 | `.\.venv\Scripts\python.exe -m flask --version` | ✅ |
| 8 | Werkzeug / Jinja2 / Click / MarkupSafe / itsdangerous / blinker | 以 `requirements.txt` 为准 | 3.1.9 / 3.1.6 / 8.5.1 / 3.0.4 / 2.2.0 / 1.9.0 | `.\.venv\Scripts\python.exe -m pip list` | ✅ |
| 9 | Git | ≥ 2.30（推荐最新） | 2.56.1.windows.2 | `git --version` | ✅ |
| 10 | Git 身份 | 必须配置 name + email | 陈子豪 / 3295544102@qq.com | `git config --global user.name` | ✅ |
| 11 | 执行策略（CurrentUser） | `RemoteSigned` 或更宽松 | RemoteSigned | `Get-ExecutionPolicy -Scope CurrentUser` | ✅ |
| 12 | pip 镜像 | 可选，国内建议 | `https://pypi.tuna.tsinghua.edu.cn/simple` | `pip config list` | ✅ |
| 13 | 远程仓库 | 可推送 | `https://github.com/Atopos-ycd/flask-learn.git` | `git remote -v` | ✅ |
| 14 | 本地 ↔ 远程 | 同步（0 ahead / 0 behind） | `## main...origin/main`，HEAD `e8d4fba` | `git status -sb` | ✅ |

## 二、逐项验收方法

### 1–2. 操作系统 / PowerShell
- **验收**：PowerShell 里执行 `[Environment]::OSVersion.Version`，主版本为 `10.0.26100`；`$PSVersionTable.PSVersion` 不低于 5.1。
- **失败排查**：低于 5.1 说明在用旧版控制台，改用“Windows PowerShell”或安装 PowerShell 7（`winget install Microsoft.PowerShell`）。

### 3–4. Python 与 py 启动器
- **验收**：`python --version` 输出 `Python 3.12.10`；`py -0p` 能列出 `-V:3.12`。
- **注意**：本项目固定使用 **3.12**（`python` 命令指向 `D:\python\python.exe`），而 `py` 的默认版本是 **3.13.7**。建 venv 时务必写 `py -3.12 -m venv .venv`，不要用裸 `py`。
- **失败排查**：
  - `python` 打开应用商店 → 那是 `WindowsApps\python.exe` 别名，检查 PATH 顺序或关闭“应用执行别名”。
  - `py` 找不到指定版本 → `py -0p` 查看已装版本；缺失时用 `winget install Python.Python.3.12`。

### 5. pip
- **验收**：`.\.venv\Scripts\python.exe -m pip --version` 显示 `pip 26.3 ... (python 3.12)`。
- **失败排查**：
  - `No module named pip` → `py -3.12 -m ensurepip --upgrade`。
  - 想升级 → `.\.venv\Scripts\python.exe -m pip install --upgrade pip`（无需管理员）。

### 6. venv
- **验收**：`.\.venv\Scripts\python.exe -c "import sys;print(sys.executable)"` 输出路径位于项目下的 `.venv`，而不是 `D:\python`。
- **失败排查**：
  - `.\.venv\Scripts\Activate.ps1 无法加载，因为在此系统上禁止运行脚本` → `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`。
  - 环境损坏 → 删除 `.venv` 后重建：`py -3.12 -m venv .venv`。

### 7. Flask
- **验收**：`.\.venv\Scripts\python.exe -m flask --version` 输出 `Flask 3.1.3`、`Python 3.12.10`、`Werkzeug 3.1.9`。
- **失败排查**：
  - `No module named flask` → 确认已激活 venv，再 `python -m pip install -r requirements.txt`。
  - 装到了全局 → 用 `.venv\Scripts\python.exe -m pip list` 检查，必要时重装到 venv。
  - 中文/路径报错 → 确认命令在项目根目录执行。

### 8. 依赖一致性
- **验收**：`.\.venv\Scripts\python.exe -m pip install -r requirements.txt --dry-run` 显示 `Would install` 为空或仅提示已满足。
- **失败排查**：`pip install -r requirements.txt` 补齐；版本冲突时先 `pip freeze` 备份再逐个排查。

### 9. Git
- **验收**：新开 PowerShell 窗口执行 `git --version`，输出 `git version 2.56.1.windows.2`。
- **失败排查**：
  - `无法将“git”项识别为 cmdlet` → 当前窗口是安装前的旧会话，**新开窗口**；仍失败则检查 `C:\Program Files\Git\cmd` 是否在 PATH。
  - 直接验证：`& 'C:\Program Files\Git\cmd\git.exe' --version`。

### 10. Git 身份
- **验收**：`git config --global user.name` 输出 `陈子豪`；`git config --global user.email` 输出 `3295544102@qq.com`。
- **失败排查**：缺失则 `git config --global user.name "..."` 与 `git config --global user.email "..."` 重新设置。

### 11. 执行策略
- **验收**：`Get-ExecutionPolicy -Scope CurrentUser` 返回 `RemoteSigned`。
- **失败排查**：返回 `Restricted`/`Undefined` 时执行 `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`（无需管理员）。

### 12. pip 镜像
- **验收**：`pip config list` 含 `global.index-url='https://pypi.tuna.tsinghua.edu.cn/simple'`；安装时出现 `Looking in indexes: https://pypi.tuna.tsinghua.edu.cn/simple`。
- **失败排查**：
  - 镜像不生效 → 确认配置文件 `%APPDATA%\pip\pip.ini` 存在；或用 `-i` 临时指定。
  - 想恢复官方源 → `pip config unset global.index-url`。
  - 证书/SSL 报错 → 检查系统时间与代理设置。

### 13–14. 仓库同步
- **验收**：`git remote -v` 指向 `Atopos-ycd/flask-learn`；`git status -sb` 显示 `## main...origin/main` 且无 `[ahead]`/`[behind]`；`git log --oneline -1` 为 `e8d4fba`。
- **失败排查**：
  - 首次 push 要求登录 → 用浏览器授权（凭据已存于 Windows 凭据管理器）；必要时 `git credential-manager github logout` 后重登。
  - `rejected (fetch first)` → 先 `git pull --rebase`，再 push。
  - 误改远程地址 → `git remote set-url origin <正确地址>`。

## 三、一键自检

项目内脚本：`scripts\check-env.ps1`

```powershell
cd C:\Users\Administrator\Documents\flask-learn
powershell -ExecutionPolicy Bypass -File .\scripts\check-env.ps1
```

输出 `[PASS]` 为通过，`[FAIL]` 会同时给出修复命令。

## 四、最短版本（只跑这些）

```powershell
py -3.12 --version
.\.venv\Scripts\python.exe -m pip --version
.\.venv\Scripts\python.exe -m flask --version
git --version
Get-ExecutionPolicy -Scope CurrentUser
git status -sb
```
