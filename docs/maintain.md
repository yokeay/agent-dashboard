# 维护记录

## v0.1.0 - 2026-07-16

### 变更内容
- 初始化项目骨架
- Rust 后端 (actix-web 4) 基础 API
- Vue3 + TypeScript + Vite 前端基础框架
- WASM 计算模块集成
- Docker 部署配置
- 文档体系建立

### 影响范围
- 全项目初始化，无存量影响

### 功能列表
- 后端健康检查 API (`/api/health`)
- 后端信息 API (`/api/info`)
- 前端首页 + Dashboard 页面
- WASM greet / compute_stats 函数
- Docker 多阶段构建
