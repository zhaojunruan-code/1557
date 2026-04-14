# 数据表设计说明

## 说明

当前仓库是前端原型项目, 业务数据还都写在页面 mock 里, 没有现成的后端、ORM 或迁移体系.

基于现有页面和产品对话, 我补了一套可直接落库的 MySQL 8.0 建表脚本:

- [mysql_schema.sql](/C:/Users/美科/Desktop/frontent/1557/React/database/mysql_schema.sql)

## 模块映射

| 模块 | 数据表 | 说明 |
| --- | --- | --- |
| 协会介绍 | `system_configs` | 按产品口径放系统配置, 建议使用 `config_key='association_intro'`. |
| 首页轮播图 | `home_banners` | 支持多图轮播、排序、启停和跳转. |
| 通知通报 | `notice_announcements` | 独立表, 存标题、摘要、富文本正文、发布时间、置顶状态. |
| 教育培训 | `education_training_images` | 独立图片表. |
| 义警风采 | `volunteer_style_images` | 独立图片表, 不和教育培训共表. |
| 荣誉墙 | `honor_wall_images` | 独立图片表. |
| 微信授权用户 | `users` | 微信授权后先建基础账号, 默认身份 `guest`. |
| 实名/义警注册 | `user_profiles` | 注册页字段全部落这里, 审核通过后再写回 `users.user_type` 和 `users.volunteer_no`. |
| 社区组织 | `organizations` | 社区和组织视为同一类实体, 负责人由后台直接维护姓名和电话. |
| 加入组织 | `organization_members` | 一个用户当前只能加入一个组织, 所以 `user_id` 做唯一约束. |
| 任务管理/活动 | `activities` | 存活动标题、图片、详情、发起组织、时间、地点、积分值. |
| 活动报名/签到签退 | `activity_signups` | 一条记录承载报名、签到、签退状态. |
| 积分排名 | `point_records` + `vw_user_point_summary` | 虽然前台不展示积分明细, 但排行榜需要积分流水才能可靠累计. |

## 关键业务约束

- 微信授权后只创建 `users` 记录, 不能直接报名活动或加入组织.
- 只有 `user_profiles.profile_status='approved'` 的用户, 才算完成义警注册.
- 义警证编号存在 `users.volunteer_no`, 建议在实名审核通过时生成.
- 一个用户只能加入一个组织, 通过 `organization_members.user_id` 唯一约束保证.
- 组织负责人是后台手工配置的姓名和电话, 不从用户列表选择.
- 活动状态建议按时间计算, 不单独落库存字段.
- `NOW() < start_time` 表示待开始.
- `start_time <= NOW() <= end_time` 表示进行中.
- `NOW() > end_time` 表示已结束.
- 报名截止时间如果后台没单独配置, 直接按 `end_time` 控制即可.
- 积分来源按产品口径默认是报名活动后获得积分, 所以 `activity_signups` 里保留了 `point_grant_status`.
- 如果后续改成签退后发积分, 只需要调整发分时机, 不需要改表结构.
- 用户未加入任何组织时仍可出现在总榜, 组织榜只查有归属组织的用户.

## 页面字段对应

### 注册页 `src/pages/Registration.tsx`

- 真实姓名 -> `user_profiles.real_name`
- 性别 -> `user_profiles.gender`
- 类别(民警/义警) -> `user_profiles.category`
- 联系方式 -> `user_profiles.contact_phone`
- 身份证号 -> `user_profiles.id_card_no`
- 所属乡镇 -> `user_profiles.township`
- 所属街道 -> `user_profiles.street`
- 职业 -> `user_profiles.occupation`
- 是否党员 -> `user_profiles.is_party_member`

### 社区警务 `src/pages/Community.tsx` / `src/pages/CommunityDetail.tsx`

- 组织名称 -> `organizations.org_name`
- 负责人姓名 -> `organizations.principal_name`
- 负责人电话 -> `organizations.principal_phone`
- 组织成员 -> `organization_members`

### 活动页 `src/pages/Activities.tsx` / `src/pages/ActivityDetail.tsx` / `src/pages/MyActivities.tsx`

- 活动标题 -> `activities.title`
- 活动主图 -> `activities.cover_image_url`
- 发起组织 -> `activities.organization_id`
- 联系负责人 -> `activities.contact_name` / `activities.contact_phone`
- 活动时间 -> `activities.start_time` / `activities.end_time`
- 活动地点 -> `activities.activity_address`
- 活动详情 -> `activities.detail_content`
- 活动积分 -> `activities.point_value`
- 报名 -> `activity_signups`
- 签到/签退 -> `activity_signups.sign_in_at` / `activity_signups.sign_out_at`

### 个人中心与积分榜 `src/pages/Profile.tsx` / `src/pages/Ranking.tsx`

- 义警证姓名 -> `user_profiles.real_name`
- 义警证编号 -> `users.volunteer_no`
- 当前积分 -> `SUM(point_records.points_delta)`
- 组织排行 -> `vw_user_point_summary` 按 `organization_id` 过滤后排序
- 总排行 -> `vw_user_point_summary` 直接按 `total_points DESC` 排序

## 推荐落地顺序

1. 先执行 [mysql_schema.sql](/C:/Users/美科/Desktop/frontent/1557/React/database/mysql_schema.sql).
2. 后端先接 `users`、`user_profiles`、`organizations`、`activities`、`activity_signups` 五张核心表.
3. 内容模块再接 `home_banners`、`notice_announcements` 和三张图片表.
4. 积分榜先直接聚合 `point_records`, 数据量大了再加缓存榜单表.

## 设计取舍

- 协会介绍按产品口径放系统配置, 没有额外拆专表.
- 教育培训、义警风采、荣誉墙虽然结构类似, 但按产品要求拆成三张表, 没有用 `type` 共表.
- 积分流水虽然前台不展示明细, 但为了保证排行榜可追溯, 仍然保留.
- 组织成员关系按一个用户只能加入一个组织建模.
- 如果后续出现转组织历史, 再把 `organization_members` 扩成支持历史版本的关系表即可.
