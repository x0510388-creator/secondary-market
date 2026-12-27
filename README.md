# 校园二手交易平台（secondary-market）使用说明

## 一、项目简介

本项目是一个基于 SSM（Spring + Spring MVC + MyBatis）框架开发的校园二手商品交易平台，面向在校学生实现账号注册登录、商品发布与浏览、商品搜索分类、收藏、留言、举报以及后台用户与商品审核管理等功能。数据库采用 SQL Server 2008 R2，前端使用 JSP + JSTL，打包方式为 WAR，部署到 Tomcat 运行。

## 二、技术栈

| 分层 | 技术 |
| --- | --- |
| 后端框架 | Spring 5.2.20、Spring MVC 5.2.20、MyBatis 3.5.9、mybatis-spring 2.0.7 |
| 数据库 | SQL Server 2008 R2，驱动 jTDS 1.3.1 |
| 连接池 | Druid 1.2.16 |
| 前端 | JSP、JSTL 1.2、原生 JavaScript（fetch） |
| 其他 | Jackson 2.13.5（JSON）、SLF4J + Logback（日志）、JUnit 4（测试） |
| 构建工具 | Maven，JDK 1.8，打包为 war |

## 三、目录结构

```
secondary-market
├── pom.xml                         # Maven 依赖与打包配置
├── sql
│   └── schema_sqlserver.sql        # 建库建表脚本（SQL Server 2008 R2）
└── src
    └── main
        ├── java/com/exchange
        │   ├── common/Result.java       # 统一返回结果封装（code/msg/data）
        │   ├── controller/             # 控制层：User / Product / Extension / Root
        │   ├── service/               # 业务层接口及 impl 实现类
        │   ├── mapper/                 # MyBatis Mapper 接口
        │   └── entity/                 # 实体类
        ├── resources
        │   ├── applicationContext.xml   # Spring 容器配置（数据源、事务、SqlSessionFactory）
        │   ├── springmvc.xml            # Spring MVC 配置（扫描控制器、视图解析器、静态资源）
        │   ├── mybatis-config.xml       # MyBatis 全局配置
        │   ├── jdbc.properties          # 数据库连接参数
        │   └── mapper/*.xml             # 各 Mapper SQL 映射文件
        └── webapp
            └── WEB-INF
                ├── web.xml              # 编码过滤器、Spring 监听器、前端控制器
                └── jsp/                 # 页面视图
```

## 四、运行环境要求

- JDK 1.8（或兼容版本）
- Maven 3.6+
- Tomcat 8.5 / 9（Servlet 4.0 兼容版本）
- SQL Server 2008 R2，服务监听 1433 端口
- IDE：IntelliJ IDEA（已含 .idea 工程配置）

## 五、部署与启动步骤

### 1. 准备数据库

1. 启动 SQL Server 2008 R2 数据库服务（确保 1433 端口可访问）。
2. 使用 SQL Server Management Studio（SSMS）打开并执行 `sql/schema_sqlserver.sql`，脚本会自动创建数据库 `secondary_market` 及全部业务表。
3. 在数据库中创建账号（或复用已有账号），默认配置为：

   ```
   用户名：exchange
   密码：Exchange@123
   ```

   若实际账号、密码、实例名或端口不同，请修改 `src/main/resources/jdbc.properties`。

### 2. 修改数据库连接配置

打开 `src/main/resources/jdbc.properties`，按本机实际情况填写：

```properties
jdbc.driver=net.sourceforge.jtds.jdbc.Driver
jdbc.url=jdbc:jtds:sqlserver://127.0.0.1:1433/secondary_market
jdbc.username=exchange
jdbc.password=Exchange@123
jdbc.initialSize=5
jdbc.maxActive=20
jdbc.minIdle=5
```

> 若数据库为命名实例，URL 可写成 `jdbc:jtds:sqlserver://127.0.0.1:1433/secondary_market;instanceName=实例名`。

### 3. 导入项目并构建

1. 用 IDEA 打开项目根目录（含 `pom.xml` 的目录），等待 Maven 下载依赖。
2. 命令行方式构建：

   ```bash
   mvn clean package
   ```

   构建成功后，WAR 包位于 `target/secondary-market.war`。

### 4. 部署到 Tomcat

方式一：IDEA 中配置 Tomcat，将本工程作为 Web 部署项添加，启动后访问：

```
http://localhost:8080/secondary-market/
```

方式二：将 `target/secondary-market.war` 复制到 Tomcat 的 `webapps` 目录，启动 Tomcat 自动解压部署。

## 六、功能与页面说明

### 1. 前台用户功能

| 功能 | 访问入口 / 接口 | 说明 |
| --- | --- | --- |
| 首页 | `GET /`、`GET /product/index` | 展示热门商品（按浏览量+收藏量排序）和最新上架商品、商品分类 |
| 商品列表 / 搜索 | `GET /product/list?keyword=&categoryId=` | 按关键字（标题、描述模糊匹配）和分类筛选商品 |
| 商品详情 | `GET /product/detail/{id}` | 查看商品信息，浏览量自动累加；可查看和发表留言 |
| 用户注册 | 页面 `GET /user/toRegister`，提交 `POST /user/register` | 填写用户名、密码、昵称、学号、联系方式、学院；用户名不可重复 |
| 用户登录 | 页面 `GET /user/toLogin`，提交 `POST /user/login` | 登录成功后写入 Session（loginUser），跳转首页；账号被禁用或密码错误会返回提示 |
| 退出登录 | `GET /user/logout` | 注销 Session，返回登录页 |
| 发布商品 | 页面 `GET /product/publish`，提交 `POST /product/publish` | 登录后可发布，商品初始状态为待审核 |
| 编辑商品 | 页面 `GET /product/edit/{id}`，提交 `POST /product/update` | 修改商品标题、描述、价格、成色、图片、位置等 |
| 删除商品 | `POST /product/delete/{id}` | 逻辑删除（deleted 置 1），列表不再显示 |
| 收藏 / 取消收藏 | `POST /extend/favorite/add`、`POST /extend/favorite/remove` | 按当前登录用户与商品 ID 操作 |
| 发表留言 | `POST /extend/message/post`，留言列表 `GET /extend/message/list/{productId}` | 面向商品留言，记录发送人、内容、是否已读和时间 |
| 提交举报 | `POST /extend/report/submit` | 选择举报类型与原因，状态初始为待处理 |

### 2. 后台管理功能

| 功能 | 访问入口 / 接口 | 说明 |
| --- | --- | --- |
| 商品管理 | `GET /product/adminList` | 查看全部商品，执行审核通过 / 驳回操作 |
| 商品审核 | `POST /product/audit/{id}?status=` | status=1 表示审核通过（前台可见），其他值表示驳回；未通过审核的商品不会出现在前台列表与首页 |
| 用户管理 | `GET /user/list` | 查看全部注册用户 |
| 启用 / 禁用用户 | `POST /user/enable/{id}`、`POST /user/disable/{id}` | 禁用后该用户无法登录，提示“账号已被禁用” |
| 举报处理 | `GET /extend/report/list` | 查看用户提交的举报记录 |

### 3. 页面清单（WEB-INF/jsp）

| 页面文件 | 用途 |
| --- | --- |
| index.jsp | 首页（热门 / 最新商品） |
| login.jsp | 登录页 |
| register.jsp | 注册页 |
| product-list.jsp | 商品列表与搜索 |
| product-detail.jsp | 商品详情与留言 |
| product-publish.jsp | 发布商品 |
| product-edit.jsp | 编辑商品 |
| product-admin.jsp | 后台商品管理 / 审核 |
| user-list.jsp | 后台用户管理 |
| report-list.jsp | 后台举报记录 |

## 七、数据库表说明

| 表名 | 主要字段 | 说明 |
| --- | --- | --- |
| [user] | user_id、username、password、nickname、student_no、phone、avatar、college、role、status、create_time | 用户表；role 区分角色，status=0 正常、1 禁用 |
| category | category_id、name、icon、sort、status | 商品分类表 |
| product | product_id、seller_id、category_id、title、description、price、original_price、condition_level、cover_image、location、status、view_count、favorite_count、audit_user_id、publish_time、deleted | 商品表；status=0 待审核、1 通过、2 驳回；deleted=1 为逻辑删除 |
| favorite | favorite_id、user_id、product_id、create_time | 收藏表（用户与商品唯一约束） |
| product_image | image_id、product_id、url、sort | 商品图片表 |
| audit_record | record_id、product_id、auditor_id、action、remark、create_time | 商品审核记录表 |
| message | message_id、product_id、sender_id、receiver_id、content、parent_id、is_read、create_time | 留言表 |
| report | report_id、reporter_id、target_type、target_id、reason_type、reason、status、handler_id、handle_time | 举报表 |
| operation_log | log_id、admin_id、module、action、target_id、detail、ip、create_time | 后台操作日志表 |

> 注意：脚本初始不包含分类数据，首次部署后可在 `category` 表中手工插入分类记录，前台商品分类下拉框才会显示。

## 八、常见问题排查

1. **启动后数据库连接失败 / 1433 端口被拒绝**
   - 确认 SQL Server 服务已启动，端口为 1433；在 SQL Server 配置管理器中启用 TCP/IP 协议并重启服务。
   - 核对 `jdbc.properties` 中的 URL、用户名、密码；确认账号具有 `secondary_market` 库的访问权限。

2. **页面中文乱码**
   - `web.xml` 已配置 UTF-8 编码过滤器；确认 JSP 页面 `contentType="text/html;charset=UTF-8"`，IDEA 中文件编码设为 UTF-8。

3. **商品前台不显示**
   - 新发布商品默认待审核（status=0），需在后台商品管理中审核通过（status=1）后才会在首页和列表展示；已逻辑删除（deleted=1）的商品不会显示。

4. **登录后仍提示未登录**
   - 确认请求经过 Spring MVC 前端控制器，Session 中属性名为 `loginUser`；清理浏览器 Cookie 后重新登录。

5. **Maven 依赖下载失败**
   - 检查本地 Maven 镜像源配置（如清华镜像），重新执行 `mvn clean package`。

## 九、接口返回格式

除页面跳转外，AJAX 接口统一返回 JSON（`Result` 封装）：

```json
{ "code": 200, "msg": "操作成功", "data": null }
```

失败时：

```json
{ "code": 500, "msg": "错误原因", "data": null }
```
