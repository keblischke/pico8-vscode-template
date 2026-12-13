from argparse import Namespace
from pathlib import Path
import sys

from pico_cart import Cart # type: ignore
from pico_defs import to_p8str # type: ignore


UTIL: Path = Path(__file__).resolve().parent
ROOT: Path = UTIL.parent

sys.path.insert(0, str(UTIL))

from postprocess import (
    set_cartridge_data,
)
from preprocess import (
    flatten_constants,
    resolve_includes,
    unroll_const_loops,
)
from preprocess.unroll_const_loops import unroll_const_loops


def preprocess_main(cart: Cart, args: Namespace, **_) -> None:
    """Prepare the PICO-8 source when a build entry point is supplied."""
    if not args.script_args:
        return

    entry: Path = (ROOT / args.script_args[0]).resolve()

    source: str
    source = resolve_includes(path=entry)
    source = unroll_const_loops(source=source)
    source = flatten_constants(source=source)

    cart.code = to_p8str(source)


def postprocess_main(cart: Cart, **_) -> None:
    """Apply cartridge metadata before export."""
    set_cartridge_data(cart=cart, root=ROOT)
