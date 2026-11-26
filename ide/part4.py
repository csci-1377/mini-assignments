"""Part 4 — design your own view of legal moves."""
import importlib
import part3

importlib.reload(part3)

from gtoolkit_bridge import gtView
from part3 import Disk, Peg, Hanoi


@gtView
def gt_moves(self, builder):
    #TODO ------
    pass
    return builder.empty()
    # ------


Hanoi.gt_moves = gt_moves
