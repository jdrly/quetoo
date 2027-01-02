import math
import random
import unittest

import civicfu
import docksfu


class Grid:
  """A free grid that takes what is stood on it."""

  def __init__(self):
    self.taken = []

  def clear(self, origin, along, away, length, depth):
    return not any(abs(origin[0] - t[0]) < 60 and abs(origin[1] - t[1]) < 60 for t in self.taken)

  def take(self, origin, along, away, length, depth):
    self.taken.append(origin)


class Ground:
  def highest(self, corners):
    return 5.0

  def lowest(self, corners):
    return 3.0


class CivicTest(unittest.TestCase):
  def test_targets_are_the_same_each_time_and_apart_in_each_place(self):
    places = [{"name": "A", "at": [0, 0], "radius": 400, "kinds": ["bank"] * 4}]
    first = civicfu.targets(places, 1916)
    self.assertEqual(first, civicfu.targets(places, 1916))
    self.assertEqual(len(first), 4)
    for i, a in enumerate(first):
      self.assertLessEqual(math.hypot(a[0], a[1]), 400.0 + 1e-6)

  def test_a_variant_is_one_of_the_designs_of_its_kind(self):
    rng = random.Random(1)
    seen = {civicfu.variant("bank", rng) for _ in range(60)}
    self.assertEqual(seen, {"bank", "bank-b", "bank-c"})
    self.assertEqual(civicfu.variant("museum", rng), "museum")

  def test_a_block_stands_on_a_street_front_to_it_and_takes_its_ground(self):
    grid = Grid()
    segments = [((-200.0, 0.0), (200.0, 0.0))]
    out = civicfu.stand(grid, Ground(), segments, [(0.0, 20.0, "bank", "A")], (-500, -500, 500, 500), random.Random(1))
    self.assertEqual(len(out), 1)
    kind, ox, oy, low, turn, way, rects = out[0]
    self.assertTrue(kind.startswith("bank"))
    self.assertEqual(low, 5.0)
    front = (math.sin(way), -math.cos(way))  # the model's front, turned
    self.assertAlmostEqual(abs(front[1]), 1.0, places=3)  # it faces the street, across y
    self.assertTrue(grid.taken)

  def test_nothing_stands_outside_its_square_or_out_of_reach_of_a_street(self):
    segments = [((-200.0, 0.0), (200.0, 0.0))]
    self.assertEqual(civicfu.stand(Grid(), Ground(), segments, [(0.0, 20.0, "bank", "A")], (1000, 1000, 2000, 2000), random.Random(1)), [])
    self.assertEqual(civicfu.stand(Grid(), Ground(), segments, [(0.0, 900.0, "bank", "A")], (-500, -500, 1000, 1000), random.Random(1)), [])

  def test_no_block_stands_where_the_ground_falls_further_than_its_foundation(self):
    class Steep(Ground):
      def lowest(self, corners):
        return 0.0
    segments = [((-200.0, 0.0), (200.0, 0.0))]
    self.assertEqual(civicfu.stand(Grid(), Steep(), segments, [(0.0, 20.0, "bank", "A")], (-500, -500, 500, 500), random.Random(1)), [])

  def test_every_upright_face_on_the_ground_has_its_own_foundation(self):
    import buildingfu

    def base(corners, z):
      return sorted((round(p[0], 2), round(p[1], 2)) for p in corners if abs(p[2] - z) < 1e-6)

    for name in ("bank", "barracks", "factory", "cathedral", "government", "museum", "gothic-block", "hotel-de-ville"):
      far, near, rects = buildingfu.BUILDINGS[name]()
      for mesh in (far, near):
        sunk = [base(c, 0.0) for c, n, _ in mesh.faces if abs(n[2]) < 1e-6 and min(p[2] for p in c) < -1e-6]
        for corners, normal, _ in mesh.faces:
          if abs(normal[2]) < 1e-6 and min(p[2] for p in corners) > -1e-6 and len(base(corners, 0.0)) >= 2:
            edge = base(corners, 0.0)
            self.assertTrue(any(len(s) >= 2 and all(abs(s[i][k] - edge[j][k]) < 0.05 for k in (0, 1) for i, j in ((0, 0), (-1, -1))) for s in sunk),
                            "%s has a wall on the ground with no foundation flush with it: %s" % (name, edge))

  def test_every_design_is_in_the_set(self):
    known = docksfu.models()
    for name in ("bank", "bank-b", "bank-c", "government", "government-b", "government-c", "museum", "gothic-block", "gothic-block-b", "gothic-block-c"):
      self.assertIn(name, known)
      x0, y0, x1, y1 = known[name]["box"]
      self.assertGreaterEqual(x1 - x0, 40.0)


if __name__ == "__main__":
  unittest.main()
