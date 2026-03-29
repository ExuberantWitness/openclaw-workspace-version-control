---
name: workspace-version-control
description: "管理OpenClaw工作区的Git版本控制，实现记忆、skill、配置的阶段性保存、版本回退和安全防护。Use when: (1) 记忆可能被污染需要回退, (2) 重要修改前创建备份, (3) 实验性配置测试, (4) 恢复误删文件, (5) 查看工作区历史变更"
metadata:
  openclaw:
    emoji: "🔐"
    requires:
      bins: ["git"]
    install:
      - id: "git-setup"
        kind: "custom"
        script: |
          # 确保Git已安装
          if ! command -v git &> /dev/null; then
            echo "请先安装Git"
            exit 1
          fi
          
          # 初始化工作区Git仓库
          cd ~/.openclaw/workspace
          if [ ! -d ".git" ]; then
            git init
            git config user.name "OpenClaw Agent"
            git config user.email "openclaw@local"
            git add .
            git commit -m "Initial commit: OpenClaw workspace"
            echo "✓ 工作区Git仓库已初始化"
          else
            echo "✓ 工作区Git仓库已存在"
          fi
        bins: ["openclaw-git"]
        label: "初始化工作区版本控制"
---

# OpenClaw工作区版本控制 Skill

## 核心价值

这个skill解决了OpenClaw作为AI代理的**关键安全问题**：

1. **记忆污染**：AI可能学习到错误信息，导致记忆文件被污染
2. **配置错误**：实验性配置可能破坏稳定的工作环境
3. **数据丢失**：重要文件可能被误删或覆盖
4. **无法追溯**：没有历史记录，无法回退到之前的状态

**通过Git版本控制，可以安全地让AI进化，因为随时可以回退！**

---

## 何时使用

✅ **使用此skill的场景**：

1. **记忆可能被污染** - AI学习了错误信息，需要回退记忆
2. **重要修改前** - 在修改核心文件前创建备份
3. **实验性配置** - 测试新skill或配置时使用分支
4. **恢复误删文件** - 恢复被删除的重要文件
5. **查看历史变更** - 了解工作区如何演变
6. **阶段性保存** - 定期创建备份点
7. **不安全skill检测** - 回退到使用不安全skill之前的状态

❌ **不使用此skill的场景**：

- GitHub远程操作 → 使用 `github` skill
- 查看本地git仓库状态 → 直接使用 `git status`
- 克隆远程仓库 → 直接使用 `git clone`

---

## 快速开始

### 基本命令

所有命令都通过 `openclaw-git` 执行：

```bash
# 查看帮助
openclaw-git help

# 初始化（首次使用）
openclaw-git init

# 查看当前状态
openclaw-git status

# 提交更改
openclaw-git commit "描述性消息"

# 查看历史
openclaw-git log 20

# 创建备份
openclaw-git backup

# 回退版本
openclaw-git rollback <commit-id>
```

---

## 核心功能

### 1. 阶段性保存

**场景**：完成一个重要任务后保存状态

```bash
# 方法1：带描述的提交
openclaw-git commit "完成WBC算法注释工作"

# 方法2：创建备份（自动时间戳）
openclaw-git backup

# 方法3：创建标签（永久标记）
openclaw-git tag "v1.0-stable"
```

### 2. 版本回退

**场景**：记忆被污染，需要回退

```bash
# 1. 查看历史，找到正确版本
openclaw-git log 20

# 2. 查看差异，确认要回退的版本
openclaw-git diff abc123

# 3. 回退到指定版本（会提示确认）
openclaw-git rollback abc123
```

### 3. 恢复单个文件

**场景**：只恢复某个特定文件

```bash
# 恢复MEMORY.md到最新提交版本
openclaw-git restore MEMORY.md

# 恢复到特定版本
git checkout abc123 -- MEMORY.md
```

### 4. 实验分支

**场景**：测试新配置，怕搞坏现有设置

```bash
# 1. 创建备份
openclaw-git backup

# 2. 创建实验分支
openclaw-git branch test-new-skill

# 3. 在实验分支上修改
# ... 修改文件 ...

# 4. 如果成功，合并回主分支
git checkout master
openclaw-git merge test-new-skill

# 5. 如果失败，切回主分支
git checkout master
# 实验分支可删除：git branch -D test-new-skill
```

### 5. 不安全skill回退

**场景**：发现某个skill不安全，需要回退到使用它之前

```bash
# 1. 查看历史，找到安装skill之前的版本
openclaw-git log 30

# 2. 回退到那个版本
openclaw-git rollback abc123

# 或只恢复skills目录
openclaw-git restore skills/
```

---

## 安全机制

### 自动保护的内容

`.gitignore` 文件确保以下内容**不会被提交**：

- ✅ 敏感信息（`*_secret*.md`, `*_private*.md`）
- ✅ 凭证文件（`credentials/`, `secrets/`, `.env`）
- ✅ 大文件（`*.pth`, `*.pt`, `*.onnx`）
- ✅ 临时文件（`*.tmp`, `*.log`）
- ✅ 缓存目录（`cache/`, `downloads/`）

### 被跟踪的重要内容

```
✅ AGENTS.md          # 工作区配置
✅ USER.md            # 用户信息
✅ MEMORY.md          # 核心记忆
✅ IDENTITY.md        # 身份信息
✅ SOUL.md            # 人格设置
✅ TOOLS.md           # 工具配置
✅ HEARTBEAT.md       # 心跳配置
✅ memory/            # 日常记忆目录
✅ skills/            # 自定义skill目录
✅ scripts/           # 工具脚本目录
✅ research-briefs/   # 研究简报目录
```

---

## 完整命令列表

### 基本操作

| 命令 | 说明 | 示例 |
|------|------|------|
| `init` | 初始化Git仓库 | `openclaw-git init` |
| `status` | 查看当前状态 | `openclaw-git status` |
| `commit [msg]` | 提交更改 | `openclaw-git commit "修复记忆错误"` |
| `log [n]` | 查看最近n次提交 | `openclaw-git log 20` |
| `diff [commit]` | 查看差异 | `openclaw-git diff HEAD~1` |

### 回退操作

| 命令 | 说明 | 示例 |
|------|------|------|
| `rollback <commit>` | 回退到指定提交 | `openclaw-git rollback abc123` |
| `restore <file>` | 恢复指定文件 | `openclaw-git restore MEMORY.md` |
| `backup` | 创建带时间戳的备份 | `openclaw-git backup` |

### 分支管理

| 命令 | 说明 | 示例 |
|------|------|------|
| `branch <name>` | 创建并切换到新分支 | `openclaw-git branch experiment` |
| `branches` | 列出所有分支 | `openclaw-git branches` |
| `merge <branch>` | 合并指定分支 | `openclaw-git merge experiment` |

### 标签管理

| 命令 | 说明 | 示例 |
|------|------|------|
| `tag <name>` | 创建标签 | `openclaw-git tag v1.0` |
| `tags` | 列出所有标签 | `openclaw-git tags` |

---

## 最佳实践

### 1. 定期备份

```bash
# 每天结束工作时
openclaw-git backup

# 或配置自动备份（可选）
# crontab -e
# 0 * * * * cd ~/.openclaw/workspace && openclaw-git commit "Auto backup" > /dev/null 2>&1
```

### 2. 重要修改前提交

```bash
# 修改前
openclaw-git commit "准备修改XXX"

# 修改后
openclaw-git commit "完成XXX修改"
```

### 3. 使用描述性提交消息

```bash
# ❌ 不好
openclaw-git commit "更新"

# ✅ 好
openclaw-git commit "添加基金写作skill，包含写作指导和模板"
```

### 4. 实验使用分支

```bash
# 创建实验分支
openclaw-git branch test-new-skill

# 实验成功后合并
openclaw-git merge test-new-skill
```

### 5. 重要节点创建标签

```bash
# 项目里程碑
openclaw-git tag "v1.0-stable"

# 重大更改前
openclaw-git tag "before-major-refactor"
```

---

## 故障恢复

### 恢复到上一个版本

```bash
# 查看最近提交
openclaw-git log 5

# 回退到上一个版本
openclaw-git rollback HEAD~1
```

### 撤销未提交的更改

```bash
# 撤销所有未提交的更改
git checkout -- .

# 撤销特定文件的更改
git checkout -- MEMORY.md
```

### 查看文件历史

```bash
# 查看文件的提交历史
git log --follow MEMORY.md

# 查看文件的具体修改
git log -p MEMORY.md
```

---

## 与OpenClaw集成

### 在对话中使用

```
用户：帮我保存当前工作状态
我：[执行 openclaw-git backup]
   ✅ 已创建备份

用户：我觉得刚才的记忆更新有问题，回退一下
我：[执行 openclaw-git log 10]
   [执行 openclaw-git rollback HEAD~1]
   ✅ 已回退到上一个版本

用户：我刚才安装了一个skill，感觉不安全
我：[执行 openclaw-git log 20]
   [查看安装skill前的版本]
   [执行 openclaw-git rollback <commit>]
   ✅ 已回退到安装skill前的状态
```

### 在HEARTBEAT中使用

在 `HEARTBEAT.md` 中添加：

```markdown
# 心跳任务

- 检查是否有未提交的重要更改
- 如果有重要更改，提醒创建备份
- 定期检查工作区健康状态
```

---

## 高级用法

### 搜索历史

```bash
# 搜索提交消息
git log --grep="关键词"

# 搜索代码变更
git log -S "搜索内容"

# 查看某个文件的历史
git log --follow -- memory/2026-03-29.md
```

### 比较版本

```bash
# 比较两个提交
git diff abc123 def456

# 比较分支
git diff master experiment

# 只看文件名
git diff --name-only HEAD~5
```

### 查看统计

```bash
# 查看提交统计
git log --stat

# 查看每个作者的贡献
git shortlog -sn

# 查看最近活动的文件
git log --name-only --oneline | head -50
```

---

## 与GitHub skill的区别

| 功能 | workspace-version-control | github |
|------|--------------------------|--------|
| **关注点** | 本地版本控制 | GitHub远程操作 |
| **主要用途** | 记忆安全、回退 | PRs, issues, CI |
| **仓库类型** | 本地仓库 | 远程GitHub仓库 |
| **典型场景** | AI记忆污染、配置错误 | 代码协作、CI/CD |
| **命令工具** | `openclaw-git` | `gh` |

**互补关系**：两者可以配合使用
- `workspace-version-control` 管理本地状态和安全
- `github` 管理远程协作和CI/CD

---

## 维护

### 清理旧备份

```bash
# 列出所有标签
openclaw-git tags

# 删除不需要的标签
git tag -d backup_20260301_120000
```

### 压缩仓库

```bash
# 清理不必要的文件并优化本地仓库
git gc

# 检查仓库完整性
git fsck
```

---

## 注意事项

1. **敏感信息保护**：不要提交敏感信息到版本控制
2. **定期备份**：建议每天至少创建一次备份
3. **回退前确认**：回退会丢失未提交的更改
4. **实验使用分支**：测试新配置时使用分支
5. **描述性消息**：使用清晰的提交消息

---

## 文件位置

- **脚本**：`~/.openclaw/workspace/scripts/openclaw-git.sh`
- **命令**：`~/.local/bin/openclaw-git`
- **文档**：`~/.openclaw/workspace/GIT_README.md`
- **.gitignore**：`~/.openclaw/workspace/.gitignore`

---

**核心价值**：让AI可以安全地学习和进化，因为随时可以回退！

**关键场景**：
- ✅ 防止记忆污染
- ✅ 安全实验新配置
- ✅ 恢复误操作
- ✅ 历史追溯

**记住**：有了版本控制，你可以放心地让AI进化！
