from setuptools import setup

setup(
    name="pinch",
    version="2.1.1",
    py_modules=['pinch'],
    entry_points={"console_scripts": ["pinch = pinch:main"]},
)
