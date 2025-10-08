# 智能日志分析平台 - 前端

基于 Vue3 + Vite + Element Plus + ECharts 构建的现代化日志分析平台前端。

## ✨ 技术栈

- **框架**: Vue 3.3.4 (Composition API)
- **构建工具**: Vite 4.4.9
- **UI组件库**: Element Plus 2.3.14
- **状态管理**: Pinia 2.1.6
- **路由**: Vue Router 4.2.4
- **图表**: ECharts 5.4.3 + Vue-ECharts 6.6.1
- **HTTP客户端**: Axios 1.5.0
- **日期处理**: Day.js 1.11.9
- **样式**: Sass

## 🎨 设计特点

- ✅ 现代扁平化设计
- ✅ 浅色/深色主题切换
- ✅ 响应式布局（PC/平板/移动端）
- ✅ 动画过渡效果
- ✅ 渐变色卡片
- ✅ 圆角设计
- ✅ 悬浮阴影
- ✅ ECharts 数据可视化

## 📂 项目结构

```
frontend/
├── public/                  # 静态资源
├── src/
│   ├── api/                # API接口
│   │   ├── request.js      # Axios封装
│   │   ├── user.js         # 用户相关API
│   │   ├── log.js          # 日志相关API
│   │   ├── alarm.js        # 告警相关API
│   │   └── dashboard.js    # Dashboard API
│   ├── assets/             # 资源文件
│   ├── components/         # 公共组件
│   ├── layout/             # 布局组件
│   │   └── index.vue       # 主布局（侧边栏+头部）
│   ├── router/             # 路由配置
│   │   └── index.js        # 路由定义
│   ├── stores/             # Pinia状态管理
│   │   ├── user.js         # 用户状态
│   │   └── theme.js        # 主题状态
│   ├── styles/             # 全局样式
│   │   └── index.scss      # 主样式文件
│   ├── views/              # 页面组件
│   │   ├── Login.vue       # 登录页
│   │   ├── Dashboard.vue   # 仪表盘
│   │   ├── LogSearch.vue   # 日志检索
│   │   ├── LogSource.vue   # 日志采集配置
│   │   ├── NetworkLog.vue  # 网络日志接收
│   │   ├── Alarm.vue       # 告警管理
│   │   ├── Statistics.vue  # 统计分析
│   │   └── System.vue      # 系统管理
│   ├── App.vue             # 根组件
│   └── main.js             # 入口文件
├── index.html              # HTML模板
├── vite.config.js          # Vite配置
├── package.json            # 依赖配置
└── README.md               # 项目说明
```

## 🚀 快速开始

### 1. 安装依赖

```bash
cd frontend
npm install
```

### 2. 启动开发服务器

```bash
npm run dev
```

访问: http://localhost:3000

### 3. 构建生产版本

```bash
npm run build
```

### 4. 预览生产版本

```bash
npm run preview
```

## 🎯 主要页面

### 1. 登录页 (`/login`)
- 渐变背景
- 双栏布局
- 表单验证
- 加载动画
- 测试账号提示

### 2. 仪表盘 (`/dashboard`)
- 统计卡片（今日日志、错误、告警、采集源）
- 日志量趋势图（ECharts折线图）
- 日志级别分布（ECharts饼图）
- 系统分布柱状图
- 最近告警列表

### 3. 日志检索 (`/log-search`)
- 高级检索表单
- 结果表格（分页、排序）
- 日志详情弹窗
- 导出功能
- 缓存命中标识

### 4. 日志采集配置 (`/log-source`)
- 采集源列表
- 新建/编辑采集源
- 启用/禁用开关
- 实时状态更新

### 5. 网络日志接收 (`/network-log`)
- 端口监听状态
- 实时日志流
- 接收统计

### 6. 告警管理 (`/alarm`)
- 告警规则列表
- 告警记录表格
- 处理告警
- 告警详情

### 7. 统计分析 (`/statistics`)
- 多图表组合
- 时间维度切换
- 数据导出

### 8. 系统管理 (`/system`)（仅管理员）
- 用户管理
- 系统配置
- 操作日志

## 🎨 主题切换

系统支持亮色/暗色主题切换：

- 点击顶部导航栏的主题切换按钮
- 自动保存用户偏好到 localStorage
- 动画过渡效果

## 🔐 权限控制

- 路由守卫：未登录自动跳转登录页
- 角色权限：管理员(role=1)可访问系统管理页面
- Token认证：所有API请求自动携带Token
- 自动登出：Token过期自动跳转登录

## 📊 图表配置

ECharts 图表统一配置：

- 渐变色
- 平滑曲线
- 阴影效果
- 响应式自适应
- 交互提示

## 🎯 API代理配置

开发环境自动代理到后端：

```javascript
// vite.config.js
proxy: {
  '/api': {
    target: 'http://localhost:8080',
    changeOrigin: true
  }
}
```

## 📱 响应式设计

- **桌面端** (≥1200px): 完整布局
- **平板端** (768px-1199px): 自适应布局
- **移动端** (<768px): 收缩侧边栏

## ⚙️ 开发配置

### Vite 配置

- 端口: 3000
- 自动打开浏览器
- API代理到 8080
- 路径别名: `@` = `src/`

### Element Plus 配置

- 完整引入
- 中文语言包
- 暗黑模式支持
- 图标自动注册

## 🔧 环境变量

创建 `.env.development` 和 `.env.production`:

```env
# 后端API地址
VITE_API_BASE_URL=http://localhost:8080
```

## 📝 开发建议

1. **组件复用**: 公共组件放在 `components/` 目录
2. **API统一管理**: 所有接口放在 `api/` 目录
3. **状态管理**: 复杂状态使用 Pinia
4. **样式规范**: 使用 Sass 变量和混入
5. **代码格式**: 使用 ESLint + Prettier

## 🎨 UI组件示例

### 统计卡片

```vue
<div class="stat-card">
  <div class="stat-value">1,234</div>
  <div class="stat-label">今日日志</div>
</div>
```

### ECharts 图表

```vue
<v-chart :option="chartOption" style="height: 400px" autoresize />
```

## 🐛 常见问题

### 1. 端口被占用

修改 `vite.config.js` 中的 `server.port`

### 2. API请求失败

检查后端服务是否启动在 8080 端口

### 3. 样式不生效

确保安装了 `sass` 依赖

### 4. 图表不显示

检查 ECharts 数据格式是否正确

## 🔗 相关链接

- [Vue 3 文档](https://cn.vuejs.org/)
- [Element Plus 文档](https://element-plus.org/)
- [ECharts 文档](https://echarts.apache.org/)
- [Pinia 文档](https://pinia.vuejs.org/)
- [Vite 文档](https://cn.vitejs.dev/)

## 📄 License

本项目仅供学习交流使用。

---

**测试账号**：
- 管理员：admin / 123456
- 运维人员：operator1 / 123456

