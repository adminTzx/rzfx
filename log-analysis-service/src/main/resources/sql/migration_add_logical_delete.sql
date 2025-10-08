-- 数据库迁移脚本：添加逻辑删除字段
-- 适用于已有数据库，需要添加逻辑删除功能的情况
-- 执行前请先备份数据库！

USE log_analysis;

-- 1. 为 user 表添加 deleted 字段
ALTER TABLE `user` 
ADD COLUMN `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除(0-未删除,1-已删除)' AFTER `phone`,
ADD INDEX `idx_deleted` (`deleted`);

-- 2. 为 log_source 表添加 deleted 字段
ALTER TABLE `log_source` 
ADD COLUMN `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除(0-未删除,1-已删除)' AFTER `last_heartbeat`,
ADD INDEX `idx_deleted` (`deleted`);

-- 3. 为 alarm_rule 表添加 deleted 字段
ALTER TABLE `alarm_rule` 
ADD COLUMN `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除(0-未删除,1-已删除)' AFTER `description`,
ADD INDEX `idx_deleted` (`deleted`);

-- 4. 为 log_parse_rule 表添加 deleted 字段
ALTER TABLE `log_parse_rule` 
ADD COLUMN `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除(0-未删除,1-已删除)' AFTER `enabled`,
ADD INDEX `idx_deleted` (`deleted`);

-- 验证添加结果
SELECT 'user表字段检查' AS info;
SHOW COLUMNS FROM `user` LIKE 'deleted';

SELECT 'log_source表字段检查' AS info;
SHOW COLUMNS FROM `log_source` LIKE 'deleted';

SELECT 'alarm_rule表字段检查' AS info;
SHOW COLUMNS FROM `alarm_rule` LIKE 'deleted';

SELECT 'log_parse_rule表字段检查' AS info;
SHOW COLUMNS FROM `log_parse_rule` LIKE 'deleted';

-- 完成提示
SELECT '逻辑删除字段添加完成！所有deleted字段默认值为0（未删除状态）' AS result;

