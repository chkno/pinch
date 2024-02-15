from setuptools import setup

setup(
    name='pinch',
    version='3.0.15-pre',
    description='PIN CHannels - a replacement for `nix-channel --update`',
    author="Scott Worley",
    author_email="scottworley@scottworley.com",
    url="https://git.scottworley.com/pinch",
    py_modules=['pinch'],
    license="GPL-3.0",
    entry_points={'console_scripts': ['pinch = pinch:main']},
    dependency_links=['https://scottworley.com/git/git-cache'],
)
