-- 检查逻辑删除字段状态
USE log_analysis;

-- 查看所有表的deleted字段情况
SELECT 
    table_name AS '表名',
    IF(column_name IS NULL, '❌ 未添加', '✅ 已存在') AS '状态',
    column_type AS '字段类型',
    column_default AS '默认值'
FROM (
    SELECT 'user' AS table_name UNION ALL
    SELECT 'log_source' UNION ALL
    SELECT 'alarm_rule' UNION ALL
    SELECT 'log_parse_rule'
) t
LEFT JOIN information_schema.columns c 
    ON c.table_schema = 'log_analysis' 
    AND c.table_name = t.table_name 
    AND c.column_name = 'deleted'
ORDER BY t.table_name;

-- 查看详细字段信息（如果存在）
SELECT 
    table_name AS '表名',
    column_name AS '字段名',
    column_type AS '类型',
    is_nullable AS '可空',
    column_default AS '默认值',
    column_comment AS '注释'
FROM information_schema.columns
WHERE table_schema = 'log_analysis'
  AND table_name IN ('user', 'log_source', 'alarm_rule', 'log_parse_rule')
  AND column_name = 'deleted';

