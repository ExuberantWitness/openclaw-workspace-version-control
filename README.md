# 🔐 OpenClaw Workspace Version Control

> **AI Agent Memory Safety System** - Give your AI agent a "time machine" for safe evolution

[![OpenClaw Skill](https://img.shields.io/badge/OpenClaw-Skill-blue)](https://openclaw.ai)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Version](https://img.shields.io/badge/version-1.0.0-green.svg)](https://github.com/ExuberantWitness/openclaw-workspace-version-control)

## 🎯 What is this?

This is a **version control system specifically designed for AI agents**, solving the critical problem of **memory pollution** and **unsafe evolution**.

### The Problem

AI agents continuously learn and evolve:
```
Learn → Memorize → Evolve → Continue...
```

But what if:
- ❌ The AI learns **incorrect information**?
- ❌ Memory gets **polluted**?
- ❌ An unsafe **skill is installed**?
- ❌ Configuration **breaks**?
- ❌ **No way to rollback!**

### The Solution

This system provides AI agents with a **"time machine"**:
```
Learn → Memorize → Version Save → Problem Detected → Rollback → Continue...
```

**Features**:
- ✅ **Memory Safety**: Rollback polluted memories
- ✅ **Skill Safety**: Revert unsafe skills
- ✅ **Config Safety**: Restore broken configurations
- ✅ **Safe Experimentation**: Branch for testing
- ✅ **History Tracking**: Trace all changes

## 🚀 Quick Start

### Installation

```bash
# Clone the repository
git clone https://github.com/ExuberantWitness/openclaw-workspace-version-control.git
cd openclaw-workspace-version-control

# Run installation script
./install.sh
```

### Basic Usage

```bash
# Check status
openclaw-git status

# Create backup
openclaw-git backup

# View history
openclaw-git log 20

# Rollback to previous version
openclaw-git rollback HEAD~1

# Restore specific file
openclaw-git restore MEMORY.md
```

## 📖 Use Cases

### 1. Memory Pollution Recovery

```bash
# AI learned incorrect information
openclaw-git log 20           # Find correct version
openclaw-git rollback abc123  # Rollback
```

### 2. Unsafe Skill Revert

```bash
# Installed a potentially unsafe skill
openclaw-git restore skills/  # Restore skills directory
```

### 3. Safe Experimentation

```bash
# Create backup before experiment
openclaw-git backup

# Create experiment branch
openclaw-git branch test-new-config

# ... experiment ...

# If failed, switch back
git checkout master

# If succeeded, merge
openclaw-git merge test-new-config
```

## 🛡️ Safety Mechanisms

### Automatic Protection

The `.gitignore` file ensures:

- ✅ Sensitive information is NOT committed
- ✅ Large files are NOT tracked
- ✅ Temporary files are excluded
- ✅ Credentials are protected

### Tracked Content

```
✅ AGENTS.md          # Workspace configuration
✅ USER.md            # User information
✅ MEMORY.md          # Core memory
✅ IDENTITY.md        # Identity settings
✅ SOUL.md            # Personality
✅ TOOLS.md           # Tool configuration
✅ memory/            # Daily memories
✅ skills/            # Custom skills
✅ scripts/           # Tool scripts
```

## 📚 Documentation

- [Getting Started](docs/GETTING_STARTED.md) - Detailed installation guide
- [Best Practices](docs/BEST_PRACTICES.md) - Recommended usage patterns
- [Safety Guide](docs/SAFETY.md) - Understanding the safety mechanisms
- [Troubleshooting](docs/TROUBLESHOOTING.md) - Common issues and solutions

## 🎓 Examples

- [Basic Usage](examples/basic-usage.md) - Common operations
- [Memory Recovery](examples/memory-recovery.md) - Recovering from memory pollution
- [Safe Experiments](examples/safe-experiment.md) - Testing new configurations safely

## 🔧 Command Reference

| Command | Description | Example |
|---------|-------------|---------|
| `init` | Initialize repository | `openclaw-git init` |
| `status` | Show current status | `openclaw-git status` |
| `commit [msg]` | Commit changes | `openclaw-git commit "Update"` |
| `log [n]` | Show last n commits | `openclaw-git log 20` |
| `backup` | Create timestamped backup | `openclaw-git backup` |
| `rollback <id>` | Rollback to commit | `openclaw-git rollback abc123` |
| `restore <file>` | Restore file | `openclaw-git restore MEMORY.md` |
| `branch <name>` | Create branch | `openclaw-git branch test` |
| `merge <branch>` | Merge branch | `openclaw-git merge test` |
| `tag <name>` | Create tag | `openclaw-git tag v1.0` |

## 🆚 Comparison

### vs Traditional Git

| Feature | Traditional Git | This System |
|---------|----------------|-------------|
| **Target** | Source code | AI memory & config |
| **Scenario** | Software dev | AI evolution |
| **Key Problem** | Code changes | Memory pollution |
| **Safety Focus** | Code rollback | AI behavior safety |
| **Automation** | Manual commit | Auto backup |

### vs Database Snapshots

| Feature | DB Snapshots | This System |
|---------|--------------|-------------|
| **Target** | Structured data | Files + config + skills |
| **Granularity** | Whole DB | Single file or workspace |
| **Tracking** | Data changes | AI decision process |
| **Purpose** | Data recovery | AI safe evolution |

## 🌟 Why This Matters

### Fills a Gap in AI Agent Ecosystem

- ❌ **LangChain**: Has memory modules, but no version control
- ❌ **AutoGPT**: Has workspace, but no rollback
- ❌ **Mem0/MemGPT**: Focus on storage, no safety mechanisms

**This is the FIRST version control system designed specifically for AI agent safety.**

### Real-World Value

**For Users**:
- ✅ Confidence in AI learning
- ✅ Safe experimentation
- ✅ Quick error recovery

**For AI Agents**:
- ✅ Bold learning without fear
- ✅ Safe tool experimentation
- ✅ "Undo" capability

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

### Development Setup

```bash
# Clone repo
git clone https://github.com/ExuberantWitness/openclaw-workspace-version-control.git

# Run tests
./test.sh

# Submit PR
```

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Inspired by the need for safe AI evolution
- Built for OpenClaw ecosystem
- Thanks to all contributors

## 📧 Contact

- **GitHub**: [@ExuberantWitness](https://github.com/ExuberantWitness)
- **Issues**: [GitHub Issues](https://github.com/ExuberantWitness/openclaw-workspace-version-control/issues)

## 🗺️ Roadmap

- [ ] Automatic memory pollution detection
- [ ] Intelligent rollback suggestions
- [ ] Change impact analysis
- [ ] Integration with more AI frameworks
- [ ] Web UI for history visualization

---

**Star ⭐ this repo if you find it useful!**

**Made with ❤️ for the AI safety community**
