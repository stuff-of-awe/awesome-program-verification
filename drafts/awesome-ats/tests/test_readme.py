"""Offline structure checks for the draft Awesome ATS list. Standard library only."""

from pathlib import Path
import re
import unittest

ROOT = Path(__file__).resolve().parents[1]
README = (ROOT / "README.adoc").read_text(encoding="utf-8")
SECTIONS = [
    "The language",
    "Compiler and checker",
    "Extsolve and SMT",
    "Libraries",
    "Editors and tooling",
    "Books, tutorials and papers",
    "Notable uses",
    "Community",
    "Review notes",
]
LINK = re.compile(r"(https?://[^\[\s]+)\[")


class ReadmeTests(unittest.TestCase):
    def test_required_sections_exist(self):
        for name in SECTIONS:
            with self.subTest(section=name):
                self.assertRegex(README, rf"(?m)^== {re.escape(name)}$")

    def test_contents_links_resolve_to_sections(self):
        anchors = {
            "#" + re.sub(r"[^a-z0-9]+", "-", name.lower()).strip("-")
            for name in SECTIONS
        }
        for target in re.findall(r"link:(#[^\[]+)\[", README):
            with self.subTest(target=target):
                self.assertIn(target, anchors)

    def test_links_are_unique_and_well_formed(self):
        urls = [u.rstrip(".,;") for u in LINK.findall(README)]
        self.assertGreater(len(urls), 40)
        self.assertEqual(len(urls), len(set(urls)), "duplicate link")

    def test_governance_files_exist(self):
        for name in ("GOVERNANCE.adoc", "MAINTAINERS", "LICENSES/CC-BY-SA-4.0.txt"):
            with self.subTest(file=name):
                self.assertTrue((ROOT / name).is_file())

    def test_local_links_exist(self):
        for target in re.findall(r"link:([^#\[][^\[]*)\[", README):
            with self.subTest(target=target):
                self.assertTrue((ROOT / target).exists())

    def test_spdx_header_present(self):
        self.assertTrue(README.startswith("// SPDX-License-Identifier: CC-BY-SA-4.0"))


if __name__ == "__main__":
    unittest.main()
