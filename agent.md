# Agent Guide

## Project Type

本项目是一个 **skills 库**。

## Source Layout

skills 源码位于：`src/skills`

> **注意**：每次请修改 `src` 下面的 skills，`src` 下面的 skills 是源码。

## Debug Workflow

为了方便调试，每次修改完成后，请执行：`./sync.sh`

该脚本会将本地 skills 同步到以下四个位置：

- 项目目录下：`.codex/skills`
- 用户目录下：`~/.codex/skills`
- 项目目录下：`.agent/skills`
- 用户目录下：`~/.gemini/antigravity/skills`

> **注意**：同步过程仅覆盖已存在的同名文件，不会删除目标目录下的其他文件。
