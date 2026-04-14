CREATE DATABASE IF NOT EXISTS volunteer_platform
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE volunteer_platform;

DROP VIEW IF EXISTS vw_user_point_summary;

DROP TABLE IF EXISTS point_records;
DROP TABLE IF EXISTS activity_signups;
DROP TABLE IF EXISTS activities;
DROP TABLE IF EXISTS organization_members;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS honor_wall_images;
DROP TABLE IF EXISTS volunteer_style_images;
DROP TABLE IF EXISTS education_training_images;
DROP TABLE IF EXISTS notice_announcements;
DROP TABLE IF EXISTS home_banners;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS system_configs;

CREATE TABLE system_configs (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  config_key VARCHAR(64) NOT NULL,
  config_name VARCHAR(100) NOT NULL,
  config_value LONGTEXT NOT NULL,
  value_type ENUM('text', 'rich_text', 'json') NOT NULL DEFAULT 'text',
  remark VARCHAR(255) DEFAULT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uk_system_configs_key (config_key)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE users (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  open_id VARCHAR(64) NOT NULL,
  union_id VARCHAR(64) DEFAULT NULL,
  nickname VARCHAR(100) DEFAULT NULL,
  avatar_url VARCHAR(500) DEFAULT NULL,
  mobile VARCHAR(20) DEFAULT NULL,
  user_type ENUM('guest', 'volunteer', 'police') NOT NULL DEFAULT 'guest',
  volunteer_no VARCHAR(32) DEFAULT NULL,
  last_login_at DATETIME DEFAULT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uk_users_open_id (open_id),
  UNIQUE KEY uk_users_union_id (union_id),
  UNIQUE KEY uk_users_volunteer_no (volunteer_no),
  KEY idx_users_type (user_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE user_profiles (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id BIGINT UNSIGNED NOT NULL,
  real_name VARCHAR(50) NOT NULL,
  gender ENUM('male', 'female', 'unknown') NOT NULL DEFAULT 'unknown',
  category ENUM('police', 'volunteer') NOT NULL DEFAULT 'volunteer',
  contact_phone VARCHAR(20) NOT NULL,
  id_card_no VARCHAR(32) NOT NULL,
  township VARCHAR(64) DEFAULT NULL,
  street VARCHAR(64) DEFAULT NULL,
  occupation VARCHAR(100) DEFAULT NULL,
  is_party_member TINYINT(1) NOT NULL DEFAULT 0,
  profile_status ENUM('draft', 'pending', 'approved', 'rejected') NOT NULL DEFAULT 'draft',
  submitted_at DATETIME DEFAULT NULL,
  approved_at DATETIME DEFAULT NULL,
  rejected_at DATETIME DEFAULT NULL,
  reject_reason VARCHAR(255) DEFAULT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uk_user_profiles_user_id (user_id),
  KEY idx_user_profiles_status (profile_status),
  CONSTRAINT fk_user_profiles_user
    FOREIGN KEY (user_id) REFERENCES users (id)
      ON UPDATE CASCADE
      ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE home_banners (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  title VARCHAR(100) DEFAULT NULL,
  image_url VARCHAR(500) NOT NULL,
  jump_type ENUM('none', 'notice', 'activity', 'organization', 'custom_url') NOT NULL DEFAULT 'none',
  jump_target VARCHAR(255) DEFAULT NULL,
  sort_no INT NOT NULL DEFAULT 0,
  is_enabled TINYINT(1) NOT NULL DEFAULT 1,
  published_at DATETIME DEFAULT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_home_banners_enabled_sort (is_enabled, sort_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE notice_announcements (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  title VARCHAR(150) NOT NULL,
  summary VARCHAR(255) DEFAULT NULL,
  content LONGTEXT NOT NULL,
  sort_no INT NOT NULL DEFAULT 0,
  is_top TINYINT(1) NOT NULL DEFAULT 0,
  is_enabled TINYINT(1) NOT NULL DEFAULT 1,
  published_at DATETIME DEFAULT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_notice_announcements_enabled_sort (is_enabled, is_top, sort_no),
  KEY idx_notice_announcements_published_at (published_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE education_training_images (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  title VARCHAR(100) DEFAULT NULL,
  image_url VARCHAR(500) NOT NULL,
  sort_no INT NOT NULL DEFAULT 0,
  is_enabled TINYINT(1) NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_education_training_enabled_sort (is_enabled, sort_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE volunteer_style_images (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  title VARCHAR(100) DEFAULT NULL,
  image_url VARCHAR(500) NOT NULL,
  sort_no INT NOT NULL DEFAULT 0,
  is_enabled TINYINT(1) NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_volunteer_style_enabled_sort (is_enabled, sort_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE honor_wall_images (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  title VARCHAR(100) DEFAULT NULL,
  image_url VARCHAR(500) NOT NULL,
  sort_no INT NOT NULL DEFAULT 0,
  is_enabled TINYINT(1) NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_honor_wall_enabled_sort (is_enabled, sort_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE organizations (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  org_name VARCHAR(100) NOT NULL,
  org_code VARCHAR(50) DEFAULT NULL,
  cover_image_url VARCHAR(500) DEFAULT NULL,
  description TEXT DEFAULT NULL,
  principal_name VARCHAR(50) NOT NULL,
  principal_phone VARCHAR(20) NOT NULL,
  sort_no INT NOT NULL DEFAULT 0,
  is_enabled TINYINT(1) NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uk_organizations_name (org_name),
  UNIQUE KEY uk_organizations_code (org_code),
  KEY idx_organizations_enabled_sort (is_enabled, sort_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE organization_members (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  organization_id BIGINT UNSIGNED NOT NULL,
  user_id BIGINT UNSIGNED NOT NULL,
  joined_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status ENUM('active', 'inactive') NOT NULL DEFAULT 'active',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uk_organization_members_user_id (user_id),
  KEY idx_organization_members_org_id (organization_id),
  KEY idx_organization_members_status (status),
  CONSTRAINT fk_organization_members_org
    FOREIGN KEY (organization_id) REFERENCES organizations (id)
      ON UPDATE CASCADE
      ON DELETE RESTRICT,
  CONSTRAINT fk_organization_members_user
    FOREIGN KEY (user_id) REFERENCES users (id)
      ON UPDATE CASCADE
      ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE activities (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  organization_id BIGINT UNSIGNED NOT NULL,
  title VARCHAR(150) NOT NULL,
  cover_image_url VARCHAR(500) DEFAULT NULL,
  detail_content LONGTEXT DEFAULT NULL,
  contact_name VARCHAR(50) NOT NULL,
  contact_phone VARCHAR(20) NOT NULL,
  activity_address VARCHAR(255) NOT NULL,
  start_time DATETIME NOT NULL,
  end_time DATETIME NOT NULL,
  signup_deadline DATETIME DEFAULT NULL,
  max_participants INT DEFAULT NULL,
  point_value INT NOT NULL DEFAULT 0,
  publish_status ENUM('draft', 'published', 'offline') NOT NULL DEFAULT 'published',
  sort_no INT NOT NULL DEFAULT 0,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_activities_org_start (organization_id, start_time),
  KEY idx_activities_publish_time (publish_status, start_time, end_time),
  CONSTRAINT fk_activities_org
    FOREIGN KEY (organization_id) REFERENCES organizations (id)
      ON UPDATE CASCADE
      ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE activity_signups (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  activity_id BIGINT UNSIGNED NOT NULL,
  user_id BIGINT UNSIGNED NOT NULL,
  signup_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  signup_status ENUM('registered', 'signed_in', 'signed_out', 'cancelled') NOT NULL DEFAULT 'registered',
  sign_in_at DATETIME DEFAULT NULL,
  sign_out_at DATETIME DEFAULT NULL,
  point_grant_status ENUM('pending', 'granted', 'reversed') NOT NULL DEFAULT 'pending',
  point_granted_at DATETIME DEFAULT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uk_activity_signups_activity_user (activity_id, user_id),
  KEY idx_activity_signups_user_status (user_id, signup_status),
  KEY idx_activity_signups_activity_status (activity_id, signup_status),
  CONSTRAINT fk_activity_signups_activity
    FOREIGN KEY (activity_id) REFERENCES activities (id)
      ON UPDATE CASCADE
      ON DELETE CASCADE,
  CONSTRAINT fk_activity_signups_user
    FOREIGN KEY (user_id) REFERENCES users (id)
      ON UPDATE CASCADE
      ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE point_records (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id BIGINT UNSIGNED NOT NULL,
  activity_id BIGINT UNSIGNED DEFAULT NULL,
  activity_signup_id BIGINT UNSIGNED DEFAULT NULL,
  source_type ENUM('activity_signup', 'manual_adjust') NOT NULL DEFAULT 'activity_signup',
  points_delta INT NOT NULL,
  remark VARCHAR(255) DEFAULT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uk_point_records_signup (activity_signup_id),
  KEY idx_point_records_user_created (user_id, created_at),
  KEY idx_point_records_activity (activity_id),
  CONSTRAINT fk_point_records_user
    FOREIGN KEY (user_id) REFERENCES users (id)
      ON UPDATE CASCADE
      ON DELETE CASCADE,
  CONSTRAINT fk_point_records_activity
    FOREIGN KEY (activity_id) REFERENCES activities (id)
      ON UPDATE CASCADE
      ON DELETE SET NULL,
  CONSTRAINT fk_point_records_signup
    FOREIGN KEY (activity_signup_id) REFERENCES activity_signups (id)
      ON UPDATE CASCADE
      ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE VIEW vw_user_point_summary AS
SELECT
  u.id AS user_id,
  up.real_name,
  om.organization_id,
  o.org_name,
  COALESCE(SUM(pr.points_delta), 0) AS total_points
FROM users u
LEFT JOIN user_profiles up
  ON up.user_id = u.id
 AND up.profile_status = 'approved'
LEFT JOIN organization_members om
  ON om.user_id = u.id
 AND om.status = 'active'
LEFT JOIN organizations o
  ON o.id = om.organization_id
LEFT JOIN point_records pr
  ON pr.user_id = u.id
GROUP BY
  u.id,
  up.real_name,
  om.organization_id,
  o.org_name;
