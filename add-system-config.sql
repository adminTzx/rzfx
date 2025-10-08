-- 添加系统配置项
USE log_analysis;

-- 检查并插入缺失的配置
INSERT INTO `sys_config` (`config_key`, `config_value`, `config_type`, `description`) 
VALUES ('cache.expire.hours', '48', 'number', 'Redis缓存过期时间（小时）')
ON DUPLICATE KEY UPDATE `config_value` = VALUES(`config_value`);

INSERT INTO `sys_config` (`config_key`, `config_value`, `config_type`, `description`) 
VALUES ('email.notification', 'true', 'string', '是否启用邮件通知')
ON DUPLICATE KEY UPDATE `config_value` = VALUES(`config_value`);

INSERT INTO `sys_config` (`config_key`, `config_value`, `config_type`, `description`) 
VALUES ('auto.clean.log', 'true', 'string', '是否自动清理过期日志')
ON DUPLICATE KEY UPDATE `config_value` = VALUES(`config_value`);

-- 查看所有配置
SELECT * FROM `sys_config`;

