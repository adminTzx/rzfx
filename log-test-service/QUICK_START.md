# 快速开始指南

## 步骤 1：启动日志分析平台

首先确保日志分析平台（rzfx 项目）已经启动：

```bash
# 在rzfx目录下
cd ../rzfx
mvn spring-boot:run
```

确认日志分析平台的 Netty 服务运行在 **9999 端口**。

## 步骤 2：启动日志测试服务

打开新的命令行窗口：

```bash
# 在log-test-service目录下
cd log-test-service

# 方式1: 使用Maven直接运行
mvn spring-boot:run

# 方式2: 先打包再运行
mvn clean package
java -jar target/log-test-service-1.0.0.jar
```

服务启动后会自动连接到日志分析平台。

## 步骤 3：测试日志发送

### 方式 1：使用浏览器

直接在浏览器中访问：

- http://localhost:8081/test/normal
- http://localhost:8081/test/null-pointer
- http://localhost:8081/test/generate-batch?count=20

### 方式 2：使用批量测试脚本（推荐）

双击运行 `test-all.bat` 文件，会自动调用所有测试接口。

### 方式 3：使用 curl 命令

```bash
# 生成50条混合日志
curl http://localhost:8081/test/generate-batch?count=50

# 测试错误日志
curl http://localhost:8081/test/null-pointer

# 测试警告日志
curl http://localhost:8081/test/memory-warning
```

## 步骤 4：查看日志

打开日志分析平台的前端页面：

- http://localhost:8080

在以下页面查看收集到的日志：

- **日志搜索页面**：查看实时日志
- **网络日志页面**：查看从测试服务收集的日志
- **统计分析页面**：查看日志统计信息
- **告警管理页面**：查看触发的告警

## 常见问题

### Q1: 服务启动失败？

- 确保 8081 端口未被占用
- 检查 Java 版本是否为 1.8+

### Q2: 连接日志分析平台失败？

- 确保日志分析平台已启动
- 确认 9999 端口未被防火墙阻止
- 检查配置文件中的地址是否正确

### Q3: 日志分析平台没有收到日志？

- 查看测试服务的控制台输出，确认日志已发送
- 检查日志分析平台的 Netty 服务是否正常运行
- 查看数据库中的 log 表是否有新数据

### Q4: 如何修改端口？

在 `application.properties` 中修改：

```properties
# 测试服务端口
server.port=8082

# 日志分析平台Netty端口
log.platform.port=9999
```

## 推荐测试流程

1. 先访问健康检查接口确认服务正常
2. 访问 `generate-batch` 接口生成批量日志
3. 在日志分析平台查看实时日志收集情况
4. 逐个测试各种错误场景
5. 配置告警规则并验证告警触发
6. 查看统计分析功能

## 架构说明

```
┌─────────────────────┐       Netty Socket (9999)      ┌─────────────────────┐
│  Log Test Service   │  ──────────────────────────>   │  Log Analysis       │
│  (测试服务)          │       发送JSON格式日志           │  Platform           │
│  Port: 8081         │                                │  (日志分析平台)       │
└─────────────────────┘                                │  Port: 8080, 9999   │
                                                       └─────────────────────┘
                                                                 │
                                                                 ▼
                                                           MySQL Database
                                                           Redis Cache
```

## 下一步

- 配置告警规则测试告警功能
- 测试日志导出功能
- 压力测试：批量生成大量日志
- 配置多个测试服务实例模拟集群环境
