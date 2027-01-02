"""The civic blocks of London: banks, government offices, museums and gothic halls, larger and taller than the terraces, each standing on a street's front.

A map's civic config (a JSON list) names the places where they stand. Each place has a centre, a radius and a list of the kinds to stand, in the order to try:

    {"name": "Whitehall", "at": [-4300, 0], "radius": 420, "kinds": ["government", "government", "museum"]}

Each kind gets a target point in its place, spread by a generator of the place's name so that the same map gets the same blocks, and stands at the
frontage of the street nearest to it that has room, turned with its front to the street. What it takes from the grid the terraces then leave alone. A
building is one of the building set (buildingfu), standing as a dock's building does: a far and a near model, and an undrawn solid of its footprint.
"""
import json
import math
import random

import docksfu
import londonfu

SETBACKS = tuple(range(8, 17, 2))  # from a street's middle to a civic block's front, the nearest first
REACH = 160.0  # how far from its target a block may stand, in metres
SIDE = 3.0  # the room about a block that no terrace takes
SHORTEST = 30.0  # the shortest stretch of a street that a block stands along
STEP = 4.0  # how far along a street each try moves
MAX_FALL = 4.0  # the most that the ground may fall under a block, which its foundation (buildingfu.FOUNDATION) makes good
FRONT = 2.0  # how much of the street's edge in front of a block must be free
BACK = 80.0  # the nearest that the middles of two blocks stand, so that none stands back to back with another
FALLBACK = ("bank", "government", "museum", "gothic-block", "hotel-de-ville")  # what a civic kind may stand as, where its own does not fit
APART = 70.0  # the nearest that two targets of a place are to each other


def read(path):
  """The places of a civic config."""
  with open(path) as f:
    places = json.load(f)
  known = docksfu.models()
  for place in places:
    for kind in place["kinds"]:
      if kind not in known:
        raise ValueError(f"{path}: {place['name']} names a building that the set has not: {kind}")
  return places


def variant(kind, rng):
  """One of the designs of a kind: `bank`, `bank-b` or `bank-c`."""
  known = docksfu.models()
  options = [k for k in sorted(known) if k == kind or (k.startswith(kind + "-") and len(k) == len(kind) + 2)]
  return rng.choice(options)


def targets(places, seed):
  """Where each place's blocks are meant to stand: (x, y, kind, place), spread about the place's centre, at least APART from each other."""
  out = []
  for place in places:
    rng = random.Random(f"civic {seed} {place['name']}")
    cx, cy = place["at"]
    mine = []
    for kind in place["kinds"]:
      for _ in range(60):
        r = place["radius"] * math.sqrt(rng.random())
        a = rng.uniform(0, 2 * math.pi)
        p = (cx + r * math.cos(a), cy + r * math.sin(a))
        if all(math.dist(p, q) >= APART for q, _ in mine):
          break
      mine.append((p, kind))
    out += [(p[0], p[1], kind, place["name"]) for p, kind in mine]
  return out


def stand(grid, ground, segments, aims, bounds, rng):
  """The civic blocks whose targets `aims` lie in `bounds` (x0, y0, x1, y1), each in the free ground of `grid` along the streets `segments` nearest to it, as a dock's
  buildings are listed: (kind, x, y, z, turn, way, corners of each rectangle)."""
  import math as m
  kinds = docksfu.models()
  out = []
  placed = []
  segments = [s for s in segments if m.dist(*s) >= SHORTEST * 0.5]
  for tx, ty, name, place in aims:
    if not (bounds[0] <= tx < bounds[2] and bounds[1] <= ty < bounds[3]):
      continue
    near = [s for s in segments if _near(s, tx, ty, REACH + 40)]
    tried = [variant(name, rng)] + ([variant(k, rng) for k in FALLBACK if k != name] if name in FALLBACK else [])
    for kind in tried:
      best = None
      bx0, by0, bx1, by1 = kinds[kind]["box"]
      long, depth = bx1 - bx0, by1 - by0
      for p, q in near:
        length = m.dist(p, q)
        along = ((q[0] - p[0]) / length, (q[1] - p[1]) / length)
        for side in (1, -1):
          away = (-along[1] * side, along[0] * side)
          t = 0.0
          while t + long <= length + 4:
            for setback in SETBACKS:
              start = (p[0] + along[0] * t + away[0] * setback, p[1] + along[1] * t + away[1] * setback)
              centre = (start[0] + along[0] * long / 2 + away[0] * depth / 2, start[1] + along[1] * long / 2 + away[1] * depth / 2)
              d = m.dist(centre, (tx, ty))
              if d > REACH or (best is not None and d >= best[0]) or any(m.dist(centre, o) < BACK for o in placed):
                continue
              if grid.clear((start[0] - along[0] * SIDE - away[0] * FRONT, start[1] - along[1] * SIDE - away[1] * FRONT), along, away, long + 2 * SIDE, depth + SIDE + FRONT):
                rectangle = [start, (start[0] + along[0] * long, start[1] + along[1] * long),
                             (start[0] + along[0] * long + away[0] * depth, start[1] + along[1] * long + away[1] * depth),
                             (start[0] + away[0] * depth, start[1] + away[1] * depth)]
                high, low = ground.highest(rectangle), ground.lowest(rectangle)
                if high is None or low is None or high - low > MAX_FALL:  # the foundation goes no deeper: another frontage
                  continue
                best = (d, start, along, away, setback)
                break
            t += STEP
      if best is None:
        continue
      _, start, along, away, setback = best
      turn = londonfu.turn_of(along, away)
      way = turn / 65536.0 * 2 * m.pi
      ex, ey = m.cos(way), m.sin(way)
      fx, fy = -m.sin(way), m.cos(way)
      cx, cy = (bx0 + bx1) / 2, (by0 + by1) / 2
      centre = (start[0] + along[0] * long / 2 + away[0] * depth / 2, start[1] + along[1] * long / 2 + away[1] * depth / 2)
      ox, oy = centre[0] - (ex * cx + fx * cy), centre[1] - (ey * cx + fy * cy)

      def world(u, w):
        return (ox + ex * u + fx * w, oy + ey * u + fy * w)
      corners = [world(bx0, by0), world(bx1, by0), world(bx1, by1), world(bx0, by1)]
      low = ground.highest(corners)
      if low is None:
        continue
      grid.take((start[0] - along[0] * SIDE - away[0] * setback, start[1] - along[1] * SIDE - away[1] * setback), along, away, long + 2 * SIDE, depth + SIDE + setback)  # out to the street's middle: a forecourt, no terrace in front
      rects = [[world(r[0], r[1]), world(r[2], r[1]), world(r[2], r[3]), world(r[0], r[3])] for r in kinds[kind]["rects"]]
      out.append((kind, ox, oy, low, turn, way, rects))
      placed.append(centre)
      break
  return out


def _near(segment, x, y, reach):
  (ax, ay), (bx, by) = segment
  dx, dy = bx - ax, by - ay
  t = max(0.0, min(1.0, ((x - ax) * dx + (y - ay) * dy) / max(dx * dx + dy * dy, 1e-9)))
  return math.hypot(x - (ax + t * dx), y - (ay + t * dy)) <= reach
