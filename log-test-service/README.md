# 日志测试服务 (Log Test Service)

## 项目简介

这是一个用于测试日志分析平台的独立 Spring Boot 服务。该服务会产生各种类型的日志（INFO、WARN、ERROR 等），并通过 Netty 客户端发送到日志分析平台进行监听和分析。

## 功能特点

- ✅ 无需数据库，开箱即用
- ✅ 通过 Netty 发送日志到日志分析平台（9999 端口）
- ✅ 提供多种测试接口模拟真实场景
- ✅ 支持批量生成混合日志
- ✅ JSON 格式日志，易于解析

## 快速启动

### 1. 确保日志分析平台已启动

首先启动日志分析平台（rzfx 项目），确保 Netty 日志接收服务运行在 9999 端口。

### 2. 启动测试服务

```bash
# 进入项目目录
cd log-test-service

# 编译项目
mvn clean package

# 运行服务
java -jar target/log-test-service-1.0.0.jar
```

或者直接运行主类：

```bash
mvn spring-boot:run
```

服务将运行在 **8081 端口**

### 3. 访问测试接口

打开浏览器或使用 Postman/curl 访问测试接口。

## 测试接口说明

### 1. 正常访问

```
GET http://localhost:8081/test/normal
```

模拟正常的业务访问，生成 INFO 级别日志。

### 2. 数据库慢查询

```
GET http://localhost:8081/test/slow-db
```

模拟数据库查询慢的场景，生成 WARN 级别日志。

### 3. 空指针异常

```
GET http://localhost:8081/test/null-pointer
```

模拟空指针异常，生成 ERROR 级别日志。

### 4. 数据库连接失败

```
GET http://localhost:8081/test/db-connection-error
```

模拟数据库连接失败，生成 ERROR 级别日志。

### 5. 网络超时

```
GET http://localhost:8081/test/network-timeout
```

模拟网络请求超时，生成 ERROR 级别日志。

### 6. 内存警告

```
GET http://localhost:8081/test/memory-warning
```

模拟内存使用率过高，生成 WARN 级别日志。

### 7. 用户认证失败

```
GET http://localhost:8081/test/auth-failed
```

模拟用户认证失败，生成 WARN 级别日志。

### 8. 并发访问

```
GET http://localhost:8081/test/concurrent-access
```

模拟高并发访问，生成 INFO/WARN 级别日志。

### 9. 文件操作失败

```
GET http://localhost:8081/test/file-operation-error
```

模拟文件操作失败，生成 ERROR 级别日志。

### 10. 业务逻辑错误

```
GET http://localhost:8081/test/business-error
```

模拟业务逻辑错误（如库存不足），生成 WARN 级别日志。

### 11. 批量生成日志（推荐）

```
GET http://localhost:8081/test/generate-batch?count=20
```

批量生成混合类型的日志，参数 count 指定生成数量（默认 10 条）。

### 12. 健康检查

```
GET http://localhost:8081/test/health
```

服务健康检查接口。

## 日志格式

发送到日志分析平台的日志格式为 JSON：

```json
{
  "timestamp": "2024-01-01 12:00:00",
  "level": "ERROR",
  "system": "TEST-SERVICE",
  "content": "发生空指针异常！",
  "sourceId": 4
}
```

## 配置说明

在 `application.properties` 中可以修改配置：

```properties
# 测试服务端口
server.port=8081

# 日志分析平台地址（Netty服务）
log.platform.host=localhost
log.platform.port=9999
```

## 使用场景

1. **功能测试**：验证日志分析平台的日志收集功能
2. **性能测试**：通过批量接口测试日志平台的处理能力
3. **告警测试**：触发各种错误日志，测试告警规则
4. **演示**：向他人展示日志分析平台的监听效果

## 测试建议

1. 先访问 `/test/health` 确认服务正常
2. 使用 `/test/generate-batch?count=50` 快速生成多条日志
3. 在日志分析平台的前端查看实时日志
4. 依次访问各个错误接口，观察告警触发情况
5. 通过日志统计页面查看不同级别日志的分布

## 技术栈

- Spring Boot 2.6.13
- Netty 4.1.92
- FastJSON 2.0.32
- Lombok

## 注意事项

- 服务启动时会自动连接到日志分析平台的 9999 端口
- 如果连接失败会自动重试
- 确保日志分析平台的 Netty 服务已启动
- 建议在本地环境测试，生产环境请谨慎使用

## 项目结构

```
log-test-service/
├── src/main/java/com/example/logtestservice/
│   ├── LogTestServiceApplication.java  # 启动类
│   ├── client/
│   │   └── LogSender.java              # 日志发送器（Netty客户端）
│   └── controller/
│       └── TestController.java         # 测试接口控制器
├── src/main/resources/
│   └── application.properties          # 配置文件
├── pom.xml                             # Maven配置
└── README.md                           # 本文件
```

## 后续扩展

- [ ] 添加定时任务自动产生日志
- [ ] 支持配置不同的日志发送频率
- [ ] 添加更多业务场景的模拟
- [ ] 支持压力测试模式

## 联系方式

如有问题，请联系项目维护者。
