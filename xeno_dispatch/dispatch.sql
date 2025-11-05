CREATE TABLE IF NOT EXISTS `dispatch_calls` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `sender_identifier` VARCHAR(50) NOT NULL,
  `sender_name` VARCHAR(100) NOT NULL,
  `job_target` VARCHAR(50) NOT NULL,
  `message` TEXT NOT NULL,
  `x` DOUBLE NOT NULL,
  `y` DOUBLE NOT NULL,
  `z` DOUBLE NOT NULL,
  `timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `accepted_by` VARCHAR(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  INDEX (`sender_identifier`),
  INDEX (`job_target`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
