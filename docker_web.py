"""Локальный интерфейс Flet для Docker; парсер запускается кнопкой «Старт»."""

import flet as ft

from AvitoParser import main


if __name__ == "__main__":
    ft.app(target=main, host="0.0.0.0", port=18762, view=ft.AppView.WEB_BROWSER, assets_dir="/app/assets")
