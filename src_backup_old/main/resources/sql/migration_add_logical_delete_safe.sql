-- 安全的逻辑删除字段迁移脚本
-- 自动检测字段是否存在，避免重复添加

USE log_analysis;

-- 1. 为 user 表添加 deleted 字段（安全模式）
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists 
FROM information_schema.columns 
WHERE table_schema = 'log_analysis' 
  AND table_name = 'user' 
  AND column_name = 'deleted';

SET @query = IF(@col_exists = 0, 
    'ALTER TABLE `user` ADD COLUMN `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT ''逻辑删除(0-未删除,1-已删除)'' AFTER `phone`, ADD INDEX `idx_deleted` (`deleted`);',
    'SELECT ''user表deleted字段已存在，跳过'' AS info;');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 2. 为 log_source 表添加 deleted 字段（安全模式）
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists 
FROM information_schema.columns 
WHERE table_schema = 'log_analysis' 
  AND table_name = 'log_source' 
  AND column_name = 'deleted';

SET @query = IF(@col_exists = 0, 
    'ALTER TABLE `log_source` ADD COLUMN `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT ''逻辑删除(0-未删除,1-已删除)'' AFTER `last_heartbeat`, ADD INDEX `idx_deleted` (`deleted`);',
    'SELECT ''log_source表deleted字段已存在，跳过'' AS info;');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 3. 为 alarm_rule 表添加 deleted 字段（安全模式）
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists 
FROM information_schema.columns 
WHERE table_schema = 'log_analysis' 
  AND table_name = 'alarm_rule' 
  AND column_name = 'deleted';

SET @query = IF(@col_exists = 0, 
    'ALTER TABLE `alarm_rule` ADD COLUMN `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT ''逻辑删除(0-未删除,1-已删除)'' AFTER `description`, ADD INDEX `idx_deleted` (`deleted`);',
    'SELECT ''alarm_rule表deleted字段已存在，跳过'' AS info;');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 4. 为 log_parse_rule 表添加 deleted 字段（安全模式）
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists 
FROM information_schema.columns 
WHERE table_schema = 'log_analysis' 
  AND table_name = 'log_parse_rule' 
  AND column_name = 'deleted';

SET @query = IF(@col_exists = 0, 
    'ALTER TABLE `log_parse_rule` ADD COLUMN `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT ''逻辑删除(0-未删除,1-已删除)'' AFTER `enabled`, ADD INDEX `idx_deleted` (`deleted`);',
    'SELECT ''log_parse_rule表deleted字段已存在，跳过'' AS info;');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 验证结果
SELECT 
    table_name AS '表名',
    column_name AS '字段名',
    column_type AS '类型',
    column_default AS '默认值',
    column_comment AS '注释'
FROM information_schema.columns
WHERE table_schema = 'log_analysis'
  AND column_name = 'deleted'
ORDER BY table_name;

SELECT '✅ 逻辑删除字段检查和添加完成！' AS 结果;

