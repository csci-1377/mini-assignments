"""Part 3 — implement the two representations as Inspector views."""
import importlib
import part2

importlib.reload(part2)

from gtoolkit_bridge import gtView
from part2 import Disk, Peg


class Hanoi(part2.Hanoi):
    @gtView
    def gt_by_peg(self, builder):
        view = builder.empty()
        #TODO ------
        pass
        # ------
        return view.title("Rep 1 · By peg").priority(-2)

    @gtView
    def gt_by_disk(self, builder):
        view = builder.empty()
        #TODO ------
        pass
        # ------
        return view.title("Rep 2 · By disk").priority(-1)
