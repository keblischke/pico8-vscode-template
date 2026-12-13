"""Sets PICO-8 cartridge metadata and label image."""

from configparser import ConfigParser
from pathlib import Path

from pico_cart import Cart, CartFormat, read_cart # type: ignore
from pico_defs import to_p8str # type: ignore


def set_cartridge_data(cart: Cart, root: Path) -> None:
    """Sets the cartridge title, subtitle, and label image."""
    config_path: Path = root / "cartridge/cartridge.ini"

    config: ConfigParser = ConfigParser(interpolation=None)
    config.read_string(config_path.read_text(encoding="utf-8"))

    title: str = config.get("cartridge", "title")
    subtitle: str = config.get("cartridge", "subtitle")

    cart.title = to_p8str(f"{title}\n{subtitle}")

    image: Path = (root / config.get("cartridge", "image")).resolve()
    if not image.is_file():
        raise FileNotFoundError(f"Cartridge image not found: {image}")

    cart.label = read_cart(
        path=str(image),
        format=CartFormat.label,
    ).label
