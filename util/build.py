from argparse import Namespace
from pathlib import Path
import sys

from pico_cart import Cart
from pico_defs import to_p8str


UTIL: Path = Path(__file__).resolve().parent
ROOT: Path = UTIL.parent

sys.path.insert(0, str(UTIL))

from postprocess import (
    set_cartridge_data,
)
from preprocess import (
    resolve_includes,
    flatten_constants,
)


def preprocess_main(cart: Cart, args: Namespace, **_) -> None:
    """Preprocesses PICO-8 source code before minification."""
    entry: Path = (ROOT / args.script_args[0]).resolve()

    source: str
    source = resolve_includes(path=entry)
    source = flatten_constants(source=source)

    cart.code = to_p8str(source)


def postprocess_main(cart: Cart, **_) -> None:
    """Applies cartridge metadata after minification."""
    set_cartridge_data(cart=cart, root=ROOT)
