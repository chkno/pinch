from setuptools import setup

setup(
    name='pinch',
    version='3.0.10-pre',
    py_modules=['pinch'],
    entry_points={'console_scripts': ['pinch = pinch:main']},
    dependency_links=['https://scottworley.com/git/git-cache'],
)
