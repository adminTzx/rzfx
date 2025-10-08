-- 修复op_log表，添加username字段（如果不存在）
USE log_analysis;

-- 检查并添加username字段
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists 
FROM information_schema.columns 
WHERE table_schema = 'log_analysis' 
  AND table_name = 'op_log' 
  AND column_name = 'username';

SET @query = IF(@col_exists = 0, 
    'ALTER TABLE `op_log` ADD COLUMN `username` VARCHAR(50) DEFAULT NULL COMMENT ''用户名'' AFTER `user_id`;',
    'SELECT ''op_log表username字段已存在，跳过'' AS info;');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 验证结果
SELECT 
    column_name AS '字段名',
    column_type AS '类型',
    column_comment AS '注释'
FROM information_schema.columns
WHERE table_schema = 'log_analysis'
  AND table_name = 'op_log'
ORDER BY ordinal_position;

SELECT '✅ op_log表检查完成！' AS 结果;

