<?php
	// Connection settings come from environment variables (set by docker-compose).
	// Defaults suit a local install; DB_PASSWORD must be set (no password is stored here).
	$db_host = getenv('DB_HOST') ?: 'localhost';
	$db_port = getenv('DB_PORT') ?: '5432';
	$db_name = getenv('DB_NAME') ?: 'shareapp';
	$db_user = getenv('DB_USER') ?: 'postgres';
	$db_pass = getenv('DB_PASSWORD') ?: '';

	$connection = "host=$db_host port=$db_port dbname=$db_name user=$db_user password=$db_pass";

	// PHP 8 throws on pg_free_result() for anything that is not a live query result
	// (PHP 7 only warned). The pages call it on query strings, row counts and
	// already-freed results, so every call goes through this guard instead.
	if (!function_exists('free_result')) {
		function free_result($result) {
			if (is_object($result) || is_resource($result)) {
				try { @pg_free_result($result); } catch (\Throwable $e) { /* already freed */ }
			}
		}
	}
