import pandas as pd
import unittest

import update_polls

class TestUpdatePolls(unittest.TestCase):

    def test_clean_cell(self):
        self.assertEqual(clean_cell(self.sample_cell), "65%")

    def test_parse_date(self):
        result = parse_date("{{dts|October 21, 2026}}")
        self.assertEqual(result, pd.Timestamp("2026-10-21"))

    def test_parse_percent(self):
        self.assertEqual(parse_percent("65%"), "65%")
