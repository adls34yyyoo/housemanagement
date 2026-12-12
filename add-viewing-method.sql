-- 为 properties 表添加"看房方式"相关字段
-- 执行此脚本前请确保已备份数据库

-- 看房方式：有钥匙 / 钥匙在本店 / 钥匙在中介 / 需提前预约 / 联系房东
ALTER TABLE properties
ADD COLUMN IF NOT EXISTS viewing_method TEXT DEFAULT '';

-- 中介名称（看房方式为"钥匙在中介"时填写）
ALTER TABLE properties
ADD COLUMN IF NOT EXISTS viewing_agent_name TEXT DEFAULT '';

-- 中介定位（地址或定位关键词）
ALTER TABLE properties
ADD COLUMN IF NOT EXISTS viewing_agent_location TEXT DEFAULT '';

-- 中介定位经纬度（通过"获取当前定位"写入）
ALTER TABLE properties
ADD COLUMN IF NOT EXISTS viewing_agent_lat DOUBLE PRECISION;

ALTER TABLE properties
ADD COLUMN IF NOT EXISTS viewing_agent_lng DOUBLE PRECISION;

-- 添加注释（可选）
COMMENT ON COLUMN properties.viewing_method IS '看房方式：有钥匙、钥匙在本店、钥匙在中介等';
COMMENT ON COLUMN properties.viewing_agent_name IS '中介名称（看房方式为钥匙在中介时使用）';
COMMENT ON COLUMN properties.viewing_agent_location IS '中介定位地址或关键词';
COMMENT ON COLUMN properties.viewing_agent_lat IS '中介定位纬度';
COMMENT ON COLUMN properties.viewing_agent_lng IS '中介定位经度';

-- 验证字段是否添加成功
SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'properties'
AND column_name IN ('viewing_method', 'viewing_agent_name', 'viewing_agent_location', 'viewing_agent_lat', 'viewing_agent_lng')
ORDER BY ordinal_position;
