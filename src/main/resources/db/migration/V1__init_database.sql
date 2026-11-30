-- ============================================================================
-- 1. NHÓM BẢNG NGƯỜI DÙNG & PHÂN QUYỀN
-- ============================================================================

CREATE TABLE `user` (
  `id` BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `phone` VARCHAR(15) NOT NULL,
  `email` VARCHAR(100),
  `hash` VARCHAR(255) NOT NULL,
  `full_name` VARCHAR(100),
  `gender` VARCHAR(10),
  `birthday` DATE,
  `avatar_url` VARCHAR(255),
  `status` VARCHAR(25) NOT NULL DEFAULT 'UNVERIFIED',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL,
  -- Chỉ bắt buộc duy nhất với tài khoản chưa bị xóa mềm
  UNIQUE INDEX `uq_user_active_phone` ((IF(`deleted_at` IS NULL, `phone`, NULL)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `role` (
  `id` BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `role` VARCHAR(50) UNIQUE NOT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `user_role` (
  `user_id` BIGINT UNSIGNED NOT NULL,
  `role_id` BIGINT UNSIGNED NOT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`, `role_id`),
  CONSTRAINT `fk_user_role_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_user_role_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `user_customer_profile` (
  `id` BIGINT UNSIGNED PRIMARY KEY,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL,
  CONSTRAINT `fk_customer_profile_user` FOREIGN KEY (`id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `user_admin_profile` (
  `id` BIGINT UNSIGNED PRIMARY KEY,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL,
  CONSTRAINT `fk_admin_profile_user` FOREIGN KEY (`id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `user_shop_owner_profile` (
  `id` BIGINT UNSIGNED PRIMARY KEY,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL,
  CONSTRAINT `fk_shop_owner_profile_user` FOREIGN KEY (`id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- 2. NHÓM BẢNG ĐỊA CHỈ
-- ============================================================================

CREATE TABLE `address_country` (
  `id` BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `country_name` VARCHAR(100) NOT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `address_city` (
  `id` BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `country_id` BIGINT UNSIGNED NOT NULL,
  `city_name` VARCHAR(100) NOT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL,
  CONSTRAINT `fk_address_city_country` FOREIGN KEY (`country_id`) REFERENCES `address_country` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `customer_address` (
  `id` BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `customer_id` BIGINT UNSIGNED NOT NULL,
  `city_id` BIGINT UNSIGNED NOT NULL,
  `address` VARCHAR(255) NOT NULL,
  `phone` VARCHAR(15) NOT NULL,
  `sort_order` INT UNSIGNED DEFAULT 0,
  `is_default` BOOLEAN NOT NULL DEFAULT FALSE,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL,
  CONSTRAINT `fk_customer_address_customer` FOREIGN KEY (`customer_id`) REFERENCES `user_customer_profile` (`id`),
  CONSTRAINT `fk_customer_address_city` FOREIGN KEY (`city_id`) REFERENCES `address_city` (`id`),
  -- Đảm bảo mỗi khách hàng chỉ có tối đa 1 địa chỉ mặc định đang hoạt động
  UNIQUE INDEX `uq_customer_default_address` (
    (IF(`is_default` = TRUE AND `deleted_at` IS NULL, `customer_id`, NULL))
  )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- 3. NHÓM BẢNG SẢN PHẨM & BIẾN THỂ (SKU)
-- ============================================================================

CREATE TABLE `product_category` (
  `id` BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `parent_id` BIGINT UNSIGNED NULL COMMENT 'NULL nếu là danh mục gốc',
  `category_name` VARCHAR(255) NOT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL,
  CONSTRAINT `fk_category_parent` FOREIGN KEY (`parent_id`) REFERENCES `product_category` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `product` (
  `id` BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `shop_owner_id` BIGINT UNSIGNED NOT NULL,
  `category_id` BIGINT UNSIGNED NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `introduction` VARCHAR(255) NOT NULL,
  `sales_count` INT UNSIGNED DEFAULT 0,
  `star_display` DECIMAL(3, 2) DEFAULT 0.00,
  `description_url` VARCHAR(255) NOT NULL COMMENT 'Markdown file URL containing product description & details',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL,
  CONSTRAINT `chk_product_star_range` CHECK (`star_display` >= 0 AND `star_display` <= 5),
  CONSTRAINT `fk_product_shop_owner` FOREIGN KEY (`shop_owner_id`) REFERENCES `user_shop_owner_profile` (`id`),
  CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`) REFERENCES `product_category` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `product_sku` (
  `id` BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `sku_code` VARCHAR(100) NOT NULL COMMENT 'Seller input SKU code',
  `sku_name` VARCHAR(255) NOT NULL,
  `sku_qty` INT UNSIGNED DEFAULT 0,
  `sku_price` DECIMAL(15, 2) DEFAULT 0.00,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL,
  CONSTRAINT `chk_sku_price_non_negative` CHECK (`sku_price` >= 0),
  CONSTRAINT `fk_product_sku_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`),
  UNIQUE INDEX `uq_sku_active_code` ((IF(`deleted_at` IS NULL, `sku_code`, NULL)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `attribute` (
  `id` BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL COMMENT 'ex: color, size, storage',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `attribute_value` (
  `id` BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `attribute_id` BIGINT UNSIGNED NOT NULL,
  `attribute_value` VARCHAR(255) NOT NULL COMMENT 'ex: red, green, size M, 128GB',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL,
  -- Index phụ phục vụ khóa ngoại kép ở bảng sku_attribute_value
  UNIQUE KEY `uq_attribute_value_pair` (`id`, `attribute_id`),
  CONSTRAINT `fk_attribute_value_attribute` FOREIGN KEY (`attribute_id`) REFERENCES `attribute` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `sku_attribute_value` (
  `sku_id` BIGINT UNSIGNED NOT NULL,
  `attribute_id` BIGINT UNSIGNED NOT NULL,
  `attribute_value_id` BIGINT UNSIGNED NOT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL,
  PRIMARY KEY (`sku_id`, `attribute_value_id`),
  -- Ngăn 1 SKU có 2 giá trị của cùng 1 thuộc tính (ví dụ vừa Đỏ vừa Xanh)
  UNIQUE KEY `uq_sku_single_attribute` (`sku_id`, `attribute_id`),
  CONSTRAINT `fk_sku_attr_val_sku` FOREIGN KEY (`sku_id`) REFERENCES `product_sku` (`id`),
  -- Đảm bảo attribute_value_id thực sự thuộc về attribute_id tương ứng
  CONSTRAINT `fk_sku_attr_val_pair` FOREIGN KEY (`attribute_value_id`, `attribute_id`)
    REFERENCES `attribute_value` (`id`, `attribute_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `product_image` (
  `id` BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `sku_id` BIGINT UNSIGNED NULL COMMENT 'NULL if main product image, otherwise linked to specific SKU',
  `image_url` VARCHAR(255) NOT NULL,
  `is_main` BOOLEAN NOT NULL DEFAULT FALSE,
  `sort_order` INT UNSIGNED DEFAULT 0,
  `alt_text` VARCHAR(255) COMMENT 'Alt text shown when image fails to load',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL,
  CONSTRAINT `chk_product_image_main_sku` CHECK ((`is_main` = TRUE AND `sku_id` IS NULL) OR `is_main` = FALSE),
  CONSTRAINT `fk_product_image_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`),
  CONSTRAINT `fk_product_image_sku` FOREIGN KEY (`sku_id`) REFERENCES `product_sku` (`id`),
  -- Đảm bảo mỗi sản phẩm chỉ có tối đa 1 ảnh đại diện chính đang hoạt động
  UNIQUE INDEX `uq_product_main_image` (
    (IF(`is_main` = TRUE AND `deleted_at` IS NULL, `product_id`, NULL))
  )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;