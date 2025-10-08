-- 回滚逻辑删除功能（删除deleted字段）
-- ⚠️ 警告：此操作会删除所有deleted字段，请谨慎使用！

USE log_analysis;

-- 1. 删除 user 表的 deleted 字段和索引
ALTER TABLE `user` DROP INDEX IF EXISTS `idx_deleted`;
ALTER TABLE `user` DROP COLUMN IF EXISTS `deleted`;

-- 2. 删除 log_source 表的 deleted 字段和索引
ALTER TABLE `log_source` DROP INDEX IF EXISTS `idx_deleted`;
ALTER TABLE `log_source` DROP COLUMN IF EXISTS `deleted`;

-- 3. 删除 alarm_rule 表的 deleted 字段和索引
ALTER TABLE `alarm_rule` DROP INDEX IF EXISTS `idx_deleted`;
ALTER TABLE `alarm_rule` DROP COLUMN IF EXISTS `deleted`;

-- 4. 删除 log_parse_rule 表的 deleted 字段和索引
ALTER TABLE `log_parse_rule` DROP INDEX IF EXISTS `idx_deleted`;
ALTER TABLE `log_parse_rule` DROP COLUMN IF EXISTS `deleted`;

-- 验证删除结果
SELECT 
    COUNT(*) AS 'deleted字段剩余数量（应为0）'
FROM information_schema.columns
WHERE table_schema = 'log_analysis'
  AND table_name IN ('user', 'log_source', 'alarm_rule', 'log_parse_rule')
  AND column_name = 'deleted';

SELECT '✅ 逻辑删除字段已全部删除' AS 结果;

