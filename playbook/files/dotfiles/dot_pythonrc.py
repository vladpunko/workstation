import os
import readline

os.environ["PYTHON_HISTORY"] = os.devnull  # 3.13 or newer
os.environ["PYTHONHISTFILE"] = os.devnull

readline.set_history_length(0)


def _disable_history_file(*_args, **_kwargs):
    return None


# The history flush hook in `readline` still runs at interpreter shutdown, so
# replace it explicitly after disabling the history file locations.
readline.write_history_file = _disable_history_file
