# 部署文档

## 部署步骤

### 1. 准备环境

#### 安装MySQL 8.0
```bash
# CentOS/RHEL
sudo yum install mysql-server

# Ubuntu/Debian
sudo apt-get install mysql-server

# 启动MySQL
sudo systemctl start mysqld
sudo systemctl enable mysqld
```

#### 安装Redis 6.0
```bash
# CentOS/RHEL
sudo yum install redis

# Ubuntu/Debian
sudo apt-get install redis-server

# 启动Redis
sudo systemctl start redis
sudo systemctl enable redis
```

### 2. 数据库初始化

```bash
# 登录MySQL
mysql -u root -p

# 执行SQL脚本
source /path/to/src/main/resources/sql/schema.sql
source /path/to/src/main/resources/sql/data.sql
```

### 3. 修改配置文件

编辑 `src/main/resources/application.properties`：

```properties
# 数据库连接信息
spring.datasource.url=jdbc:mysql://your-mysql-host:3306/log_analysis?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai
spring.datasource.username=your-username
spring.datasource.password=your-password

# Redis连接信息
spring.redis.host=your-redis-host
spring.redis.port=6379
spring.redis.password=your-redis-password

# 邮件配置（告警功能）
spring.mail.host=smtp.your-domain.com
spring.mail.username=alert@your-domain.com
spring.mail.password=your-mail-password
```

### 4. 打包项目

```bash
# 清理并打包
mvn clean package -DskipTests

# 生成的jar包位置
# target/rzfx-0.0.1-SNAPSHOT.jar
```

### 5. 运行项目

#### 方式1：直接运行
```bash
java -jar target/rzfx-0.0.1-SNAPSHOT.jar
```

#### 方式2：后台运行
```bash
nohup java -jar target/rzfx-0.0.1-SNAPSHOT.jar > app.log 2>&1 &
```

#### 方式3：使用systemd管理（推荐）

创建服务文件 `/etc/systemd/system/log-analysis.service`：

```ini
[Unit]
Description=Log Analysis Platform
After=syslog.target network.target

[Service]
Type=simple
User=your-user
WorkingDirectory=/path/to/your/app
ExecStart=/usr/bin/java -jar /path/to/your/app/rzfx-0.0.1-SNAPSHOT.jar
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```

启动服务：
```bash
sudo systemctl daemon-reload
sudo systemctl start log-analysis
sudo systemctl enable log-analysis

# 查看状态
sudo systemctl status log-analysis

# 查看日志
sudo journalctl -u log-analysis -f
```

### 6. 配置防火墙

```bash
# 开放8080端口（HTTP API）
sudo firewall-cmd --permanent --add-port=8080/tcp

# 开放9999端口（Netty日志接收）
sudo firewall-cmd --permanent --add-port=9999/tcp

# 重载防火墙
sudo firewall-cmd --reload
```

### 7. 配置Nginx反向代理（可选）

创建Nginx配置 `/etc/nginx/conf.d/log-analysis.conf`：

```nginx
server {
    listen 80;
    server_name your-domain.com;

    location / {
        proxy_pass http://localhost:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
```

重启Nginx：
```bash
sudo systemctl restart nginx
```

## 验证部署

### 1. 检查服务状态
```bash
# 查看进程
ps aux | grep java

# 查看端口
netstat -tlnp | grep 8080
netstat -tlnp | grep 9999
```

### 2. 测试API接口
```bash
# 测试登录接口
curl -X POST http://localhost:8080/api/user/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"123456"}'
```

### 3. 测试Netty日志接收
```bash
# 使用netcat推送测试日志
echo '{"timestamp":"2025-10-04 12:00:00","level":"INFO","system":"Test","message":"Test message"}' | nc localhost 9999
```

## 常见问题

### 1. 数据库连接失败
- 检查MySQL服务是否启动
- 检查用户名密码是否正确
- 检查数据库是否已创建
- 检查防火墙是否允许3306端口

### 2. Redis连接失败
- 检查Redis服务是否启动
- 检查Redis配置是否正确
- 检查防火墙是否允许6379端口

### 3. 文件日志采集失败
- 检查日志文件路径是否正确
- 检查应用是否有读取权限
- 检查日志文件是否存在

### 4. 邮件告警发送失败
- 检查SMTP配置是否正确
- 检查邮箱用户名密码
- 检查SMTP端口是否正确
- 某些邮箱需要开启"第三方应用授权"

## 性能优化建议

### 1. JVM参数优化
```bash
java -Xms2g -Xmx2g -XX:+UseG1GC \
  -XX:MaxGCPauseMillis=200 \
  -jar rzfx-0.0.1-SNAPSHOT.jar
```

### 2. 数据库优化
```sql
-- 添加索引
CREATE INDEX idx_timestamp ON log(timestamp);
CREATE INDEX idx_log_level ON log(log_level);
CREATE INDEX idx_system_type ON log(system_type);

-- 定期优化表
OPTIMIZE TABLE log;
```

### 3. Redis优化
```bash
# 修改Redis配置 /etc/redis.conf
maxmemory 2gb
maxmemory-policy allkeys-lru
```

## 监控建议

1. 使用Prometheus + Grafana监控应用性能
2. 配置日志告警规则
3. 定期备份数据库
4. 监控磁盘空间使用情况

## 升级指南

1. 备份数据库
2. 停止旧版本服务
3. 替换jar包
4. 执行数据库升级脚本（如有）
5. 启动新版本服务
6. 验证功能正常

## 回滚方案

1. 停止新版本服务
2. 恢复数据库备份
3. 启动旧版本服务
4. 验证功能正常

