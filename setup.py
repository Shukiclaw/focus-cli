from setuptools import setup

with open("README.md", "r", encoding="utf-8") as fh:
    long_description = fh.read()

setup(
    name="focus-cli",
    version="1.0.0",
    author="Shuki",
    author_email="",
    description="A CLI tool for tracking focused work sessions",
    long_description=long_description,
    long_description_content_type="text/markdown",
    url="https://github.com/Shukiclaw/focus-cli",
    py_modules=["focus"],
    classifiers=[
        "Development Status :: 4 - Beta",
        "Intended Audience :: Developers",
        "Topic :: Office/Business :: Scheduling",
        "License :: OSI Approved :: MIT License",
        "Programming Language :: Python :: 3",
        "Programming Language :: Python :: 3.8",
        "Programming Language :: Python :: 3.9",
        "Programming Language :: Python :: 3.10",
        "Programming Language :: Python :: 3.11",
    ],
    python_requires=">=3.8",
    entry_points={
        "console_scripts": [
            "focus=focus:main",
        ],
    },
)
