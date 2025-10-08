# 日志分析平台 - 基于SpringBoot+Vue

## 📋 项目简介

这是一个针对中小企业IT运维场景的日志分析平台，解决"分散日志、高故障定位时间、商业工具成本高"的痛点，提升日志采集、检索、告警效率。

## 🎯 核心功能

### 1. 用户管理模块
- ✅ 用户登录/退出（基于Sa-Token）
- ✅ 用户信息管理
- ✅ 角色权限控制（管理员/运维人员）
- ✅ 密码加密存储（BCrypt）

### 2. 日志采集模块
- ✅ **文件日志采集**：支持配置多台服务器日志文件路径，定时采集新增内容
- ✅ **网络日志接收**：基于Netty实现TCP日志推送接收
- ✅ 断点续读功能
- ✅ 采集状态监控

### 3. 日志解析与清洗
- ✅ 正则表达式提取字段
- ✅ 内置常见日志格式模板（Java应用、MySQL、Nginx）
- ✅ 自定义解析规则
- ✅ 日志去重（基于内容+时间戳Hash）

### 4. 日志检索查询
- ✅ 多条件组合查询（时间范围、级别、系统、关键字）
- ✅ 分页展示
- ✅ Redis缓存优化高频查询

### 5. 统计与可视化
- ✅ 日志量趋势分析
- ✅ 日志级别分布统计
- ✅ 系统类型分布统计
- ✅ 错误日志统计

### 6. 告警管理
- ✅ 灵活的告警规则配置
- ✅ 邮件通知
- ✅ 告警记录管理
- ✅ 告警处理跟踪

### 7. 采集监控
- ✅ 采集成功/失败统计
- ✅ 心跳检测
- ✅ 异常告警

### 8. 系统配置
- ✅ 日志保留期设置
- ✅ 缓存策略配置
- ✅ 系统参数管理

## 🛠️ 技术栈

### 后端
- **框架**: SpringBoot 2.6.13
- **持久层**: MyBatis-Plus 3.5.3.1
- **数据库**: MySQL 8.0
- **缓存**: Redis 6.0
- **权限认证**: Sa-Token 1.34.0
- **网络通信**: Netty 4.1.92
- **定时任务**: Spring Scheduler
- **工具类**: Hutool、Fastjson

### 数据库
- MySQL 8.0（主数据存储）
- Redis 6.0（缓存、Session）

## 📦 项目结构

```
rzfx/
├── src/main/java/org/example/rzfx/
│   ├── config/              # 配置类
│   │   ├── MyBatisPlusConfig.java
│   │   ├── RedisConfig.java
│   │   ├── SaTokenConfig.java
│   │   ├── CorsConfig.java
│   │   └── GlobalExceptionHandler.java
│   ├── controller/          # 控制器层
│   │   ├── UserController.java
│   │   ├── LogController.java
│   │   ├── AlarmController.java
│   │   ├── LogSourceController.java
│   │   └── MonitorController.java
│   ├── dto/                 # 数据传输对象
│   │   ├── LoginDTO.java
│   │   ├── LogQueryDTO.java
│   │   ├── Result.java
│   │   └── PageResult.java
│   ├── entity/              # 实体类
│   │   ├── User.java
│   │   ├── Log.java
│   │   ├── LogSource.java
│   │   ├── Alarm.java
│   │   └── ...
│   ├── mapper/              # Mapper接口
│   ├── service/             # 业务层
│   │   ├── UserService.java
│   │   ├── LogService.java
│   │   ├── AlarmService.java
│   │   └── ...
│   ├── task/                # 定时任务
│   │   ├── LogCollectTask.java
│   │   ├── AlarmCheckTask.java
│   │   └── LogCleanTask.java
│   ├── netty/               # Netty服务
│   │   ├── NettyLogServer.java
│   │   └── NettyLogHandler.java
│   ├── util/                # 工具类
│   │   ├── LogParseUtil.java
│   │   ├── FileReaderUtil.java
│   │   └── IpUtil.java
│   └── RzfxApplication.java # 启动类
├── src/main/resources/
│   ├── application.properties
│   └── sql/
│       ├── schema.sql       # 数据库表结构
│       └── data.sql         # 模拟数据
└── pom.xml
```

## 🚀 快速开始

### 1. 环境要求
- JDK 1.8+
- Maven 3.6+
- MySQL 8.0+
- Redis 6.0+

### 2. 数据库初始化

```bash
# 1. 创建数据库并导入表结构
mysql -u root -p < src/main/resources/sql/schema.sql

# 2. 导入模拟数据
mysql -u root -p < src/main/resources/sql/data.sql
```

### 3. 配置修改

修改 `src/main/resources/application.properties`：

```properties
# 数据库配置
spring.datasource.url=jdbc:mysql://localhost:3306/log_analysis?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai
spring.datasource.username=root
spring.datasource.password=your_password

# Redis配置
spring.redis.host=localhost
spring.redis.port=6379
spring.redis.password=

# 邮件配置（用于告警通知）
spring.mail.host=smtp.example.com
spring.mail.username=your-email@example.com
spring.mail.password=your-password
```

### 4. 启动项目

```bash
# 方式1：使用Maven
mvn spring-boot:run

# 方式2：打包后运行
mvn clean package
java -jar target/rzfx-0.0.1-SNAPSHOT.jar
```

### 5. 访问系统

- **后端API地址**: http://localhost:8080
- **Netty日志接收端口**: 9999

### 6. 默认账号

| 用户名 | 密码 | 角色 |
|--------|------|------|
| admin | 123456 | 管理员 |
| operator1 | 123456 | 运维人员 |
| operator2 | 123456 | 运维人员 |

## 📡 API接口说明（35+个接口）

### 用户相关
- `POST /api/user/login` - 用户登录
- `POST /api/user/logout` - 退出登录
- `GET /api/user/current` - 获取当前用户信息
- `POST /api/user/create` - 创建用户（管理员）
- `GET /api/user/list` - 查询用户列表（管理员）
- `PUT /api/user/status/{userId}/{status}` - 更新用户状态
- `PUT /api/user/reset-password` - 重置密码

### 日志相关
- `POST /api/log/query` - 查询日志（分页）
- `GET /api/log/{id}` - 获取日志详情
- `GET /api/log/stat` - 统计日志数据
- `POST /api/log/export` - 导出日志（CSV）🆕
- `DELETE /api/log/{id}` - 删除日志

### 告警管理
- `GET /api/alarm/unhandled` - 查询未处理告警
- `GET /api/alarm/list` - 查询告警列表
- `POST /api/alarm/handle` - 处理告警
- `GET /api/alarm/{id}` - 获取告警详情
- `POST /api/alarm/check` - 手动触发告警检查（管理员）

### 告警规则管理 🆕
- `GET /api/alarm-rule/list` - 查询所有告警规则
- `GET /api/alarm-rule/page` - 分页查询告警规则
- `GET /api/alarm-rule/{id}` - 获取告警规则详情
- `POST /api/alarm-rule/create` - 创建告警规则（管理员）
- `PUT /api/alarm-rule/update` - 更新告警规则（管理员）
- `DELETE /api/alarm-rule/{id}` - 删除告警规则（管理员）
- `PUT /api/alarm-rule/status/{id}/{enabled}` - 启用/禁用规则

### 日志解析规则 🆕
- `GET /api/parse-rule/list` - 查询所有解析规则
- `GET /api/parse-rule/system/{systemType}` - 根据系统类型查询
- `GET /api/parse-rule/page` - 分页查询解析规则
- `POST /api/parse-rule/create` - 创建解析规则（管理员）
- `PUT /api/parse-rule/update` - 更新解析规则（管理员）
- `DELETE /api/parse-rule/{id}` - 删除解析规则（管理员）

### 系统配置管理 🆕
- `GET /api/sys-config/list` - 查询所有配置（管理员）
- `GET /api/sys-config/key/{configKey}` - 根据配置键查询
- `POST /api/sys-config/create` - 创建配置（管理员）
- `PUT /api/sys-config/update` - 更新配置（管理员）
- `PUT /api/sys-config/batch-update` - 批量更新配置
- `DELETE /api/sys-config/{id}` - 删除配置（管理员）

### 操作日志 🆕
- `GET /api/op-log/page` - 分页查询操作日志（管理员）
- `GET /api/op-log/my-logs` - 查询当前用户操作日志
- `GET /api/op-log/{id}` - 获取操作日志详情

### Dashboard统计 🆕
- `GET /api/dashboard/overview` - Dashboard概览数据
- `GET /api/dashboard/statistics` - 系统统计数据
- `GET /api/dashboard/alarm-statistics` - 告警统计分析

### 采集源管理
- `GET /api/log-source/list` - 查询所有采集源
- `GET /api/log-source/{id}` - 获取采集源详情
- `POST /api/log-source/create` - 创建采集源（管理员）
- `PUT /api/log-source/update` - 更新采集源（管理员）
- `DELETE /api/log-source/{id}` - 删除采集源（管理员）
- `PUT /api/log-source/status/{id}/{status}` - 启用/禁用采集源

### 监控相关
- `GET /api/monitor/list` - 查询采集监控数据

## 🔧 核心功能说明

### 文件日志采集

采集源配置示例：
```json
{
  "filePath": "/var/log/app.log",
  "collectInterval": 60,
  "charset": "UTF-8",
  "parseRuleId": 1
}
```

定时任务每分钟执行一次，从上次读取位置继续读取新增日志。

### 网络日志推送

客户端可通过TCP连接推送日志到9999端口：

```bash
# 使用netcat测试
echo '{"timestamp":"2025-10-04 12:00:00","level":"ERROR","system":"TestApp","message":"Test log"}' | nc localhost 9999
```

### 日志解析规则

系统内置了常见日志格式的解析规则：
- Java应用日志（含时间戳、级别、线程、消息）
- MySQL慢查询日志
- Nginx访问日志

### 告警规则配置

告警规则JSON示例：
```json
{
  "logLevel": "ERROR",
  "timeWindow": 5,
  "threshold": 10,
  "systemType": "JavaApp"
}
```

表示：5分钟内ERROR日志超过10条触发告警。

## 📊 数据库表说明

| 表名 | 说明 |
|------|------|
| user | 用户表 |
| log | 日志主表 |
| log_source | 日志采集源表 |
| alarm_rule | 告警规则表 |
| alarm | 告警记录表 |
| collect_monitor | 采集监控表 |
| op_log | 操作日志表 |
| sys_config | 系统配置表 |
| log_parse_rule | 日志解析规则表 |

## 🔐 安全特性

1. **密码加密**: 使用BCrypt加密存储用户密码
2. **Token认证**: 基于Sa-Token实现无状态认证
3. **权限控制**: 管理员/运维人员角色分离
4. **操作审计**: 记录所有敏感操作日志
5. **参数校验**: 使用JSR-303进行参数验证

## 🎨 特色功能

1. **断点续读**: 文件日志采集支持断点续读，避免重复采集
2. **日志去重**: 基于内容+时间戳Hash实现日志去重
3. **缓存优化**: 高频查询结果缓存1小时
4. **异步处理**: Netty异步处理网络日志，高并发场景下性能优异
5. **定时清理**: 自动清理过期日志，节省存储空间

## 📝 开发计划

- [ ] 前端Vue界面开发
- [ ] 日志全文检索（ElasticSearch）
- [ ] 日志下载导出功能
- [ ] 更多可视化图表
- [ ] 微信/钉钉告警通知
- [ ] Docker一键部署

## 🤝 贡献指南

欢迎提交Issue和Pull Request！

## 📄 许可证

本项目仅供学习交流使用。

## 📞 联系方式

如有问题，请提交Issue。

---

**注意**: 
1. 首次运行前请确保MySQL和Redis服务已启动
2. 邮件告警功能需要配置有效的SMTP服务器
3. 文件日志采集需要确保应用有权限读取目标日志文件
4. 生产环境请修改默认密码并配置SSL

