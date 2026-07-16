# Agent Dashboard

Agent 监控看板 - Rust 后端 + Vue3 前端 + WASM 一体化项目。

## 技术栈

| 层级 | 技术 |
|------|------|
| 后端 | Rust + actix-web 4 |
| 前端 | Vue 3 + TypeScript + Vite |
| WASM | Rust → wasm-bindgen |
| 部署 | Docker + docker-compose |

## 快速开始

```bash
# 构建 WASM
cd wasm && wasm-pack build --target web --out-dir ../frontend/public/wasm

# 启动后端
cd backend && cargo run

# 启动前端（新终端）
cd frontend && npm install && npm run dev
```

## 访问地址

- 前端: http://localhost:5173
- 后端 API: http://localhost:8080/api/health

## 项目结构

```
agent-dashboard/
├── backend/         # Rust 后端服务
├── frontend/        # Vue3 前端应用
├── wasm/            # WASM 计算模块
├── docs/            # 项目文档
├── docker-compose.yml
├── Dockerfile
└── VERSION
```

## 版本

v0.1.0
