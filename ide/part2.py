"""Part 2 - Debug """
import importlib
import part1
importlib.reload(part1)
from gtoolkit_bridge import gtView
from part1 import Disk


class Peg(part1.Peg):

    @gtView
    def gt_disks(self, builder):
        return (
            builder.list().title("Disks").priority(0)
            .items(lambda: self.disks)
        )

    def can_move_to(self, target):
        disk = self.top_disk()
        if disk is None or self is target:
            return False
        other = target.top_disk()
        return other is None or disk.size < other.size

    def move_to(self, target):
        if not self.can_move_to(target):
            return False
        disk = self.disks.pop()
        target.disks.insert(0, disk)
        return True


class Hanoi(part1.Hanoi):
    @gtView
    def gt_pegs(self, builder):
        return (
            builder.list().title("Pegs").priority(0)
            .items(lambda: self.pegs)
        )

