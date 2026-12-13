try:
    import tomllib
except ModuleNotFoundError:
    import tomli as tomllib
import os
from dataclasses import fields
from pathlib import Path

import tomli_w

from dto import AvitoConfig


def load_avito_config(path: str = "config.toml") -> AvitoConfig:
    with open(path, "rb") as f:
        data = tomllib.load(f)
    known_fields = {field.name for field in fields(AvitoConfig)}
    config = {
        key: value
        for key, value in data["avito"].items()
        if key in known_fields
    }
    return AvitoConfig(**config)


def save_avito_config(config: dict, path="config.toml"):
    """
    Атомарно сохраняет config.toml: сначала пишем во временный файл рядом,
    затем подменяем основной. Иначе сбой во время записи оставит битый конфиг.
    """
    target = Path(path)
    tmp_path = target.with_name(f".{target.name}.tmp")
    try:
        fd = os.open(tmp_path, os.O_CREAT | os.O_TRUNC | os.O_WRONLY, 0o600)
        with os.fdopen(fd, "wb") as f:
            tomli_w.dump(config, f)
        os.replace(tmp_path, target)
        os.chmod(target, 0o600)
    finally:
        if tmp_path.exists():
            try:
                tmp_path.unlink()
            except OSError:
                pass
