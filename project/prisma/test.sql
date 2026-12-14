-- 用户表
CREATE TABLE users (
    -- 字段定义
    id            BIGINT       NOT NULL AUTO_INCREMENT COMMENT '用户ID',
    username      VARCHAR(50)  NOT NULL                COMMENT '用户名',
    nickname      VARCHAR(50)  NULL                    COMMENT '昵称',
    avatar        VARCHAR(500) NULL                    COMMENT '头像',
    phone         VARCHAR(20)  NULL                    COMMENT '手机号',
    email         VARCHAR(100) NOT NULL                COMMENT '邮箱',
    password_hash VARCHAR(255) NULL                    COMMENT '密码哈希',
    status        TINYINT      NOT NULL DEFAULT 1      COMMENT '状态：1正常 0禁用',

    created_at    DATETIME(3)  NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
    updated_at    DATETIME(3)  NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
    deleted_at    DATETIME(3)  NULL                    COMMENT '逻辑删除时间',
    created_by    BIGINT       NULL                    COMMENT '创建人',
    updated_by    BIGINT       NULL                    COMMENT '更新人',

    -- 约束索引
    PRIMARY KEY (id),
    UNIQUE KEY uk_users_username (username),
    UNIQUE KEY uk_users_email    (email),
    UNIQUE KEY uk_users_phone    (phone),
    KEY idx_users_status     (status),
    KEY idx_users_created_at (created_at)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci
  COMMENT = '用户表';


-- 部门表
CREATE TABLE departments (
    -- 字段定义
    id          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '部门ID',
    name        VARCHAR(100) NOT NULL                COMMENT '部门名称',
    code        VARCHAR(50)  NULL                    COMMENT '部门编码，如 RD-01',
    parent_id   BIGINT       NOT NULL DEFAULT 0      COMMENT '父部门ID，0=顶级部门',
    level       TINYINT      NOT NULL DEFAULT 1      COMMENT '层级深度，1=顶级',
    sort_order  INT          NOT NULL DEFAULT 0      COMMENT '同级排序，越小越靠前',
    leader_id   BIGINT       NULL                    COMMENT '部门负责人用户ID',
    email       VARCHAR(100) NULL                    COMMENT '部门邮箱',
    phone       VARCHAR(20)  NULL                    COMMENT '部门电话',
    status      TINYINT      NOT NULL DEFAULT 1      COMMENT '状态：1正常 0禁用',
    remark      VARCHAR(500) NULL                    COMMENT '备注',

    created_at  DATETIME(3)  NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
    updated_at  DATETIME(3)  NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
    deleted_at  DATETIME(3)  NULL                    COMMENT '逻辑删除时间',
    created_by  BIGINT       NULL                    COMMENT '创建人',
    updated_by  BIGINT       NULL                    COMMENT '更新人',

    -- 约束索引
    PRIMARY KEY (id),
    UNIQUE KEY uk_departments_code       (code),
    UNIQUE KEY uk_departments_parent_name (parent_id, name),
    KEY idx_departments_parent_sort (parent_id, sort_order),
    KEY idx_departments_status      (status)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci
  COMMENT = '部门表';


-- 角色表
CREATE TABLE roles (
    -- 字段定义
    id          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '角色ID',
    name        VARCHAR(50)  NOT NULL                COMMENT '角色名称',
    code        VARCHAR(50)  NOT NULL                COMMENT '角色编码，如 admin、editor',
    description VARCHAR(200) NULL                    COMMENT '角色描述',
    sort_order  INT          NOT NULL DEFAULT 0      COMMENT '排序，越小越靠前',
    is_system   TINYINT      NOT NULL DEFAULT 0      COMMENT '是否系统内置：1是 0否',
    status      TINYINT      NOT NULL DEFAULT 1      COMMENT '状态：1正常 0禁用',

    created_at  DATETIME(3)  NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
    updated_at  DATETIME(3)  NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
    deleted_at  DATETIME(3)  NULL                    COMMENT '逻辑删除时间',
    created_by  BIGINT       NULL                    COMMENT '创建人',
    updated_by  BIGINT       NULL                    COMMENT '更新人',

    -- 约束索引
    PRIMARY KEY (id),
    UNIQUE KEY uk_roles_code (code),
    UNIQUE KEY uk_roles_name (name),
    KEY idx_roles_status (status)
)
ENGINE = InnoDB
DEFAULT CHARSET = utf8mb4
COLLATE = utf8mb4_unicode_ci
COMMENT = '角色表';
