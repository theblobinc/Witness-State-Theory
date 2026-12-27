from __future__ import annotations

import os
from pathlib import Path


def resolve_training_root() -> str:
    explicit = os.environ.get("XAVI_MEMORY_TRAINING_ROOT", "").strip()
    if explicit:
        return explicit
    primary = Path("/training")
    if primary.is_dir():
        return str(primary)
    datalake = Path("/memory/datalake/xavi-storage/wg-rnn/training")
    if datalake.is_dir():
        return str(datalake)
    return str(primary)
