-- 日志分析平台数据库表结构
-- 创建数据库
CREATE DATABASE IF NOT EXISTS log_analysis DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE log_analysis;

-- 1. 用户表
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` VARCHAR(50) NOT NULL COMMENT '用户名',
  `password` VARCHAR(100) NOT NULL COMMENT '加密密码',
  `role` TINYINT NOT NULL DEFAULT 1 COMMENT '角色（1-管理员,2-运维）',
  `status` TINYINT NOT NULL DEFAULT 1 COMMENT '状态（1-正常,0-禁用）',
  `email` VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
  `phone` VARCHAR(20) DEFAULT NULL COMMENT '手机号',
  `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除(0-未删除,1-已删除)',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  KEY `idx_role` (`role`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- 2. 日志采集源表
DROP TABLE IF EXISTS `log_source`;
CREATE TABLE `log_source` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '采集源ID',
  `source_name` VARCHAR(100) NOT NULL COMMENT '采集源名称',
  `source_type` VARCHAR(20) NOT NULL COMMENT '类型（file-文件/network-网络）',
  `config` TEXT NOT NULL COMMENT '配置参数JSON',
  `status` TINYINT NOT NULL DEFAULT 1 COMMENT '状态（1-启用,0-禁用）',
  `last_offset` BIGINT DEFAULT 0 COMMENT '文件断点偏移量',
  `last_heartbeat` DATETIME DEFAULT NULL COMMENT '最后心跳时间',
  `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除(0-未删除,1-已删除)',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_source_type` (`source_type`),
  KEY `idx_status` (`status`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='日志采集源表';

-- 3. 日志主表
DROP TABLE IF EXISTS `log`;
CREATE TABLE `log` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `source_id` BIGINT NOT NULL COMMENT '采集源ID',
  `timestamp` DATETIME NOT NULL COMMENT '日志时间戳',
  `log_level` VARCHAR(10) NOT NULL COMMENT '日志级别(DEBUG/INFO/WARN/ERROR)',
  `system_type` VARCHAR(20) NOT NULL COMMENT '所属系统',
  `content` TEXT NOT NULL COMMENT '原始内容',
  `fields` JSON DEFAULT NULL COMMENT '提取字段JSON',
  `unique_hash` VARCHAR(64) NOT NULL COMMENT '内容+时间戳hash去重',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '入库时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_unique_hash` (`unique_hash`),
  KEY `idx_source_id` (`source_id`),
  KEY `idx_timestamp` (`timestamp`),
  KEY `idx_log_level` (`log_level`),
  KEY `idx_system_type` (`system_type`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='日志主表';

-- 4. 告警规则表
DROP TABLE IF EXISTS `alarm_rule`;
CREATE TABLE `alarm_rule` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '规则ID',
  `rule_name` VARCHAR(50) NOT NULL COMMENT '规则名称',
  `condition_json` JSON NOT NULL COMMENT '触发条件JSON',
  `enabled` TINYINT NOT NULL DEFAULT 1 COMMENT '是否启用（1-启用,0-禁用）',
  `notify_email` VARCHAR(200) DEFAULT NULL COMMENT '通知邮箱，多个用逗号分隔',
  `description` VARCHAR(500) DEFAULT NULL COMMENT '规则描述',
  `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除(0-未删除,1-已删除)',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_enabled` (`enabled`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='告警规则表';

-- 5. 告警记录表
DROP TABLE IF EXISTS `alarm`;
CREATE TABLE `alarm` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '告警ID',
  `rule_id` BIGINT NOT NULL COMMENT '规则ID',
  `rule_name` VARCHAR(50) NOT NULL COMMENT '规则名称',
  `log_count` INT NOT NULL DEFAULT 0 COMMENT '触发日志数量',
  `alarm_content` TEXT DEFAULT NULL COMMENT '告警内容详情',
  `alarm_time` DATETIME NOT NULL COMMENT '发生时间',
  `status` TINYINT NOT NULL DEFAULT 0 COMMENT '状态（0-未处理/1-已处理）',
  `handler_id` BIGINT DEFAULT NULL COMMENT '处理人ID',
  `handle_time` DATETIME DEFAULT NULL COMMENT '处理时间',
  `remark` VARCHAR(200) DEFAULT NULL COMMENT '处理备注',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_rule_id` (`rule_id`),
  KEY `idx_status` (`status`),
  KEY `idx_alarm_time` (`alarm_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='告警记录表';

-- 6. 采集监控表
DROP TABLE IF EXISTS `collect_monitor`;
CREATE TABLE `collect_monitor` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
  `source_id` BIGINT NOT NULL COMMENT '采集源ID',
  `success_count` INT NOT NULL DEFAULT 0 COMMENT '成功条数',
  `fail_count` INT NOT NULL DEFAULT 0 COMMENT '失败条数',
  `last_collect_time` DATETIME DEFAULT NULL COMMENT '最后采集时间',
  `last_heartbeat` DATETIME DEFAULT NULL COMMENT '最近心跳',
  `error_msg` VARCHAR(500) DEFAULT NULL COMMENT '错误信息',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_source_id` (`source_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='采集监控表';

-- 7. 操作日志表
DROP TABLE IF EXISTS `op_log`;
CREATE TABLE `op_log` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` BIGINT NOT NULL COMMENT '操作用户',
  `username` VARCHAR(50) DEFAULT NULL COMMENT '用户名',
  `op_type` VARCHAR(20) NOT NULL COMMENT '操作类型',
  `op_desc` VARCHAR(200) DEFAULT NULL COMMENT '操作描述',
  `ip` VARCHAR(50) DEFAULT NULL COMMENT '操作IP',
  `op_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_op_time` (`op_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='操作日志表';

-- 8. 系统配置表
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
  `config_key` VARCHAR(100) NOT NULL COMMENT '配置键',
  `config_value` TEXT NOT NULL COMMENT '配置值',
  `config_type` VARCHAR(20) NOT NULL DEFAULT 'string' COMMENT '配置类型（string/number/json）',
  `description` VARCHAR(200) DEFAULT NULL COMMENT '配置描述',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_config_key` (`config_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统配置表';

-- 9. 日志解析规则表
DROP TABLE IF EXISTS `log_parse_rule`;
CREATE TABLE `log_parse_rule` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
  `rule_name` VARCHAR(100) NOT NULL COMMENT '规则名称',
  `regex_pattern` TEXT NOT NULL COMMENT '正则表达式',
  `field_mapping` JSON NOT NULL COMMENT '字段映射JSON',
  `system_type` VARCHAR(20) NOT NULL COMMENT '适用系统类型',
  `enabled` TINYINT NOT NULL DEFAULT 1 COMMENT '是否启用',
  `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除(0-未删除,1-已删除)',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_system_type` (`system_type`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='日志解析规则表';

