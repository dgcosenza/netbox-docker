"""Environment-driven NetBox configuration for dgcosenza/netbox."""
import os
from pathlib import Path


def _env_or_file(name: str, default: str = "") -> str:
    file_path = os.environ.get(f"{name}_FILE")
    if file_path and Path(file_path).is_file():
        return Path(file_path).read_text(encoding="utf-8").strip()
    return os.environ.get(name, default)


ALLOWED_HOSTS = [
    h.strip() for h in os.environ.get("ALLOWED_HOSTS", "*").split(",") if h.strip()
]

DATABASE = {
    "ENGINE": "django.db.backends.postgresql",
    "NAME": _env_or_file("DB_NAME", "netbox"),
    "USER": _env_or_file("DB_USER", "netbox"),
    "PASSWORD": _env_or_file("DB_PASSWORD", ""),
    "HOST": os.environ.get("DB_HOST", "localhost"),
    "PORT": os.environ.get("DB_PORT", "5432"),
    "CONN_MAX_AGE": int(os.environ.get("DB_CONN_MAX_AGE", "300")),
}

REDIS = {
    "tasks": {
        "HOST": os.environ.get("REDIS_HOST", "localhost"),
        "PORT": int(os.environ.get("REDIS_PORT", "6379")),
        "USERNAME": _env_or_file("REDIS_USERNAME", ""),
        "PASSWORD": _env_or_file("REDIS_PASSWORD", ""),
        "DATABASE": int(os.environ.get("REDIS_DATABASE", "0")),
        "SSL": os.environ.get("REDIS_SSL", "false").lower() == "true",
    },
    "caching": {
        "HOST": os.environ.get("REDIS_CACHE_HOST", os.environ.get("REDIS_HOST", "localhost")),
        "PORT": int(os.environ.get("REDIS_CACHE_PORT", os.environ.get("REDIS_PORT", "6379"))),
        "USERNAME": _env_or_file("REDIS_CACHE_USERNAME", _env_or_file("REDIS_USERNAME", "")),
        "PASSWORD": _env_or_file("REDIS_CACHE_PASSWORD", _env_or_file("REDIS_PASSWORD", "")),
        "DATABASE": int(os.environ.get("REDIS_CACHE_DATABASE", "1")),
        "SSL": os.environ.get("REDIS_CACHE_SSL", os.environ.get("REDIS_SSL", "false")).lower() == "true",
    },
}

SECRET_KEY = _env_or_file("SECRET_KEY", "")
TIME_ZONE = os.environ.get("TZ", "UTC")
DEBUG = os.environ.get("DEBUG", "false").lower() == "true"

MEDIA_ROOT = "/opt/netbox/netbox/media"
REPORTS_ROOT = "/opt/netbox/netbox/reports"
SCRIPTS_ROOT = "/opt/netbox/netbox/scripts"

# Serve collected static assets directly with WhiteNoise
STATICFILES_STORAGE = "whitenoise.storage.CompressedStaticFilesStorage"
