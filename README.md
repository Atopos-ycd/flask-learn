# flask-learn

Flask 学习项目。包含可运行的最小示例、锁定的依赖、环境清单与一键自检脚本。

- 仓库：https://github.com/Atopos-ycd/flask-learn
- 本地路径：`C:\Users\Administrator\Documents\flask-learn`

> 本文档中的版本号均为实际命令输出，未使用推测值。采集时间：2026-12-09。

---

## 1. 快速开始

```powershell
cd C:\Users\Administrator\Documents\flask-learn
.\.venv\Scripts\Activate.ps1
flask --app app run --debug
```

浏览器打开 http://127.0.0.1:5000

可用路由：

| 路由 | 说明 |
|---|---|
| `/` | 渲染 HTML 模板，显示当前时间 |
| `/hello/<name>` | 返回 JSON，如 `/hello/小明` |

不想激活环境时，可直接用 venv 里的解释器：

```powershell
.\.venv\Scripts\python.exe -m flask --app app run --debug
```

---

## 2. 环境清单

| 软件 / 组件 | 版本要求 | 当前版本（实测） | 验证命令 | 状态 |
|---|---|---|---|---|
| Windows | 11，Build ≥ 22000 | 11 专业版 Build 26100 | `[Environment]::OSVersion.Version` | ✅ |
| PowerShell | ≥ 5.1 | 5.1.26100.7019 | `$PSVersionTable.PSVersion` | ✅ |
| Python（项目用） | 3.10–3.12，本项目锁 3.12 | 3.12.10（`D:\python`） | `python --version` | ✅ |
| py 启动器 | 任意（多版本切换） | 已装，含 3.11 / 3.12 / 3.13 | `py -0p` | ✅ |
| pip（venv 内） | ≥ 24.0 | 26.3 | `.\.venv\Scripts\python.exe -m pip --version` | ✅ |
| venv | Python 标准库 | 可用，`Activate.ps1` 存在 | `Test-Path .\.venv\Scripts\Activate.ps1` | ✅ |
| Flask | 3.1.3（锁定） | 3.1.3 | `.\.venv\Scripts\python.exe -m flask --version` | ✅ |
| Werkzeug | 按 `requirements.txt` | 3.1.9 | `python -m pip list` | ✅ |
| Jinja2 | 按 `requirements.txt` | 3.1.6 | `python -m pip list` | ✅ |
| Click | 按 `requirements.txt` | 8.5.1 | `python -m pip list` | ✅ |
| MarkupSafe | 按 `requirements.txt` | 3.0.4 | `python -m pip list` | ✅ |
| itsdangerous | 按 `requirements.txt` | 2.2.0 | `python -m pip list` | ✅ |
| blinker | 按 `requirements.txt` | 1.9.0 | `python -m pip list` | ✅ |
| Git | ≥ 2.30 | 2.56.1.windows.2 | `git --version` | ✅ |
| Git 身份 | name + email 必填 | 陈子豪 / 3295544102@qq.com | `git config --global user.name` | ✅ |
| 执行策略（CurrentUser） | `RemoteSigned` | RemoteSigned | `Get-ExecutionPolicy -Scope CurrentUser` | ✅ |
| pip 镜像 | 可选 | 清华源 | `pip config list` | ✅ |
| 远程仓库 | 可推送 | `Atopos-ycd/flask-learn` | `git remote -v` | ✅ |

### 版本说明（重要）

本机同时存在多个 Python：

| 入口 | 版本 | 用途 |
|---|---|---|
| `python` / `py -3.12` | 3.12.10 | **本项目使用**，venv 由它创建 |
| `py`（默认） | 3.13.7 | 其他用途，**不要**用它建本项目 venv |
| `py -3.11` | 3.11.x | 其他用途 |

因此创建虚拟环境时必须写死版本：

```powershell
py -3.12 -m venv .venv
```

pip 现状：3.13 → 26.3、venv → 26.3、3.12 全局 → 25.0.1（保持原样，够用）。

---

## 3. 从零搭建（换电脑时照做）

> 全部命令均为用户级操作，仅在安装 Git 时需要管理员权限。

### 3.1 检查现有环境

```powershell
python --version
py -0p
pip --version
git --version
Get-ExecutionPolicy -Scope CurrentUser
```

### 3.2 安装 Python 3.12（缺失时）

```powershell
winget install --id Python.Python.3.12 -e --source winget
```

或用 `py` 启动器安装器，勾选 “py launcher” 与 “Add python.exe to PATH”。

### 3.3 安装 Git（需管理员）

```powershell
winget install --id Git.Git -e --source winget --accept-source-agreements --accept-package-agreements
```

装完**新开一个 PowerShell 窗口**，再验证 `git --version`。

### 3.4 允许激活脚本运行

```powershell
Get-ExecutionPolicy -Scope CurrentUser
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
```

### 3.5 配置 pip 镜像（国内建议）

```powershell
py -3.12 -m pip config --user set global.index-url https://pypi.tuna.tsinghua.edu.cn/simple
py -3.12 -m pip config --user set global.timeout 60
```

配置写入 `%APPDATA%\pip\pip.ini`，对所有 Python 生效。恢复官方源：

```powershell
pip config unset global.index-url
```

### 3.6 创建虚拟环境并安装依赖

```powershell
cd C:\Users\Administrator\Documents\flask-learn
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install --upgrade pip
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

### 3.7 配置 Git 身份

```powershell
git config --global user.name "陈子豪"
git config --global user.email "3295544102@qq.com"
git config --global init.defaultBranch main
```

---

## 4. 验证与自检

### 4.1 一键自检

```powershell
cd C:\Users\Administrator\Documents\flask-learn
powershell -ExecutionPolicy Bypass -File .\scripts\check-env.ps1
```

输出 14 项 `[PASS]`，失败项会打印 `[FAIL]` 与修复命令，退出码非 0。

### 4.2 最短验证

```powershell
py -3.12 --version
.\.venv\Scripts\python.exe -m pip --version
.\.venv\Scripts\python.exe -m flask --version
git --version
Get-ExecutionPolicy -Scope CurrentUser
git status -sb
```

期望结果：

```
Python 3.12.10
pip 26.3 ... (python 3.12)
Flask 3.1.3 / Python 3.12.10 / Werkzeug 3.1.9
git version 2.56.1.windows.2
RemoteSigned
## main...origin/main
```

---

## 5. 常见问题排查

| 现象 | 原因 | 处理 |
|---|---|---|
| `无法将“git”项识别为 cmdlet` | 当前窗口继承的是安装前的 PATH | 新开 PowerShell 窗口；或用 `& 'C:\Program Files\Git\cmd\git.exe' --version` 验证 |
| `python` 弹出 Microsoft Store | `WindowsApps\python.exe` 是 0 字节别名占位 | 调整 PATH 顺序，或关闭“应用执行别名” |
| `Activate.ps1 无法加载，因为在此系统上禁止运行脚本` | 执行策略为 Restricted | `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` |
| `No module named flask` | 未激活 venv，或装到了全局 | 用 `.\.venv\Scripts\python.exe -m pip install -r requirements.txt` |
| `No module named pip` | ensurepip 未初始化 | `py -3.12 -m ensurepip --upgrade` |
| 安装很慢 / 超时 | 未走镜像 | 检查 `pip config list`；临时加 `-i https://pypi.tuna.tsinghua.edu.cn/simple` |
| `rejected (fetch first)` | 远程有新提交 | `git pull --rebase` 后再 `git push` |
| push 要求登录 | 凭据丢失 | 浏览器授权（凭据存于 Windows 凭据管理器）；必要时 `git credential-manager github logout` |
| 提交信息/文件名中文乱码 | 控制台 GBK 显示问题 | 实际存储为 UTF-8，用 `git log --format=%B` 或编辑器核对即可 |
| `LF will be replaced by CRLF` 警告 | Windows 换行符差异 | 可加 `.gitattributes`（`* text=auto`），不影响功能 |

---

## 6. Git 工作流

### 日常三步

```powershell
git add .
git commit -m "说明这次改了什么"
git push
```

### 首次关联远程（已完成，供参考）

```powershell
git remote add origin https://github.com/<用户名>/flask-learn.git
git push -u origin main
```

### 查看状态

```powershell
git status -sb
git log --oneline -5
git remote -v
```

---

## 7. 目录结构

```
flask-learn/
├─ .gitignore            # 排除 .venv、缓存、.env
├─ ENVIRONMENT.md        # 环境清单（详细版）
├─ README.md             # 本文档
├─ app.py                # Flask 最小示例
├─ requirements.txt      # 依赖锁定（7 个包）
├─ scripts/
│  └─ check-env.ps1      # 一键自检脚本
└─ .venv/                # 虚拟环境（不纳入版本控制）
```

---

## 8. 依赖清单

`requirements.txt` 内容：

```
blinker==1.9.0
click==8.5.1
Flask==3.1.3
itsdangerous==2.2.0
Jinja2==3.1.6
MarkupSafe==3.0.4
Werkzeug==3.1.9
```

重新生成：

```powershell
.\.venv\Scripts\python.exe -m pip freeze > requirements.txt
```

> 注意：`flask.__version__` 在 Flask 3.2 起将被移除，取版本请用
> `python -c "import importlib.metadata as m; print(m.version('flask'))"`。
