-- 日志分析平台模拟数据
USE log_analysis;

-- 1. 插入用户数据（密码统一为：123456，使用BCrypt加密）
INSERT INTO `user` (`id`, `username`, `password`, `role`, `status`, `email`, `phone`) VALUES
(1, 'admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', 1, 1, 'admin@logplatform.com', '13800138000'),
(2, 'operator1', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', 2, 1, 'operator1@logplatform.com', '13800138001'),
(3, 'operator2', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', 2, 1, 'operator2@logplatform.com', '13800138002'),
(4, 'test_user', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', 2, 0, 'test@logplatform.com', '13800138003');

-- 2. 插入日志采集源数据
INSERT INTO `log_source` (`id`, `source_name`, `source_type`, `config`, `status`, `last_offset`, `last_heartbeat`) VALUES
(1, 'Web服务器应用日志', 'file', 
'{"filePath":"/var/log/web/app.log","collectInterval":60,"charset":"UTF-8","parseRuleId":1}', 
1, 0, NOW()),

(2, 'MySQL慢查询日志', 'file', 
'{"filePath":"/var/log/mysql/slow.log","collectInterval":300,"charset":"UTF-8","parseRuleId":2}', 
1, 0, NOW()),

(3, 'Nginx访问日志', 'file', 
'{"filePath":"/var/log/nginx/access.log","collectInterval":60,"charset":"UTF-8","parseRuleId":3}', 
1, 0, NOW()),

(4, '应用实时日志推送', 'network', 
'{"protocol":"TCP","port":9999,"maxConnections":100}', 
1, NULL, NOW()),

(5, '系统Syslog接收', 'network', 
'{"protocol":"UDP","port":514,"maxConnections":200}', 
1, NULL, NOW());

-- 3. 插入日志解析规则
INSERT INTO `log_parse_rule` (`id`, `rule_name`, `regex_pattern`, `field_mapping`, `system_type`, `enabled`) VALUES
(1, 'Java应用日志标准格式', 
'^(\\d{4}-\\d{2}-\\d{2} \\d{2}:\\d{2}:\\d{2}\\.\\d{3})\\s+(\\w+)\\s+\\[(.+?)\\]\\s+-\\s+(.*)$',
'{"1":"timestamp","2":"level","3":"thread","4":"message"}',
'JavaApp', 1),

(2, 'MySQL慢查询日志', 
'^# Time: (\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}\\.\\d+Z).*# User@Host: (.+?) @ (.+?) \\[(.+?)\\].*# Query_time: ([\\d.]+)\\s+Lock_time: ([\\d.]+)\\s+Rows_sent: (\\d+)\\s+Rows_examined: (\\d+)',
'{"1":"timestamp","2":"user","3":"host","4":"ip","5":"query_time","6":"lock_time","7":"rows_sent","8":"rows_examined"}',
'MySQL', 1),

(3, 'Nginx访问日志', 
'^([\\d.]+)\\s+-\\s+\\[([^\\]]+)\\]\\s+"(\\w+)\\s+([^"]+)\\s+HTTP/[\\d.]+"\\s+(\\d{3})\\s+(\\d+)',
'{"1":"ip","2":"timestamp","3":"method","4":"url","5":"status","6":"bytes"}',
'Nginx', 1);

-- 4. 插入模拟日志数据（最近7天）
INSERT INTO `log` (`source_id`, `timestamp`, `log_level`, `system_type`, `content`, `fields`, `unique_hash`) VALUES
-- Web应用INFO日志
(1, DATE_SUB(NOW(), INTERVAL 1 HOUR), 'INFO', 'JavaApp', 
'2025-10-04 10:30:15.123 INFO [http-nio-8080-exec-1] - User login successful: userId=1001',
'{"thread":"http-nio-8080-exec-1","message":"User login successful: userId=1001"}',
MD5(CONCAT('2025-10-04 10:30:15.123', 'User login successful: userId=1001'))),

(1, DATE_SUB(NOW(), INTERVAL 2 HOUR), 'INFO', 'JavaApp',
'2025-10-04 09:15:32.456 INFO [http-nio-8080-exec-3] - API request: /api/logs/query, duration=235ms',
'{"thread":"http-nio-8080-exec-3","message":"API request: /api/logs/query, duration=235ms"}',
MD5(CONCAT('2025-10-04 09:15:32.456', 'API request: /api/logs/query'))),

-- Web应用WARN日志
(1, DATE_SUB(NOW(), INTERVAL 3 HOUR), 'WARN', 'JavaApp',
'2025-10-04 08:22:45.789 WARN [scheduled-task-1] - Cache hit rate below threshold: 45%',
'{"thread":"scheduled-task-1","message":"Cache hit rate below threshold: 45%"}',
MD5(CONCAT('2025-10-04 08:22:45.789', 'Cache hit rate below threshold'))),

-- Web应用ERROR日志
(1, DATE_SUB(NOW(), INTERVAL 30 MINUTE), 'ERROR', 'JavaApp',
'2025-10-04 11:00:18.234 ERROR [http-nio-8080-exec-5] - Database connection timeout: java.sql.SQLException',
'{"thread":"http-nio-8080-exec-5","message":"Database connection timeout: java.sql.SQLException"}',
MD5(CONCAT('2025-10-04 11:00:18.234', 'Database connection timeout'))),

(1, DATE_SUB(NOW(), INTERVAL 20 MINUTE), 'ERROR', 'JavaApp',
'2025-10-04 11:10:22.567 ERROR [http-nio-8080-exec-7] - NullPointerException at UserService.getUserInfo()',
'{"thread":"http-nio-8080-exec-7","message":"NullPointerException at UserService.getUserInfo()"}',
MD5(CONCAT('2025-10-04 11:10:22.567', 'NullPointerException'))),

-- MySQL慢查询日志
(2, DATE_SUB(NOW(), INTERVAL 4 HOUR), 'WARN', 'MySQL',
'# Time: 2025-10-04T07:30:15.123456Z # User@Host: webapp @ webserver1 [192.168.1.10] # Query_time: 3.521 Lock_time: 0.002 Rows_sent: 1000 Rows_examined: 50000',
'{"user":"webapp","host":"webserver1","ip":"192.168.1.10","query_time":"3.521","rows_examined":"50000"}',
MD5(CONCAT('2025-10-04T07:30:15', 'webapp', '3.521'))),

-- Nginx访问日志
(3, DATE_SUB(NOW(), INTERVAL 10 MINUTE), 'INFO', 'Nginx',
'192.168.1.100 - [04/Oct/2025:11:20:30 +0800] "GET /api/users HTTP/1.1" 200 1234',
'{"ip":"192.168.1.100","method":"GET","url":"/api/users","status":"200","bytes":"1234"}',
MD5(CONCAT('192.168.1.100', '04/Oct/2025:11:20:30', '/api/users'))),

(3, DATE_SUB(NOW(), INTERVAL 8 MINUTE), 'ERROR', 'Nginx',
'192.168.1.105 - [04/Oct/2025:11:22:45 +0800] "POST /api/upload HTTP/1.1" 500 256',
'{"ip":"192.168.1.105","method":"POST","url":"/api/upload","status":"500","bytes":"256"}',
MD5(CONCAT('192.168.1.105', '04/Oct/2025:11:22:45', '/api/upload'))),

-- 更多模拟数据
(1, DATE_SUB(NOW(), INTERVAL 1 DAY), 'ERROR', 'JavaApp',
'2025-10-03 15:30:22.123 ERROR [task-scheduler-1] - Memory usage exceeds 90%',
'{"thread":"task-scheduler-1","message":"Memory usage exceeds 90%"}',
MD5(CONCAT('2025-10-03 15:30:22.123', 'Memory usage exceeds 90%'))),

(1, DATE_SUB(NOW(), INTERVAL 2 DAY), 'ERROR', 'JavaApp',
'2025-10-02 14:20:15.456 ERROR [http-nio-8080-exec-2] - Payment service unavailable',
'{"thread":"http-nio-8080-exec-2","message":"Payment service unavailable"}',
MD5(CONCAT('2025-10-02 14:20:15.456', 'Payment service unavailable')));

-- 5. 插入告警规则
INSERT INTO `alarm_rule` (`id`, `rule_name`, `condition_json`, `enabled`, `notify_email`, `description`) VALUES
(1, 'ERROR日志频率告警', 
'{"logLevel":"ERROR","timeWindow":5,"threshold":10,"systemType":"JavaApp"}',
1, 'admin@logplatform.com,operator1@logplatform.com', 
'5分钟内ERROR日志超过10条触发告警'),

(2, '数据库慢查询告警', 
'{"systemType":"MySQL","field":"query_time","operator":">","value":3,"timeWindow":10,"threshold":5}',
1, 'admin@logplatform.com', 
'10分钟内慢查询超过5次触发告警'),

(3, 'HTTP 5xx错误告警', 
'{"systemType":"Nginx","field":"status","operator":">=","value":500,"timeWindow":5,"threshold":20}',
1, 'operator1@logplatform.com', 
'5分钟内5xx错误超过20次触发告警'),

(4, '内存告警', 
'{"logLevel":"ERROR","keyword":"Memory usage exceeds","timeWindow":1,"threshold":1}',
1, 'admin@logplatform.com', 
'检测到内存超限立即告警');

-- 6. 插入告警记录
INSERT INTO `alarm` (`id`, `rule_id`, `rule_name`, `log_count`, `alarm_content`, `alarm_time`, `status`, `handler_id`, `handle_time`, `remark`) VALUES
(1, 1, 'ERROR日志频率告警', 12, 
'JavaApp系统在过去5分钟内产生12条ERROR级别日志，超过阈值10条',
DATE_SUB(NOW(), INTERVAL 1 HOUR), 1, 2, DATE_SUB(NOW(), INTERVAL 50 MINUTE), '已排查，数据库连接池配置不当导致'),

(2, 2, '数据库慢查询告警', 7,
'MySQL系统在过去10分钟内产生7次慢查询，超过阈值5次',
DATE_SUB(NOW(), INTERVAL 4 HOUR), 1, 2, DATE_SUB(NOW(), INTERVAL 3 HOUR), '已优化相关查询索引'),

(3, 1, 'ERROR日志频率告警', 15,
'JavaApp系统在过去5分钟内产生15条ERROR级别日志，超过阈值10条',
DATE_SUB(NOW(), INTERVAL 30 MINUTE), 0, NULL, NULL, NULL),

(4, 4, '内存告警', 1,
'检测到内存使用率超过90%',
DATE_SUB(NOW(), INTERVAL 1 DAY), 1, 1, DATE_SUB(NOW(), INTERVAL 23 HOUR), '已重启服务并调整JVM参数');

-- 7. 插入采集监控数据
INSERT INTO `collect_monitor` (`source_id`, `success_count`, `fail_count`, `last_collect_time`, `last_heartbeat`) VALUES
(1, 15680, 23, NOW(), NOW()),
(2, 3240, 5, NOW(), NOW()),
(3, 28900, 12, NOW(), NOW()),
(4, 45600, 0, NOW(), NOW()),
(5, 12300, 8, NOW(), NOW());

-- 8. 插入操作日志
INSERT INTO `op_log` (`user_id`, `username`, `op_type`, `op_desc`, `ip`, `op_time`) VALUES
(1, 'admin', 'LOGIN', '用户登录系统', '192.168.1.100', DATE_SUB(NOW(), INTERVAL 2 HOUR)),
(1, 'admin', 'CREATE', '创建告警规则：ERROR日志频率告警', '192.168.1.100', DATE_SUB(NOW(), INTERVAL 1 HOUR)),
(2, 'operator1', 'LOGIN', '用户登录系统', '192.168.1.101', DATE_SUB(NOW(), INTERVAL 1 HOUR)),
(2, 'operator1', 'UPDATE', '处理告警记录ID=1', '192.168.1.101', DATE_SUB(NOW(), INTERVAL 50 MINUTE)),
(1, 'admin', 'EXPORT', '导出日志数据：时间范围2025-10-01至2025-10-04', '192.168.1.100', DATE_SUB(NOW(), INTERVAL 30 MINUTE)),
(2, 'operator1', 'QUERY', '查询日志：关键字=ERROR', '192.168.1.101', DATE_SUB(NOW(), INTERVAL 20 MINUTE));

-- 9. 插入系统配置
INSERT INTO `sys_config` (`config_key`, `config_value`, `config_type`, `description`) VALUES
('log.retention.days', '30', 'number', '日志保留天数'),
('cache.query.expire', '3600', 'number', '查询缓存过期时间（秒）'),
('alarm.check.interval', '60', 'number', '告警检查间隔（秒）'),
('collect.heartbeat.timeout', '300', 'number', '采集心跳超时时间（秒）'),
('system.name', '日志分析平台', 'string', '系统名称'),
('email.smtp.host', 'smtp.example.com', 'string', 'SMTP服务器地址'),
('email.smtp.port', '587', 'number', 'SMTP服务器端口'),
('max.query.rows', '10000', 'number', '单次查询最大返回行数');

