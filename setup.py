from setuptools import setup
from version import pinch_version

setup(
    name='pinch',
    version=pinch_version,
    description='PIN CHannels - a replacement for `nix-channel --update`',
    author="Scott Worley",
    author_email="scottworley@scottworley.com",
    url="https://git.scottworley.com/pinch",
    py_modules=['pinch', 'version'],
    license="GPL-3.0",
    entry_points={'console_scripts': ['pinch = pinch:main']},
    dependency_links=['https://scottworley.com/git/git-cache'],
)
