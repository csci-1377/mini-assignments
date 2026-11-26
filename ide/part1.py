"""Part 1 - Disk, Peg, and Hanoi"""


class Disk:
    def __init__(self, size):
        self.size = size

    def __repr__(self):
        return f"Disk {self.size}"


class Peg:
    def __init__(self, name, disks):
        self.name = name
        self.disks = disks  # Top to bottom.

    def __repr__(self):
        return f"Peg {self.name}"

    def top_disk(self):
        if self.disks:
            return self.disks[0]
        return None

    def is_valid(self):
        #TODO ------
        pass
        # ------

class Hanoi:
    def __init__(self, pegs):
        self.pegs = pegs
