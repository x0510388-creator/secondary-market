-- 校园二手交易平台 SQL Server 2008 R2 建库建表脚本
IF DB_ID('secondary_market') IS NULL
    CREATE DATABASE secondary_market;
GO
USE secondary_market;
GO

-- 用户表（user 为保留字，使用方括号）
IF OBJECT_ID('[user]', 'U') IS NOT NULL DROP TABLE [user];
CREATE TABLE [user] (
    user_id       INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    username      NVARCHAR(50)  NOT NULL UNIQUE,
    password      NVARCHAR(100) NULL,
    nickname      NVARCHAR(50)  NULL,
    student_no    NVARCHAR(20)  NULL,
    phone         NVARCHAR(50)  NULL,
    avatar        NVARCHAR(255) NULL,
    college       NVARCHAR(50)  NULL,
    [role]        TINYINT       DEFAULT 0,
    status        TINYINT       DEFAULT 0,
    create_time   DATETIME      NULL
);
GO

-- 分类表
IF OBJECT_ID('category', 'U') IS NOT NULL DROP TABLE category;
CREATE TABLE category (
    category_id   INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    name          NVARCHAR(50)  NOT NULL,
    icon          NVARCHAR(255) NULL,
    sort          INT           DEFAULT 0,
    status        TINYINT       DEFAULT 1
);
GO

-- 商品表
IF OBJECT_ID('product', 'U') IS NOT NULL DROP TABLE product;
CREATE TABLE product (
    product_id      INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    seller_id       INT           NULL,
    category_id     INT           NULL,
    title           NVARCHAR(100) NOT NULL,
    description     NVARCHAR(MAX) NULL,
    price           DECIMAL(10,2) NULL,
    original_price  DECIMAL(10,2) NULL,
    condition_level NVARCHAR(20)  NULL,
    cover_image     NVARCHAR(255) NULL,
    location        NVARCHAR(100) NULL,
    status          TINYINT       DEFAULT 0,
    view_count      INT           DEFAULT 0,
    favorite_count  INT           DEFAULT 0,
    audit_user_id   INT           NULL,
    publish_time    DATETIME      NULL,
    deleted         TINYINT       DEFAULT 0
);
GO

-- 收藏表
IF OBJECT_ID('favorite', 'U') IS NOT NULL DROP TABLE favorite;
CREATE TABLE favorite (
    favorite_id  INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    user_id      INT NOT NULL,
    product_id   INT NOT NULL,
    create_time  DATETIME NULL,
    UNIQUE (user_id, product_id)
);
GO

-- 商品图片表
IF OBJECT_ID('product_image', 'U') IS NOT NULL DROP TABLE product_image;
CREATE TABLE product_image (
    image_id    INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    product_id  INT NOT NULL,
    url         NVARCHAR(255) NULL,
    sort        INT DEFAULT 0
);
GO

-- 审核记录表
IF OBJECT_ID('audit_record', 'U') IS NOT NULL DROP TABLE audit_record;
CREATE TABLE audit_record (
    record_id   INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    product_id  INT NOT NULL,
    auditor_id  INT NOT NULL,
    action      NVARCHAR(20) NULL,
    remark      NVARCHAR(255) NULL,
    create_time DATETIME NULL
);
GO

-- 留言表
IF OBJECT_ID('message', 'U') IS NOT NULL DROP TABLE message;
CREATE TABLE message (
    message_id   INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    product_id   INT NOT NULL,
    sender_id    INT NOT NULL,
    receiver_id  INT NULL,
    content      NVARCHAR(500) NULL,
    parent_id    INT NULL,
    is_read      TINYINT DEFAULT 0,
    create_time  DATETIME NULL
);
GO

-- 举报表
IF OBJECT_ID('report', 'U') IS NOT NULL DROP TABLE report;
CREATE TABLE report (
    report_id    INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    reporter_id  INT NOT NULL,
    target_type  TINYINT NULL,
    target_id    INT NULL,
    reason_type  NVARCHAR(50) NULL,
    reason       NVARCHAR(500) NULL,
    status       TINYINT DEFAULT 0,
    handler_id   INT NULL,
    handle_time  DATETIME NULL
);
GO

-- 操作日志表
IF OBJECT_ID('operation_log', 'U') IS NOT NULL DROP TABLE operation_log;
CREATE TABLE operation_log (
    log_id      INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    admin_id    INT NULL,
    module      NVARCHAR(50) NULL,
    action      NVARCHAR(50) NULL,
    target_id   INT NULL,
    detail      NVARCHAR(500) NULL,
    ip          NVARCHAR(50) NULL,
    create_time DATETIME NULL
);
GO
