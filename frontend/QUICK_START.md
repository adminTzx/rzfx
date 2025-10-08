# 🚀 前端快速启动指南

## 📋 前提条件

- Node.js >= 16.0.0
- npm >= 8.0.0 或 yarn >= 1.22.0

## ⚡ 5分钟启动

### 1. 进入前端目录

```bash
cd frontend
```

### 2. 安装依赖

```bash
npm install
```

或使用 yarn：

```bash
yarn
```

### 3. 启动开发服务器

```bash
npm run dev
```

### 4. 访问系统

浏览器访问：**http://localhost:3000**

### 5. 登录系统

使用测试账号登录：
- **管理员**: `admin` / `123456`
- **运维人员**: `operator1` / `123456`

---

## 🎯 完整步骤详解

### Step 1: 确保后端已启动

前端需要后端API支持，请先启动后端服务：

```bash
# 在项目根目录执行
cd ..
mvn spring-boot:run
```

后端服务运行在：**http://localhost:8080**

### Step 2: 安装依赖（首次）

```bash
cd frontend
npm install
```

**可能遇到的问题**：

#### 问题1：npm install 速度慢
**解决方案**：使用淘宝镜像

```bash
npm config set registry https://registry.npmmirror.com
npm install
```

#### 问题2：sass 安装失败
**解决方案**：单独安装

```bash
npm install sass --save-dev
```

#### 问题3：权限错误（Windows）
**解决方案**：以管理员身份运行 PowerShell

### Step 3: 启动开发服务器

```bash
npm run dev
```

**成功启动后会看到**：

```
  VITE v4.4.9  ready in 1234 ms

  ➜  Local:   http://localhost:3000/
  ➜  Network: http://192.168.1.100:3000/
  ➜  press h to show help
```

### Step 4: 开始使用

访问 http://localhost:3000，使用以下账号登录：

| 角色 | 用户名 | 密码 | 权限 |
|------|--------|------|------|
| 管理员 | admin | 123456 | 所有功能 |
| 运维人员 | operator1 | 123456 | 除系统管理外所有功能 |

---

## 📂 目录结构说明

```
frontend/
├── public/              # 静态资源（logo、favicon等）
├── src/
│   ├── api/            # API接口定义
│   │   ├── request.js  # Axios封装（自动添加Token）
│   │   ├── user.js     # 用户相关接口
│   │   ├── log.js      # 日志相关接口
│   │   ├── alarm.js    # 告警相关接口
│   │   └── dashboard.js # Dashboard接口
│   ├── components/     # 公共组件（可扩展）
│   ├── layout/         # 布局组件
│   │   └── index.vue   # 主布局（侧边栏+头部+内容）
│   ├── router/         # 路由配置
│   │   └── index.js    # 路由定义和守卫
│   ├── stores/         # Pinia状态管理
│   │   ├── user.js     # 用户信息（Token、角色）
│   │   └── theme.js    # 主题切换（明暗）
│   ├── styles/         # 全局样式
│   │   └── index.scss  # CSS变量、动画、卡片样式
│   ├── views/          # 页面组件
│   │   ├── Login.vue       # 登录页 ✅
│   │   ├── Dashboard.vue   # 仪表盘 ✅
│   │   ├── LogSearch.vue   # 日志检索 ✅
│   │   ├── LogSource.vue   # 日志采集配置 ✅
│   │   ├── NetworkLog.vue  # 网络日志接收 ✅
│   │   ├── Alarm.vue       # 告警管理 ✅
│   │   ├── Statistics.vue  # 统计分析 ✅
│   │   └── System.vue      # 系统管理 ✅
│   ├── App.vue         # 根组件
│   └── main.js         # 入口文件
├── index.html          # HTML模板
├── vite.config.js      # Vite配置（代理、路径别名）
├── package.json        # 依赖配置
├── README.md           # 项目文档
└── QUICK_START.md      # 本文件
```

---

## 🎨 功能预览

### 1. 登录页
- ✅ 渐变紫色背景
- ✅ 双栏布局（左侧插画，右侧表单）
- ✅ 表单验证
- ✅ 测试账号提示

### 2. 仪表盘
- ✅ 4个统计卡片（渐变背景）
- ✅ 日志量趋势图（ECharts折线图）
- ✅ 日志级别分布（ECharts饼图）
- ✅ 系统分布柱状图
- ✅ 最近告警列表

### 3. 日志检索
- ✅ 高级检索表单（时间、级别、系统、关键字）
- ✅ 结果表格（分页、排序）
- ✅ 日志详情弹窗
- ✅ 缓存命中标识

### 4. 日志采集配置
- ✅ 采集源列表
- ✅ 新建/编辑采集源
- ✅ 状态监控

### 5. 网络日志接收
- ✅ TCP/UDP服务状态
- ✅ 实时日志流

### 6. 告警管理
- ✅ 告警记录列表
- ✅ 告警规则管理
- ✅ 处理告警

### 7. 统计分析
- ✅ 多图表展示
- ✅ 时间维度切换

### 8. 系统管理
- ✅ 用户管理
- ✅ 系统配置
- ✅ 操作日志

---

## 🔧 开发配置

### Vite 配置 (vite.config.js)

```javascript
export default defineConfig({
  server: {
    port: 3000,        // 前端端口
    proxy: {
      '/api': {
        target: 'http://localhost:8080',  // 后端地址
        changeOrigin: true
      }
    }
  },
  resolve: {
    alias: {
      '@': '/src'      // @ 代表 src 目录
    }
  }
})
```

### 路由守卫 (src/router/index.js)

- 未登录自动跳转登录页
- 管理员角色检查（系统管理页面）
- NProgress 进度条

### Axios 拦截器 (src/api/request.js)

- 请求自动携带 Token
- 401 自动跳转登录
- 错误统一提示

---

## 🎯 主题切换

点击顶部导航栏的 **主题切换按钮**：

- 🌞 亮色主题
- 🌙 暗色主题

自动保存用户偏好到 localStorage。

---

## 📊 ECharts 图表

所有图表使用 `vue-echarts` 封装：

```vue
<v-chart :option="chartOption" style="height: 400px" autoresize />
```

**特点**：
- 渐变色
- 响应式
- 平滑动画
- 悬浮提示

---

## 🐛 常见问题

### 1. 端口 3000 被占用

**错误信息**：
```
Port 3000 is already in use
```

**解决方案**：
修改 `vite.config.js` 中的端口：

```javascript
server: {
  port: 3001  // 改为其他端口
}
```

### 2. API 请求 404

**原因**：后端未启动

**解决方案**：
```bash
cd ..
mvn spring-boot:run
```

### 3. 登录后白屏

**原因**：Token 过期或后端未响应

**解决方案**：
- 清空浏览器 localStorage
- 重新登录

### 4. 图表不显示

**原因**：数据格式错误或 ECharts 未加载

**解决方案**：
- 检查 Console 是否有错误
- 确保 `vue-echarts` 已安装

### 5. 样式不生效

**原因**：sass 未安装

**解决方案**：
```bash
npm install sass --save-dev
```

---

## 🔗 开发工具推荐

### VS Code 插件
- Volar (Vue 3 支持)
- ESLint
- Prettier
- Vue VSCode Snippets

### 浏览器插件
- Vue.js devtools

---

## 📦 构建生产版本

```bash
npm run build
```

生成的文件在 `dist/` 目录，部署到任何静态服务器即可。

### 预览生产版本

```bash
npm run preview
```

---

## 🎓 学习资源

- [Vue 3 中文文档](https://cn.vuejs.org/)
- [Element Plus 文档](https://element-plus.org/zh-CN/)
- [ECharts 示例](https://echarts.apache.org/examples/zh/index.html)
- [Vite 文档](https://cn.vitejs.dev/)

---

## ✅ 测试账号

| 用户名 | 密码 | 角色 | 说明 |
|--------|------|------|------|
| admin | 123456 | 管理员 | 可访问所有功能，包括系统管理 |
| operator1 | 123456 | 运维人员 | 可访问除系统管理外的所有功能 |

---

## 🎉 启动成功！

现在您可以：

1. 浏览 **仪表盘** 查看系统概览
2. 使用 **日志检索** 查找日志
3. 配置 **日志采集** 源
4. 管理 **告警规则**
5. 查看 **统计分析** 图表
6. 管理 **系统用户**（管理员）

**祝您使用愉快！** 🚀

