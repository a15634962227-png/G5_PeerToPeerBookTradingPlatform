-- ================================================
-- 添加订单报表菜单项
-- 功能说明：在Order Management菜单下新增Order Reports子菜单
-- 创建日期：2025-10-04
-- ================================================

-- 说明：
-- 1. 此SQL用于在菜单表中添加Order Reports菜单项
-- 2. Order Reports页面包含所有订单统计图表和Dashboard
-- 3. 菜单路径：/order-reports
-- 4. 请根据实际的menu表结构和现有菜单数据调整此SQL

-- ================================================
-- 步骤1：查询当前menu表结构，确认字段名称
-- ================================================
-- 请先执行以下语句查看menu表结构：
-- DESC menu;
-- 或
-- SHOW COLUMNS FROM menu;

-- ================================================
-- 步骤2：查询现有菜单数据，了解JSON结构
-- ================================================
-- 请先执行以下语句查看现有菜单JSON结构：
-- SELECT * FROM menu;

-- ================================================
-- 步骤3：更新菜单JSON，添加Order Reports菜单项
-- ================================================

-- 方法A：如果你的菜单是存储在JSON字段中的
-- 需要手动更新menujson字段，在Order Management的child数组中添加Order Reports项

-- 示例JSON结构（需要根据实际情况调整）：
/*
{
  "roleName": "管理员",
  "backMenu": [
    {
      "menu": "Order Management",
      "child": [
        {
          "menu": "Pending Orders",
          "tableName": "orders/Pending"
        },
        {
          "menu": "Shipped Orders",
          "tableName": "orders/Shipped"
        },
        {
          "menu": "Completed Orders",
          "tableName": "orders/Completed"
        },
        {
          "menu": "Order Reports",
          "tableName": "order-reports"
        }
      ]
    }
  ]
}
*/

-- ================================================
-- 示例更新语句（需要根据实际JSON结构修改）
-- ================================================

-- 如果使用MySQL 5.7+的JSON函数：
-- UPDATE menu
-- SET menujson = JSON_ARRAY_APPEND(
--     menujson,
--     '$.backMenu[索引].child',
--     JSON_OBJECT('menu', 'Order Reports', 'tableName', 'order-reports')
-- )
-- WHERE id = 你的菜单记录ID;

-- ================================================
-- 推荐方法：导出现有菜单，手动修改后重新导入
-- ================================================

-- 1. 导出现有菜单JSON
--    SELECT menujson FROM menu WHERE id = 1;

-- 2. 复制JSON内容，在对应的Order Management的child数组中添加：
--    {
--      "menu": "Order Reports",
--      "tableName": "order-reports"
--    }

-- 3. 更新回数据库
--    UPDATE menu SET menujson = '你修改后的完整JSON' WHERE id = 1;

-- ================================================
-- 权限配置（如果有单独的权限表）
-- ================================================

-- 如果系统有单独的权限表，可能需要添加以下权限记录：
/*
INSERT INTO auth (menu_name, permission_name, role_id) VALUES
('Order Reports', 'view', 1),
('Order Reports', 'export', 1);
*/

-- ================================================
-- 注意事项
-- ================================================
-- 1. 执行前请先备份menu表数据
-- 2. 确认Order Management菜单在menujson中的位置
-- 3. 添加完成后需要重新登录或刷新菜单缓存
-- 4. 确保前端路由已配置（/order-reports）
-- 5. 根据不同角色，可能需要在多个角色的menujson中添加此菜单项

-- ================================================
-- 完整示例（假设只有一个管理员角色）
-- ================================================

-- 备份原数据
-- CREATE TABLE menu_backup AS SELECT * FROM menu;

-- 示例更新语句（需要根据实际情况修改）
/*
UPDATE menu
SET menujson = JSON_SET(
    menujson,
    '$[0].backMenu[订单管理菜单的索引].child[4]',
    JSON_OBJECT(
        'menu', 'Order Reports',
        'tableName', 'order-reports'
    )
)
WHERE id = 1;
*/

-- ================================================
-- 验证
-- ================================================
-- 执行后验证菜单是否添加成功：
-- SELECT JSON_PRETTY(menujson) FROM menu WHERE id = 1;
